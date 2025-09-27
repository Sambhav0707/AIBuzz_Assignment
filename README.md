# 📰 News App - Flutter Assignment

A modern Flutter news application with bookmark functionality, built using clean architecture principles and state management with BLoC/Cubit.

## 🚀 Features

- **📱 Modern UI/UX** - Beautiful, responsive design with smooth animations
- **🔐 Authentication** - Login system with persistent storage
- **📰 News Feed** - Real-time news from NewsData.io API
- **🔖 Bookmark System** - Save articles for offline reading
- **📱 Pagination** - Infinite scroll for seamless browsing
- **🔄 Pull-to-Refresh** - Refresh news feed with pull gesture
- **💾 Local Storage** - SQLite database for bookmarks
- **🎨 Enhanced Cards** - Attractive news cards with real-time bookmark feedback

## 📱 Project Assets

### News Images

<div align="center">
  <img src="assets/news1.jpg" alt="News Image 1" width="200"/>
  <img src="assets/news2.jpg" alt="News Image 2" width="200"/>
  <img src="assets/news3.jpg" alt="News Image 3" width="200"/>
  <img src="assets/news4.jpg" alt="News Image 4" width="200"/>
</div>

### App Screenshots

> **Note**: App screenshots will be added here once the app is running. Follow the instructions below to add your own screenshots.

#### How to Add Screenshots

1. **Run the app** on your device/emulator
2. **Take screenshots** of each screen:
   - Login screen with form
   - Home screen with news feed
   - Bookmark screen with saved articles
   - Individual news card component
3. **Save images** to `assets/screenshots/` folder
4. **Update this section** with actual image references

#### Screenshot Requirements

- **Resolution**: 1080x1920 (9:16 aspect ratio)
- **Format**: PNG
- **Naming**: Use descriptive names (login_screen.png, home_screen.png, etc.)

<!-- App Screenshots will be added here:
<div align="center">
  <img src="assets/screenshots/login_screen.png" alt="Login Screen" width="200"/>
  <img src="assets/screenshots/home_screen.png" alt="Home Screen" width="200"/>
  <img src="assets/screenshots/bookmark_screen.png" alt="Bookmark Screen" width="200"/>
  <img src="assets/screenshots/news_card.png" alt="News Card" width="200"/>
</div>
-->

## 🏗️ Architecture

### Clean Architecture Structure

```
lib/
├── core/                           # Core functionality
│   ├── common/                     # Shared components
│   │   ├── cubit/                  # AuthCubit for authentication
│   │   ├── widgets/                # Reusable widgets
│   │   └── main_screen.dart        # Main routing screen
│   └── services/                   # Core services
│       ├── database_helper.dart    # SQLite database operations
│       └── get_storage_service.dart # Local storage service
├── features/                       # Feature modules
│   ├── auth/                       # Authentication feature
│   │   └── presentation/
│   │       └── screens/
│   │           └── login_screen.dart
│   ├── home/                       # News feed feature
│   │   ├── bloc/                   # HomeBloc for state management
│   │   ├── data/
│   │   │   ├── models/             # Data models
│   │   │   └── repository/         # Data repository
│   │   └── presentation/
│   │       ├── screens/
│   │       └── widgets/
│   └── bookmark/                   # Bookmark feature
│       ├── bloc/                   # BookmarkBloc
│       └── presentation/
│           ├── screens/
│           └── widgets/
└── main.dart                       # App entry point
```

### State Management

- **AuthCubit** - Manages authentication state
- **HomeBloc** - Manages news feed state and pagination
- **BookmarkBloc** - Manages bookmark operations

### Data Flow

1. **UI Layer** → Triggers events
2. **BLoC/Cubit** → Processes business logic
3. **Repository** → Handles data operations
4. **Database/API** → Data persistence

## 🛠️ Setup Instructions

### Prerequisites

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd aibuzz_assignment
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Environment Variables**
   ```bash
   # Copy the example environment file
   cp env.example .env
   
   # Edit .env file with your API key
   nano .env
   ```

4. **Configure API Key**
   - Get your API key from [NewsData.io](https://newsdata.io/)
   - Update the `.env` file:
   ```env
   API_URL=https://newsdata.io/api/1/latest?apikey=
   API_KEY=your_actual_api_key_here
   ```

5. **Run the application**
   ```bash
   flutter run
   ```

## 🔧 Environment Configuration

### .env File Setup

Create a `.env` file in the root directory with the following variables:

```env
# News API Configuration
API_URL=https://newsdata.io/api/1/latest?apikey=
API_KEY=your_api_key_here

# Database Configuration
DB_NAME=news_database.db
DB_VERSION=1

# App Configuration
APP_NAME=News App
APP_VERSION=1.0.0

# Debug Configuration
DEBUG_MODE=true
LOG_LEVEL=debug
```

### Getting API Key

1. Visit [NewsData.io](https://newsdata.io/)
2. Sign up for a free account
3. Get your API key from the dashboard
4. Add it to your `.env` file

## 📦 Dependencies

### Core Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  flutter_bloc: ^8.1.3
  bloc: ^8.1.2
  
  # Local Storage
  get_storage: ^2.1.1
  sqflite: ^2.3.0
  path: ^1.8.3
  
  # Environment Variables
  flutter_dotenv: ^5.1.0
  
  # HTTP Requests
  http: ^1.1.0
  
  # URL Launcher
  url_launcher: ^6.2.1
```

### Dev Dependencies

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

## 🗄️ Database Schema

### Bookmarks Table

```sql
CREATE TABLE bookmarks(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  description TEXT,
  imageUrl TEXT,
  link TEXT NOT NULL,
  pubDate TEXT NOT NULL,
  sourceName TEXT NOT NULL,
  createdAt TEXT NOT NULL
)
```

## 🎨 UI Components

### Enhanced News Card

- **Real-time bookmark feedback** - Instant visual response
- **Smooth animations** - Scale effects on interactions
- **Error handling** - Graceful image loading fallbacks
- **Responsive design** - Adapts to different screen sizes

### Bookmark Card

- **Optimized for bookmark screen** - Always shows bookmarked state
- **Remove functionality** - One-tap bookmark removal
- **Consistent styling** - Matches enhanced news card design

## 🔄 State Management Flow

### Authentication Flow

```
LoginScreen → AuthCubit.login() → GetStorageService.storeCredentials() → AuthAuthenticated → MainScreen → HomeScreen
```

### News Loading Flow

```
HomeScreen → HomeBloc.add(GetNewsEvent) → NewsRepository.getNews() → HomeLoaded → UI Update
```

### Bookmark Flow

```
EnhancedNewsCard → BookmarkBloc.add(AddBookmarkEvent) → DatabaseHelper.addBookmark() → BookmarkLoaded → UI Update
```

## 🚀 Key Features Explained

### 1. Authentication System

- **AuthCubit** manages login state
- **Persistent storage** using GetStorage
- **Automatic routing** based on auth state
- **Logout functionality** with data cleanup

### 2. News Feed

- **Pagination** - Infinite scroll loading
- **Pull-to-refresh** - Manual refresh capability
- **Error handling** - Network failure recovery
- **Loading states** - Visual feedback during operations

### 3. Bookmark System

- **SQLite database** for local storage
- **Real-time updates** - Immediate visual feedback
- **Offline access** - Read bookmarked articles without internet
- **Cross-screen sync** - Home and bookmark screens stay synchronized

## 🧪 Testing

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/home/bloc/home_bloc_test.dart

# Run with coverage
flutter test --coverage
```

## 📱 Platform Support

- **Android** - API level 21+ (Android 5.0+)
- **iOS** - iOS 11.0+
- **Web** - Modern browsers

## 🔒 Security Considerations

- **API keys** stored in environment variables
- **Local storage** uses app's private directory
- **No sensitive data** in version control
- **Database encryption** available (configurable)

## 🐛 Troubleshooting

### Common Issues

1. **API Key Issues**
   - Ensure `.env` file exists and contains valid API key
   - Check API key permissions on NewsData.io dashboard

2. **Database Issues**
   - Clear app data and restart
   - Check database permissions

3. **Build Issues**
   - Run `flutter clean && flutter pub get`
   - Check Flutter and Dart SDK versions

## 📄 License

This project is part of a Flutter assignment and is for educational purposes.

## 👨‍💻 Developer

Built with ❤️ using Flutter and clean architecture principles.

---

## 📞 Support

For issues and questions, please check the troubleshooting section or create an issue in the repository.