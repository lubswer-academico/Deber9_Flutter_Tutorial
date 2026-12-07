import 'package:deber9/config/supabase_config.dart';
import 'package:deber9/models/tourist_place.dart';

/// Servicio encargado de consultar los sitios turísticos reales en Supabase.
class PlacesService {
  /// Obtiene los 10 sitios turísticos ordenados por `id` desde Supabase.
  Future<List<TouristPlace>> fetchPlaces() async {
    final List<dynamic> response = await SupabaseConfig.client
        .from('tourist_places')
        .select()
        .order('id', ascending: true);

    return response
        .map((row) => TouristPlace.fromJson(row as Map<String, dynamic>))
        .toList();
  }
}
