# BEATΣ - Hacker Edition

A cross-platform Flutter application for amateur music creators featuring a nostalgic hacker aesthetic. Create, share, and discover beats with an immersive terminal-inspired interface.

## ✨ Features

### 🎵 Music Creation
- **16-Step Sequencer**: Program drum patterns and rhythms with an intuitive grid interface
- **Multi-track Mixer**: Create complex beats with multiple instrument tracks (Drums, Synth, Bass, Samples)
- **Real-time BPM Control**: Adjust tempo from 60-200 BPM on the fly
- **Pattern Sequencer**: Arrange patterns into complete songs
- **Track Controls**: Individual mute, solo, volume, and pan controls per track

### 🖥️ Nostalgic Hacker Aesthetic
- **CRT Monitor Effects**: Authentic scanline overlay and vignette effects
- **Matrix Green Theme**: Classic terminal color scheme with amber accents
- **ASCII Art**: Custom logo and decorative elements
- **Monospace Fonts**: VT323 and Fira Code for that retro coding feel
- **Glitch Effects**: Text shadow effects for added visual flair
- **Terminal-style UI**: Command-line inspired navigation and controls

### 🌐 Social & Sharing (Planned)
- **Project Management**: Save and load beat projects locally
- **Export Options**: Export beats to WAV, MP3, OGG formats
- **Social Media Integration**: Share beats via Twitter, Facebook, Instagram, TikTok
- **Streaming Platform Support**: SoundCloud, YouTube Music, Spotify guidance
- **Community Feed**: Browse and discover beats from other creators
- **User Profiles**: Track stats and followers

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.7.2 or later
- Dart 3.7.2 or later

### Installation

1. **Navigate to the project**:
```bash
cd beat_maker_app
```

2. **Install dependencies**:
```bash
flutter pub get
```

3. **Generate JSON serialization code**:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Run the app**:
```bash
# For Windows
flutter run -d windows

# For Web
flutter run -d chrome

# For mobile
flutter run
```

## 🎨 Theme & Design

### Color Palette
- **Matrix Green**: `#00FF41` - Primary UI color
- **Amber**: `#FFB000` - Accent color
- **Dark Background**: `#0D0208` - Main background
- **Deep Purple**: `#1A1423` - Secondary background
- **Accent Red**: `#FF006E` - Errors and recording

### Typography
- **VT323**: Display text and ASCII art
- **Fira Code**: UI text and code-style elements

## 🚧 Next Steps

This is a foundational implementation. To complete:

1. **Implement Audio Engine**: Add real audio playback with `audioplayers`
2. **Add Firebase**: Configure for authentication and cloud storage
3. **Implement Export**: Add audio file export functionality
4. **API Integration**: Connect streaming platforms
5. **Add More Sounds**: Include sample library in assets
6. **Testing**: Add unit and widget tests

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
├── screens/                  # App screens
├── widgets/                  # UI components
├── services/                 # Business logic
├── providers/                # State management
└── theme/                    # App styling
```

## 🎯 Target Platforms

- ✅ Windows, Web, Android, iOS, macOS, Linux

---

**> SYSTEM READY. START MAKING BEATS._**
