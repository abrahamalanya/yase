import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';

class IdeaRepository {
  final AppDatabase _database;

  IdeaRepository(this._database);

  /// Guarda una idea en SQLite.
  Future<int> createIdea({
    String? title,
    required String content,
    required String category,
    required DateTime createdAt,
  }) {
    return _database
        .into(_database.ideas)
        .insert(
          IdeasCompanion.insert(
            title: title == null ? const Value.absent() : Value(title),
            content: content,
            category: category,
            createdAt: createdAt,
          ),
        );
  }

  /// Obtiene todas las ideas, desde la más reciente.
  Future<List<Idea>> getIdeas() {
    final query = _database.select(_database.ideas)
      ..orderBy([(idea) => OrderingTerm.desc(idea.createdAt)]);

    return query.get();
  }
}
