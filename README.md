# LingoTap Pro

A complete Flutter app for language learning (vocabulary + pronunciation), inspired by classic language learning apps but with advanced features.

## Features

### Core Features
- **Categories**: Animals, Food, Colors, Common Phrases
- **Vocabulary Items**: Bilingual content (English/Arabic) with examples
- **Audio Pronunciation**: Play audio for each vocabulary item
- **Language Display Modes**: Toggle between EN only, AR only, or Both
- **Progress Tracking**: Track learned items per category with progress bars
- **Favorites**: Save favorite vocabulary items
- **Daily Streak**: Track consecutive days of app usage

### Pro Features
- **Search**: Search across all vocabulary (English, Arabic, tags)
- **Quiz Mode**: Interactive quizzes per category with multiple question types
- **Settings**: Theme mode (System/Light/Dark), language display, reset progress

## Tech Stack

- **Flutter** (latest stable)
- **Provider** for state management
- **shared_preferences** for local persistence
- **audioplayers** for audio playback
- **Offline-first**: No network calls, no Firebase

## Project Structure

```
lib/
  main.dart
  app.dart
  models/
    category.dart
    vocab_item.dart
    enums.dart
  data/
    categories_data.dart
    vocab_data.dart
  providers/
    settings_provider.dart
    progress_provider.dart
    favorites_provider.dart
    quiz_provider.dart
    audio_provider.dart
  services/
    audio_service.dart
    storage_service.dart
  screens/
    home_screen.dart
    category_screen.dart
    vocab_detail_sheet.dart
    favorites_screen.dart
    search_screen.dart
    settings_screen.dart
    quiz/
      quiz_screen.dart
      quiz_result_screen.dart
  widgets/
    category_card.dart
    vocab_tile.dart
    progress_bar.dart
    segmented_language_toggle.dart
assets/
  images/
    animals/
    food/
    colors/
    phrases/
  audio/
    animals/
    food/
    colors/
    phrases/
```

## Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Add assets (optional):**
   The app is designed to work without actual asset files. Place images and audio files in the respective directories if you have them:
   - Images: `assets/images/{category}/{item_id}.png`
   - Audio: `assets/audio/{category}/{item_id}.mp3`

3. **Run the app:**
   ```bash
   flutter run
   ```

## Asset Fallback Behavior

The app gracefully handles missing assets:
- **Missing images**: Shows a fallback icon with colored container
- **Missing audio**: Shows a SnackBar message "Audio not available" and doesn't crash

## Data

All vocabulary data is hardcoded in `lib/data/vocab_data.dart`. The app includes:
- 12 Animals items
- 12 Food items
- 11 Colors items
- 14 Common Phrases items

Total: 49 vocabulary items across 4 categories.

## Quiz System

Each category has a quiz mode with:
- 8 questions per session (randomized)
- Multiple question types:
  - English to Arabic translation
  - Arabic to English translation
  - Audio recognition (play audio, select correct word)
- Score tracking with best score per category
- Review of wrong answers

## Progress Tracking

- Tracks learned items per category
- Shows progress percentage
- Displays progress bars on category cards
- Overall progress on home screen
- Daily streak counter

## Settings

- **Theme Mode**: System / Light / Dark (persisted)
- **Language Display**: EN only / AR only / Both (persisted)
- **Reset Progress**: Clear all learned items, favorites, and streak (with confirmation)

## License

This project is created for educational purposes.

