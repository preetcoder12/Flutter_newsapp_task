# Flutter News App Task - Implementation Overview

I have developed the Android application following the provided UI specifications and technical requirements. The app features a modern, high-performance architecture using **Flutter Riverpod** for state management and **Hive** for offline persistence.

## 🚀 Key Features

### 1. Headlines Screen (Screen 1)
- **Pixel-Perfect UI**: Implemented the "HEADLINES" top bar and news cards with the exact typography (**Roboto Slab**) and color palette (#000000, #464646, #f2f2f2, #bababa).
- **Dynamic List**: Fetches real-time headlines from NewsAPI.org.
- **Animations**: Added `Hero` animations for seamless image transitions when tapping a news item.
- **Micro-interactions**: Pull-to-refresh and bouncing scroll physics for a premium feel.

### 2. News Details Screen (Screen 2)
- **Immersive Design**: A large, high-resolution header image with a custom dark gradient overlay for text readability.
- **Spec-Compliant Spacing**: Follows the 24dp/64dp vertical spacing guidelines and 24dp horizontal margins as specified.
- **Typography**: Strictly maps to the requested font sizes (29sp Bold for headings, 20sp for meta, 14sp for body).

### 3. Offline Capabilities (Persistence)
- **Hive Integration**: The app uses the Hive library for ultra-fast local storage. 
- **Offline-First Logic**: When the app is launched without internet, it automatically loads the last cached API response, ensuring the user can still read the news.
- **Image Caching**: Uses `cached_network_image` to ensure news images are available offline once viewed.

## 🏗 Architecture & Libraries

- **State Management**: `flutter_riverpod` (Modern, testable, and robust).
- **Networking**: `dio` (Powerful HTTP client with interceptors).
- **Local Database**: `hive` (NoSQL database for persistence).
- **Typography**: `google_fonts` (**Roboto Slab**).
- **Data Modeling**: Clean JSON serialization for the `Article` model.

## 📸 UI Snapshots Reference
| Feature | Implementation | Spec Match |
| :--- | :--- | :--- |
| **Colors** | #000000, #464646, #424242 | ✅ |
| **Typography** | Roboto Slab (29sp, 20sp, 14sp, 12sp) | ✅ |
| **Margins** | 16dp / 24dp horizontal | ✅ |
| **Spacing** | 24dp / 64dp vertical | ✅ |

## 🛠 How to Run
1. Ensure Flutter is installed.
2. Run `flutter pub get`.
3. Add your NewsAPI key in `lib/core/network/api_constants.dart` (one is provided for testing).
4. Run on an Android device/emulator: `flutter run`.

---
*Regular Git commits have been made to the local repository as requested.*
