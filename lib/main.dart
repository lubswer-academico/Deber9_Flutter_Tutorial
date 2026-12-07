import 'package:material_ui/material_ui.dart';
import 'package:deber9/config/supabase_config.dart';
import 'package:deber9/screens/places_carousel_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sitios Turísticos del Ecuador',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const PlacesCarouselScreen(),
    );
  }
}
