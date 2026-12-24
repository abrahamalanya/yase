import 'package:drift/drift.dart';

class Ideas extends Table {
  // Identificador único de cada idea.
  IntColumn get id => integer().autoIncrement()();

  // Título opcional.
  TextColumn get title => text().nullable()();

  // Contenido obligatorio.
  TextColumn get content => text()();

  // Categoría de la idea.
  TextColumn get category => text()();

  // Fecha y hora de creación.
  DateTimeColumn get createdAt => dateTime()();

  // Indica si la idea ya se sincronizó con el servidor.
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}
