import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:material_ui/material_ui.dart';

import 'package:deber9/models/tourist_place.dart';
import 'package:deber9/services/places_service.dart';
import 'package:deber9/widgets/lake_sections.dart';

class PlacesCarouselScreen extends StatefulWidget {
  const PlacesCarouselScreen({super.key});

  @override
  State<PlacesCarouselScreen> createState() => _PlacesCarouselScreenState();
}

class _PlacesCarouselScreenState extends State<PlacesCarouselScreen> {
  final PlacesService _placesService = PlacesService();
  late final Future<List<TouristPlace>> _placesFuture;

  final Set<int> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    _placesFuture = _placesService.fetchPlaces();
  }

  void _toggleFavorite(int placeId) {
    setState(() {
      if (_favoriteIds.contains(placeId)) {
        _favoriteIds.remove(placeId);
      } else {
        _favoriteIds.add(placeId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Sitios Turísticos del Ecuador'),
      ),
      body: FutureBuilder<List<TouristPlace>>(
        future: _placesFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final List<TouristPlace> places = snapshot.data!;

          return CardSwiper(
            cardsCount: places.length,
            numberOfCardsDisplayed: places.length < 3 ? places.length : 3,
            isLoop: true,
            padding: EdgeInsets.zero,
            backCardOffset: Offset.zero,
            cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
              final TouristPlace place = places[index];
              final bool isFav = _favoriteIds.contains(place.id);
              final int displayCount = place.favoriteCount + (isFav ? 1 : 0);

              return SizedBox.expand(
                child: Card(
                  margin: EdgeInsets.zero,
                  elevation: 6,
                  clipBehavior: Clip.antiAlias,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ImageSection(
                          image: place.imageUrl,
                          badgeText: '${index + 1}/${places.length}',
                        ),
                        TitleSection(
                          name: place.name,
                          location: place.location,
                          isFavorited: isFav,
                          favoriteCount: displayCount,
                          onToggleFavorite: () => _toggleFavorite(place.id),
                        ),
                        const ButtonSection(),
                        TextSection(description: place.description),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
