# Quick Start Guide

## Prerequisites
- Flutter SDK installed
- Web platform enabled: `flutter config --enable-web`

## Running the App

1. **Navigate to project directory:**
   ```bash
   cd /Users/mariammowafy/Documents/test_app
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app on Chrome:**
   ```bash
   flutter run -d chrome
   ```

4. **Run the app on Safari (macOS):**
   ```bash
   flutter run -d macos
   ```

## Features Guide

### Customer App
The app launches on the Home screen. Use the bottom navigation to explore:

1. **Home** (🏠): Featured products and welcome banner
2. **Search** (🔍): Search for crochet items by name
3. **Cart** (🛒): View and manage shopping cart
4. **Wishlist** (❤️): Saved favorite items
5. **Account** (👤): User profile and order history

### Key Actions:
- **Browse Products**: Tap on product cards to view details
- **Add to Cart**: In product detail screen, select color/size and add to cart
- **Checkout**: Go to cart → tap Checkout → enter shipping address → place order
- **View Orders**: Account → Order History
- **Add to Wishlist**: Heart icon on product cards

### Admin Dashboard
Access admin features:
1. From Home screen, look for admin navigation (typically at the top)
2. Or navigate to `/admin-login` route
3. **Credentials**:
   - Username: `admin`
   - Password: `admin123`

### Admin Features:
- **Dashboard**: View analytics, sales stats, order breakdown
- **Orders**: Manage all customer orders
- **Order Details**: View full order information

## Sample Data

### Products (8 items):
- Cozy Throw Blanket - $45.99
- Amigurumi Dinosaur - $18.50
- Wool Winter Gloves - $22.00
- Beanie Hat - $25.00
- Decorative Cushion - $35.50
- Baby Blanket - $38.00
- Cat Plush Toy - $15.50
- Scarf - $28.00

### Test Orders:
- 5 sample orders with various statuses (pending, processing, shipped, delivered)

### Test Reviews:
- 6 sample reviews with ratings (1-5 stars)

## Routes Available

Customer Routes:
- `/` - Home
- `/products` - Product List
- `/product/:id` - Product Detail
- `/search` - Search
- `/cart` - Shopping Cart
- `/checkout` - Checkout
- `/orders` - Order History
- `/order/:id` - Order Detail
- `/wishlist` - Wishlist
- `/account` - Account

Admin Routes:
- `/admin-login` - Admin Login
- `/admin-dashboard` - Dashboard
- `/admin-orders` - Orders
- `/admin-order/:id` - Order Detail

## Troubleshooting

### Port Already in Use
```bash
lsof -i :8080
kill -9 <PID>
```

### Clear Cache and Reinstall
```bash
flutter clean
flutter pub get
flutter run -d chrome
```

### Check Flutter Web Status
```bash
flutter devices
flutter run -d web-server
```

## Project Structure

```
lib/
├── main.dart              # App entry point
├── config/                # Routes and theme
├── models/                # Data classes
├── services/              # Business logic
├── providers/             # State management
├── screens/               # UI screens
├── widgets/               # Reusable components
└── utils/                 # Constants and utilities
```

## Next Steps

To integrate with a real API:
1. Modify service files in `lib/services/`
2. Replace JSON loading with HTTP requests
3. Implement real authentication
4. Add payment processing
5. Set up backend server

## Support

For issues or questions, check:
- Compilation errors: `flutter analyze`
- Widget tree: Use DevTools inspector
- Network calls: Use Chrome DevTools
