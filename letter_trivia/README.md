# 🎯 Letter Trivia

A fun, knowledge-based trivia game where players spin a wheel to get a random letter (A-Z) and answer questions based on that letter across multiple difficulty levels.

![Flutter](https://img.shields.io/badge/Flutter-3.38.1-blue.svg)
![Platform](https://img.shields.io/badge/platform-iOS%20%7C%20Android%20%7C%20Web-lightgrey.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## ✨ Features

- 🎡 **Spin Wheel**: Random letter selection (A-Z)
- 📚 **Multiple Difficulty Levels**:
  - **Easy**: Simple questions (countries, places, things, names)
  - **Medium**: Challenging questions (e.g., "country starting and ending with same letter")
  - **Hard**: Advanced questions (organs, science terms, historical figures)
  - **Genius**: Brain-teasing riddles worth 100 points each
- 🎯 **Progressive Scoring System**:
  - Easy: 10 points per question (5 questions to advance)
  - Medium: 20 points per question (10 questions to advance)
  - Hard: 50 points per question (20 questions to advance)
  - Genius: 100 points per riddle (5 riddles)
- 🎨 **Kid-Friendly UI**: Bright, colorful design with smooth animations
- 🎉 **Celebrations**: Confetti animations on stage completion
- 🔊 **Sound Effects**: Audio feedback for spins, correct/incorrect answers
- 📱 **Cross-Platform**: Works on iOS, Android, and Web

## 🎮 How to Play

1. **Spin the Wheel**: Tap the spin button to get a random letter
2. **Choose Difficulty**: Select Easy, Medium, or Hard
3. **Answer Questions**: Type your answer based on the prompt
4. **Progress**: Answer correctly to earn points and advance stages
5. **Genius Mode**: After completing Hard mode, unlock challenging riddles!

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.3.0 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDE)

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd letter_trivia
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate splash screen and icons**
   ```bash
   flutter pub run flutter_native_splash:create
   flutter pub run flutter_launcher_icons
   ```

4. **Run the app**
   ```bash
   # For web
   flutter run -d chrome
   
   # For Android
   flutter run -d android
   
   # For iOS (requires Xcode)
   flutter run -d ios
   ```

## 📁 Project Structure

```
letter_trivia/
├── lib/
│   ├── main.dart              # Main app entry point
│   ├── data/
│   │   └── trivia_data.dart  # Trivia data and validation logic
│   └── services/
│       └── sound_service.dart # Sound effects service
├── assets/
│   ├── audio/                # Sound effect files
│   ├── data/
│   │   └── trivia_data.json  # Trivia questions dataset
│   └── images/               # App icons and splash screens
├── android/                  # Android platform files
├── ios/                      # iOS platform files
└── web/                      # Web platform files
```

## 🛠️ Technologies Used

- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language
- **Google Fonts**: Custom typography
- **audioplayers**: Sound effects
- **confetti**: Celebration animations
- **flutter_native_splash**: Splash screen generation
- **flutter_launcher_icons**: App icon generation

## 📱 Building for Release

### Android

```bash
flutter build apk --release
# or for App Bundle (recommended for Play Store)
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
# Then open ios/Runner.xcworkspace in Xcode to archive and upload
```

### Web

```bash
flutter build web --release
```

## 🎯 Game Logic

The game uses curated datasets to ensure:
- **Valid Questions**: Only prompts that have valid answers are shown
- **No Repetition**: Questions don't repeat within the same letter/stage
- **Smart Validation**: Case-insensitive, punctuation-tolerant answer checking
- **Progressive Difficulty**: Questions get harder as you advance stages

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](<your-repo-url>/issues).

## 👤 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- All the open-source packages used in this project
- Testers and feedback providers

---

Made with ❤️ using Flutter
