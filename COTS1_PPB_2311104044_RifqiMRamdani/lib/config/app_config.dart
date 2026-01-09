class AppConfig {
  /// Supabase Project URL
  static const String supabaseUrl =
      'https://rpblbedyqmnzpowbumzd.supabase.co';

  /// Supabase ANON KEY
  static const String supabaseKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJwYmxiZWR5cW1uenBvd2J1bXpkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgxMjcxMjYsImV4cCI6MjA3MzcwMzEyNn0.QaMJlyqhZcPorbFUpImZAynz3o2l0xDfq_exf2wUrTs';

  /// Endpoint tabel recipes
  static const String recipesEndpoint =
      '$supabaseUrl/rest/v1/recipes';
}
