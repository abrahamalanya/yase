import 'package:material_ui/material_ui.dart';

import 'create_idea_page.dart';

import '../../../../core/database/database_instance.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/repositories/idea_repository.dart';

class IdeaDetailPage extends StatefulWidget {
  final int ideaId;

  const IdeaDetailPage({super.key, required this.ideaId});

  @override
  State<IdeaDetailPage> createState() => _IdeaDetailPageState();
}

class _IdeaDetailPageState extends State<IdeaDetailPage> {
  final _repository = IdeaRepository(appDatabase);

  late Future<Idea?> _ideaFuture;

  @override
  void initState() {
    super.initState();
    _ideaFuture = _repository.getIdeaById(widget.ideaId);
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _deleteIdea(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar idea'),
        content: const Text(
          '¿Estás seguro de que deseas eliminar esta idea? '
          'Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      final deleted = await _repository.deleteIdea(id);

      if (!mounted) return;

      if (deleted > 0) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error al eliminar la idea: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Detalle de idea',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: FutureBuilder<Idea?>(
        future: _ideaFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('No se pudo cargar la idea.'));
          }

          final idea = snapshot.data;

          if (idea == null) {
            return const Center(child: Text('Esta idea ya no existe.'));
          }

          final customTitle = idea.title?.trim() ?? '';
          final displayTitle = customTitle.isNotEmpty
              ? customTitle
              : idea.content.length <= 60
              ? idea.content
              : '${idea.content.substring(0, 60).trimRight()}...';

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                const Icon(Icons.lightbulb, size: 75, color: AppColors.primary),
                const SizedBox(height: 24),
                Text(
                  displayTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  idea.content,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 22),
                Center(
                  child: Chip(
                    label: Text(idea.category),
                    backgroundColor: AppColors.primaryLight,
                    labelStyle: const TextStyle(color: AppColors.primary),
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(),
                ListTile(
                  leading: const Icon(
                    Icons.calendar_month_outlined,
                    color: AppColors.primary,
                  ),
                  title: const Text('Fecha'),
                  trailing: Text(_formatDate(idea.createdAt)),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.access_time,
                    color: AppColors.primary,
                  ),
                  title: const Text('Hora'),
                  trailing: Text(_formatTime(idea.createdAt)),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.storage_outlined, color: AppColors.primary),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Guardada localmente. Disponible sin internet.',
                          style: TextStyle(color: AppColors.textPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final navigator = Navigator.of(context);

                      final result = await navigator.push<bool>(
                        MaterialPageRoute(
                          builder: (_) => CreateIdeaPage(ideaId: idea.id),
                        ),
                      );

                      if (!mounted) return;

                      if (result == true) {
                        navigator.pop(true);
                      }
                    },
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Editar'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 50,
                  child: FilledButton.icon(
                    onPressed: () => _deleteIdea(idea.id),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                    ),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Eliminar'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
