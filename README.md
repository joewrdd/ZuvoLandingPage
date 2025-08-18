# 🚀 Flutter Web Starter Template

## ✨ Features

- 🎨 **Responsive Design** - Desktop, tablet, and mobile layouts
- 🧭 **Top Navigation Bar** - Modern web-style navigation with hover effects
- 🎯 **Professional Architecture** - Clean, scalable code structure
- 🔧 **Customizable Components** - Easy to modify for different apps
- 📱 **Mobile-First** - Progressive enhancement from mobile to desktop
- 🌐 **Backend Agnostic** - Works with any API (HTTP, Firebase, Dart Frog, etc.)
- 🎭 **Multiple Themes** - Support for different app styles and branding
- 📦 **Rich Dependencies** - Pre-configured with essential packages

## 🛠️ Getting Started

### Prerequisites

- Flutter SDK 3.13.0+
- Dart 3.0.0+
- Web browser for testing

### Quick Start

1. **Clone & Setup**

   ```bash
   git clone <your-template-repo>
   cd flutter-web-starter
   flutter pub get
   ```

2. **Run the App**

   ```bash
   flutter run -d chrome
   ```

3. **Customize for Your Project**
   - Update `pubspec.yaml` with your app name and details
   - Replace logo and branding in `assets/`
   - Configure navigation routes in `lib/routes/routes.dart`
   - Customize colors and themes in `lib/utils/constants/`

## 📁 Project Structure

```
lib/
├── 📱 ui/                      # User Interface
│   ├── navigation/             # Top nav bar & controllers
│   ├── main/screens/          # Main app screens
│   └── auth/                  # Authentication screens
├── 🔧 utils/                   # Utilities & Constants
│   ├── constants/             # Colors, sizes, strings
│   ├── formatters/            # Data formatting utilities
│   ├── validators/            # Input validation
│   └── helpers/               # Helper functions
├── 🌐 data/                    # Data Layer
│   ├── api/                   # API client & exceptions
│   └── services/              # Business logic services
├── 🎨 common/                  # Reusable Components
│   └── widgets/               # Custom widgets
└── 📍 routes/                  # Navigation & routing
```

## 🎨 Customization Guide

### 🎯 Navigation Bar

```dart
// Basic usage
const TopNavigationBar()

// Fully customized
TopNavigationBar(
  backgroundColor: Colors.blue,
  logo: Image.asset('assets/logo.png'),
  menuItems: [
    NavMenuItem(route: '/products', label: 'Products', icon: Icons.store),
  ],
  customActions: [SearchWidget(), UserMenu()],
)
```

### 🎨 Responsive Layouts

```dart
SiteLayout(
  topNavBar: CustomTopNav(),      // Custom navigation
  useSidebar: true,               // Enable sidebar (desktop)
  desktop: DesktopHomePage(),
  tablet: TabletHomePage(),
  mobile: MobileHomePage(),
)
```

### 🌈 Theming

- **Colors**: `lib/utils/constants/colors.dart`
- **Fonts**: `pubspec.yaml` (Urbanist & SF Pro Display included)
- **Sizes**: `lib/utils/constants/sizes.dart`

## 🔌 Backend Integration

### HTTP API

```dart
// Using built-in API client
final response = await ApiClient().get('/users');
final users = response.data;
```

### Exception Handling

```dart
try {
  await ApiClient().post('/login', data: credentials);
} on UnauthorizedException {
  // Handle auth errors
} on NetworkException {
  // Handle network errors
}
```

## 📦 Key Dependencies

| Category                | Package                   | Purpose                     |
| ----------------------- | ------------------------- | --------------------------- |
| 🎯 **State Management** | `get`                     | Reactive state & navigation |
| 🌐 **HTTP Client**      | `dio`                     | API communication           |
| 🎨 **UI Components**    | `iconsax`, `flutter_svg`  | Icons & graphics            |
| 📱 **Responsive**       | `flutter_advanced_drawer` | Mobile navigation           |
| 🔧 **Utilities**        | `intl`, `logger`          | Formatting & debugging      |

## 🚀 Quick Deployment

### Web Deployment

```bash
flutter build web --release
# Deploy dist/ folder to your hosting provider
```

### Environment Configuration

```bash
# Create .env file
API_BASE_URL=https://your-api.com
APP_NAME=Your App Name
```

## 💡 Template Usage Examples

### 🛒 E-commerce App

- Enable product catalog navigation
- Add shopping cart components
- Customize for retail branding

### 📊 Dashboard App

- Enable sidebar for admin panels
- Add data visualization widgets
- Configure for business metrics

### 🌐 Marketing Site

- Focus on landing page components
- Add call-to-action elements
- Optimize for lead generation

## 🔧 Development Tips

1. **Hot Reload**: Use `r` in terminal for quick reloads
2. **Widget Inspector**: Enable in browser dev tools
3. **Performance**: Monitor frame rates in debug mode
4. **Responsive Testing**: Use browser responsive mode

## 📚 Useful Resources

- 📖 [Flutter Web Documentation](https://docs.flutter.dev/platform-integration/web)
- 🎯 [GetX State Management](https://pub.dev/packages/get)
- 🎨 [Material Design Guidelines](https://material.io/design)
- 🌐 [Responsive Design Patterns](https://web.dev/responsive-web-design-basics/)

## 🔄 Updates & Maintenance

This template is regularly updated with:

- Latest Flutter SDK compatibility
- New package integrations
- Performance improvements
- Bug fixes and optimizations

## 📝 License

MIT License - Feel free to use for personal and commercial projects.

---

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

_For questions or improvements, feel free to open an issue or contribute to the template._
