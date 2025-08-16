# 🎫 Thrillathon - Complete Event Ticketing App

A comprehensive Flutter-based event ticketing application with end-to-end functionality for event discovery, ticket purchasing, payment processing, and ticket management.

## ✨ Features

### 🔐 Authentication & User Management
- User registration and login
- Secure JWT-based authentication
- User profile management
- Password reset functionality
- Secure local storage

### 🎪 Event Management
- Browse available events
- Event categories and filtering
- Search functionality
- Event details with images
- Real-time ticket availability
- Event reminders and notifications

### 🎟️ Ticket Management
- Interactive ticket browsing
- Detailed ticket information
- Quantity selection
- Availability tracking
- Price tiers and categories
- Ticket validation

### 💳 Payment System
- Multiple payment methods:
  - Credit/Debit Cards
  - UPI
  - Digital Wallets
  - Bank Transfer
- Secure payment processing
- Promo code support
- Price breakdown with taxes
- Payment history
- Refund management

### 📱 QR Code Integration
- QR code generation for tickets
- Secure ticket validation
- Real-time scanning
- Anti-fraud measures

### 🔔 Notification System
- Real-time notifications
- Purchase confirmations
- Event reminders
- Payment alerts
- Push notifications
- In-app notification center

### 📊 User Dashboard
- Purchase history
- Active tickets
- Payment tracking
- Profile management
- Settings and preferences

## 🏗️ Architecture

### Project Structure
```
lib/
├── app.dart                        # Main app configuration and routing
├── main.dart                       # App entry point
├── navigation_menu.dart             # Bottom navigation
│
├── common/
│   ├── controllers/
│   │   └── demo_data_controller.dart    # Demo data management
│   ├── services/
│   │   └── api_service.dart             # API communication layer
│   └── widgets/                         # Reusable UI components
│
├── features/
│   ├── authentication/
│   │   ├── controllers/
│   │   │   └── auth_controller.dart     # Authentication logic
│   │   ├── models/
│   │   │   └── user_model.dart          # User data model
│   │   └── screens/                     # Login, register screens
│   │
│   ├── events/
│   │   ├── controllers/
│   │   ├── models/
│   │   │   └── event_model.dart         # Event data model
│   │   └── screens/                     # Event listing, details
│   │
│   ├── shop/
│   │   ├── controllers/
│   │   │   └── ticket_controller.dart   # Ticket management
│   │   ├── models/
│   │   │   ├── ticket_model.dart        # Ticket data model
│   │   │   └── purchase_model.dart      # Purchase data model
│   │   └── screens/                     # Ticket screens
│   │
│   ├── payments/
│   │   ├── controllers/
│   │   │   └── payment_controller.dart  # Payment processing
│   │   ├── models/
│   │   │   └── payment_model.dart       # Payment data model
│   │   └── screens/
│   │       └── payment_screen.dart      # Payment interface
│   │
│   ├── notifications/
│   │   ├── controllers/
│   │   │   └── notification_controller.dart
│   │   ├── models/
│   │   │   └── notification_model.dart
│   │   └── screens/
│   │       └── notification_screen.dart
│   │
│   ├── qr_code/
│   │   └── models/
│   │       └── qr_code_model.dart       # QR code data model
│   │
│   └── personalization/
│       └── screens/
│           └── profile_screen.dart      # User profile
│
└── utils/
    ├── constant/
    │   └── colors.dart                  # App color scheme
    ├── helpers/
    └── theme/
        └── theme.dart                   # App theme configuration
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd thrillathon
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.5                    # State management
  get_storage: ^2.1.1            # Local storage
  http: ^1.1.0                   # HTTP requests
  cached_network_image: ^3.3.0   # Image caching
  image_picker: ^1.0.4           # Image selection
  logger: ^2.0.2+1               # Logging
  iconsax: ^0.0.8               # Icons
  intl: ^0.19.0                 # Internationalization

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

## 📱 App Flow

### 1. Onboarding & Authentication
- Welcome screens
- User registration/login
- Profile setup

### 2. Event Discovery
- Browse events by category
- Search and filter
- View event details
- Check availability

### 3. Ticket Selection
- Select tickets
- Choose quantity
- View pricing

### 4. Payment Process
- Choose payment method
- Apply promo codes
- Review order
- Process payment

### 5. Ticket Management
- View purchased tickets
- Generate QR codes
- Track usage
- Download receipts

## 🎨 UI/UX Features

### Design System
- Consistent color scheme
- Material Design 3
- Responsive layouts
- Dark/Light theme support
- Custom animations

### User Experience
- Intuitive navigation
- Quick actions
- Smart defaults
- Error handling
- Loading states
- Offline support

## 🔧 Key Components

### State Management (GetX)
```dart
// Example: Ticket Controller
class TicketController extends GetxController {
  final RxList<TicketModel> tickets = <TicketModel>[].obs;
  final RxBool isLoading = false.obs;
  
  Future<void> loadTickets() async {
    // Load tickets logic
  }
}
```

### API Service Layer
```dart
// Centralized API communication
class ApiService {
  Future<Map<String, dynamic>> processPayment(
    Map<String, dynamic> paymentData,
    String token,
  ) async {
    // Payment processing logic
  }
}
```

### Notification System
```dart
// Real-time notifications
class NotificationController extends GetxController {
  void notifyTicketPurchased(String ticketName, double amount) {
    // Send purchase notification
  }
}
```

## 🛡️ Security Features

- Secure authentication with JWT
- Encrypted local storage
- Payment data protection
- QR code validation
- Anti-fraud measures
- Session management

## 🧪 Testing

### Unit Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter test integration_test/
```

### Widget Tests
```bash
flutter test test/widget_test.dart
```

## 📊 Performance

### Optimizations
- Image caching and compression
- Lazy loading
- Efficient state management
- Memory management
- Battery optimization

### Monitoring
- Error tracking
- Performance metrics
- User analytics
- Crash reporting

## 🔮 Future Enhancements

### Planned Features
- [ ] Social sharing
- [ ] Event recommendations
- [ ] Live chat support
- [ ] Loyalty program
- [ ] Group bookings
- [ ] Seat selection
- [ ] Event reviews
- [ ] Wishlist functionality
- [ ] Calendar integration
- [ ] Barcode scanning

### Technical Improvements
- [ ] Backend integration
- [ ] Real-time updates
- [ ] Push notifications
- [ ] Offline functionality
- [ ] Performance optimization
- [ ] Accessibility improvements

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make changes
4. Write tests
5. Submit pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support and questions:
- Create an issue on GitHub
- Email: support@thrillathon.com
- Documentation: [docs.thrillathon.com](docs.thrillathon.com)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- GetX for state management
- Material Design team
- Open source community

---

**Built with ❤️ using Flutter**
