/// Offline local database entry point for CivQuiz.
///
/// Storage tables and persistence helpers will be wired in later phases.
class LocalDatabase {
  const LocalDatabase();

  static const String databaseName = 'civquiz_local.db';
  static const int databaseVersion = 1;
}
