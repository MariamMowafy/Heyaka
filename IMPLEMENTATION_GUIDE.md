# Crochet Shop E-Commerce App

A fully-featured Flutter web-based e-commerce application for selling crochet items. The app is optimized for phone-sized screens and includes both customer and admin interfaces.

## Features Implemented

### Customer Features
- **Product Browsing**: View all crochet items with filtering by type (blankets, toys, gloves, hats)
- **Search**: Search products by name or description
- **Product Details**: View detailed product information including materials, colors, and sizes
- **Wishlist**: Add/remove favorite products
- **Shopping Cart**: Add items to cart with color and size selection
- **Checkout**: Complete order placement with shipping address and payment method selection
- **Order History**: Track all customer orders
- **Order Details**: View full order information with timeline
- **User Account**: Personal information and address management

### Admin Features
- **Admin Login**: Secure login with username (admin) and password (admin123)
- **Dashboard**: Real-time analytics showing:
  - Total sales
  - Total orders count
  - Delivered orders
  - Pending orders
  - Orders by status breakdown
  - Top selling products
- **Order Management**: View all orders with filtering and status display
- **Order Details**: Detailed order view for each order

## Data Structure

### Products
- ID, Name, Type, Price
- Images, Description
- Available colors, sizes, material
- Stock quantity
- Rating and review count

### Orders
- ID, User ID, Items list
- Total price, Status (pending/processing/shipped/delivered)
- Shipping address, Created/Delivered dates

### Reviews
- ID, Product ID, User ID
- Rating (1-5), Comment, Date

### Users
- ID, Email, Name
- Addresses (multiple), Wishlist

## Project Structure

```
lib/
├── config/
│   ├── routes.dart          # Route definitions
│   └── theme.dart           # App theme & colors
├── models/                  # Data models
│   ├── product.dart
│   ├── cart_item.dart
│   ├── order.dart
│   ├── review.dart
│   ├── user.dart
│   └── admin_analytics.dart
├── services/               # Business logic
│   ├── product_service.dart
│   ├── cart_service.dart
│   ├── order_service.dart
│   ├── review_service.dart
│   ├── auth_service.dart
│   └── analytics_service.dart
├── providers/             # State management (Provider)
│   ├── product_provider.dart
│   ├── cart_provider.dart
│   ├── order_provider.dart
│   ├── review_provider.dart
│   ├── auth_provider.dart
│   ├── user_provider.dart
│   └── analytics_provider.dart
├── screens/
│   ├── customer/
│   │   ├── home_screen.dart
│   │   ├── product_list_screen.dart
│   │   ├── product_detail_screen.dart
│   │   ├── cart_screen.dart
│   │   ├── checkout_screen.dart
│   │   ├── order_history_screen.dart
│   │   ├── order_detail_screen.dart
│   │   ├── wishlist_screen.dart
│   │   ├── search_screen.dart
│   │   └── account_screen.dart
│   └── admin/
│       ├── admin_login_screen.dart
│       ├── admin_dashboard_screen.dart
│       ├── admin_orders_screen.dart
│       └── admin_order_detail_screen.dart
├── widgets/              # Reusable UI components
│   ├── product_card.dart
│   ├── cart_item_card.dart
│   ├── review_card.dart
│   ├── custom_app_bar.dart
│   ├── bottom_nav_bar.dart
│   └── filter_bottom_sheet.dart
├── utils/
│   ├── constants.dart    # App constants & formatters
│   └── formatters.dart   # UI utilities & decorations
└── main.dart

assets/
└── data/
    ├── products.json       # Sample crochet products
    ├── orders.json         # Sample orders
    ├── reviews.json        # Sample reviews
    └── admin_credentials.json
```

## Technology Stack

- **Framework**: Flutter
- **State Management**: Provider
- **Data Source**: Local JSON files (easily replaceable with REST APIs)
- **Localization**: Intl package for date formatting

## How to Use

### Installation
1. Ensure Flutter is installed
2. Clone the repository
3. Run `flutter pub get` to install dependencies
4. Run `flutter run -d chrome` to run on web

### Admin Access
- Navigate to Home Screen → Click Admin Icon
- Username: `admin`
- Password: `admin123`

## Data Files

All data is loaded from JSON files in `assets/data/`:

- **products.json**: 8 sample crochet products with full details
- **orders.json**: 5 sample orders with various statuses
- **reviews.json**: 6 sample product reviews
- **admin_credentials.json**: Admin login credentials

## Future Enhancements

These features are ready to be integrated with REST APIs:
- Replace JSON loading with API calls in services
- Add real user authentication
- Implement payment processing
- Add email notifications
- Real-time inventory management
- Advanced analytics and reporting

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0
  intl: ^0.19.0
```

## Notes

- The app is optimized for phone-sized screens (responsive design)
- All prices are in USD
- Cart and orders persist during the session
- Admin dashboard shows real-time analytics based on available orders
- Colors, sizes, and materials are customizable per product
