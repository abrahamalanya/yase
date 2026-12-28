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

  /// Actualiza una idea existente.
  Future<int> updateIdea({
    required int id,
    required String? title,
    required String content,
    required String category,
  }) {
    return (_database.update(
      _database.ideas,
    )..where((idea) => idea.id.equals(id))).write(
      IdeasCompanion(
        title: Value(title),
        content: Value(content),
        category: Value(category),
      ),
    );
  }

  /// Elimina una idea por su ID.
  Future<int> deleteIdea(int id) {
    return (_database.delete(
      _database.ideas,
    )..where((idea) => idea.id.equals(id))).go();
  }

  /// Obtiene todas las ideas, desde la más reciente.
  Future<List<Idea>> getIdeas() {
    final query = _database.select(_database.ideas)
      ..orderBy([(idea) => OrderingTerm.desc(idea.createdAt)]);

    return query.get();
  }

  /// Obtiene una idea por su identificador.
  Future<Idea?> getIdeaById(int id) {
    return (_database.select(
      _database.ideas,
    )..where((idea) => idea.id.equals(id))).getSingleOrNull();
  }
}
