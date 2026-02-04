# Fav Places

A Flutter app to save and manage your favorite places with photos and notes.

## Features

- **Add Favorite Places** - Capture photos and add notes about your favorite locations
- **View Details** - Tap any place to see the full photo and notes
- **Delete Places** - Remove places you no longer want to track
- **First-Time Welcome** - Tutorial prompt on first launch
- **Persistent Storage** - Places saved locally using SharedPreferences

## Project Structure

```
lib/
├── screens/
│   ├── home_screen.dart        # Main list view of 
│   ├── add_fav.dart            # Add new favorite place 
│   └── fav_detailscreen.dart   # Detail view for a place
├── model/
│   └── fav_place.dart          # FavPlace data model
└── provider/
    └── fav_place_provider.dart # Riverpod state management
```

## Dependencies

- `flutter_riverpod` - State management
- `image_picker` - Camera and gallery access
- `shared_preferences` - Local data persistence

## Getting Started

1. Clone the repository
2. Run `flutter pub get`
3. Run `flutter run`

## Usage

- Press the **+** button to add a new favorite place
- Take a photo, enter a name and notes
- Tap a place to view details
- Swipe or tap delete icon to remove a place

## Preview
<img src="lib/img/Simulator Screenshot - iPhone 17 Pro Max - 2026-02-03 at 21.50.58.png" width=200> ||  <img src="lib/img/Simulator Screenshot - iPhone 17 Pro Max - 2026-02-03 at 21.51.01.png" width=200>