import 'package:material_ui/material_ui.dart';

import 'package:deber9/widgets/button_with_text.dart';

/// 1. Sección de la imagen superior (soporta URLs de Supabase/internet y assets locales).
class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image, this.badgeText});

  final String image;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    const double imageHeight = 460;

    final Widget imageWidget = image.startsWith('http')
        ? Image.network(
            image,
            width: double.infinity,
            height: imageHeight,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const SizedBox(
                height: imageHeight,
                child: Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: imageHeight,
                color: Colors.grey[200],
                child: const Center(
                  child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
                ),
              );
            },
          )
        : Image.asset(
            image,
            width: double.infinity,
            height: imageHeight,
            fit: BoxFit.cover,
          );

    if (badgeText == null) return imageWidget;

    return Stack(
      children: [
        imageWidget,
        Positioned(
          top: 12,
          right: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              badgeText!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// 2. Sección de título, ubicación y estrella interactiva.
class TitleSection extends StatelessWidget {
  const TitleSection({
    super.key,
    required this.name,
    required this.location,
    required this.isFavorited,
    required this.favoriteCount,
    required this.onToggleFavorite,
  });

  final String name;
  final String location;
  final bool isFavorited;
  final int favoriteCount;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[600])),
              ],
            ),
          ),
          FavoriteWidget(
            isFavorited: isFavorited,
            favoriteCount: favoriteCount,
            onToggle: onToggleFavorite,
          ),
        ],
      ),
    );
  }
}

/// 3. Sección con los 3 botones horizontales (CALL, ROUTE, SHARE).
class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
        ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
        ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
      ],
    );
  }
}

/// 4. Sección del texto descriptivo.
class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        description,
        softWrap: true,
        style: const TextStyle(height: 1.5),
      ),
    );
  }
}

/// Estrella interactiva controlada por el padre (patrón TapboxB / lifting state up).
/// Así el estado NO se pierde cuando deslizas el carrusel.
class FavoriteWidget extends StatelessWidget {
  const FavoriteWidget({
    super.key,
    required this.isFavorited,
    required this.favoriteCount,
    required this.onToggle,
  });

  final bool isFavorited;
  final int favoriteCount;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          alignment: Alignment.center,
          icon: isFavorited
              ? const Icon(Icons.star)
              : const Icon(Icons.star_border),
          color: Colors.red[500],
          onPressed: onToggle,
        ),
        SizedBox(
          width: 34,
          child: Text(
            '$favoriteCount',
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
