# Sitios Turísticos del Ecuador (Deber 9)

Aplicación móvil desarrollada en **Flutter** basada en las guías oficiales de [Layouts](https://docs.flutter.dev/ui/layout/tutorial) e [Interactividad](https://docs.flutter.dev/ui/interactivity), extendida con **10 sitios turísticos del Ecuador** cargados desde **Supabase**, navegación tipo tarjetas deslizables y gestión independiente de favoritos.

## Características

- **10 sitios turísticos del Ecuador** consultados en tiempo real desde una tabla de solo lectura en Supabase (con Row Level Security).
- **Deslizamiento de tarjetas tipo Tinder** con bucle infinito mediante `flutter_card_swiper` e indicador de posición (`1/10`).
- **Interactividad de favoritos independiente** por sitio turístico, manteniendo el estado elevado en la pantalla principal para conservar las selecciones al deslizar.
- **Diseño modular** siguiendo las secciones del tutorial oficial (`ImageSection`, `TitleSection`, `ButtonSection`, `TextSection` y `FavoriteWidget`).

## Tecnologías y paquetes

| Paquete / Herramienta | Uso |
|---|---|
| `Flutter` / `Dart` | Framework y lenguaje principal |
| `material_ui` | Componentes y diseño Material |
| `supabase_flutter` | Cliente para consultar la base de datos en Supabase |
| `flutter_dotenv` | Carga segura de credenciales desde `.env` |
| `flutter_card_swiper` | Pila de tarjetas deslizables (`CardSwiper`) |

## Estructura del proyecto

```text
lib/
├── main.dart                         # Punto de entrada e inicialización de Supabase
├── config/
│   └── supabase_config.dart          # Carga de .env y cliente de Supabase
├── models/
│   └── tourist_place.dart            # Modelo TouristPlace con deserialización fromJson
├── services/
│   └── places_service.dart           # Consulta SELECT a la tabla tourist_places
├── screens/
│   └── places_carousel_screen.dart   # FutureBuilder, CardSwiper y estado de favoritos
└── widgets/
    ├── lake_sections.dart            # ImageSection, TitleSection, ButtonSection, TextSection, FavoriteWidget
    └── button_with_text.dart         # Componente reutilizable de botón con ícono y texto
```

## Configuración y ejecución

### 1. Clonar e instalar dependencias
```bash
flutter pub get
```

### 2. Configurar variables de entorno
Crea un archivo `.env` en la raíz del proyecto a partir de `.env.example` con las credenciales de tu proyecto en Supabase:

```env
SUPABASE_URL=https://tu-proyecto.supabase.co
SUPABASE_ANON_KEY=tu-publishable-o-anon-key
```

### 3. Tabla esperada en Supabase
La aplicación consulta la tabla `public.tourist_places` con las siguientes columnas y permiso de lectura pública (`SELECT` para `anon`):

- `id` (`bigint`, primary key)
- `name` (`text`)
- `location` (`text`)
- `description` (`text`)
- `image_url` (`text`)
- `favorite_count` (`int`)

### 4. Ejecutar la aplicación
```bash
flutter run
```
