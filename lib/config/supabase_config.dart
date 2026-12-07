import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static Future<void> init() async {
    await dotenv.load(fileName: '.env');

    final String url = dotenv.env['SUPABASE_URL'] ?? '';
    final String anonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? '';

    if (url.isEmpty || anonKey.isEmpty) {
      throw Exception(
        'Faltan SUPABASE_URL o SUPABASE_ANON_KEY en el archivo .env',
      );
    }

    await Supabase.initialize(url: url, publishableKey: anonKey);
  }

  /// Acceso directo al cliente de Supabase para hacer consultas.
  static SupabaseClient get client => Supabase.instance.client;
}
