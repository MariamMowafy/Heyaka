# 🎨 Design Update Visual Guide

## Color Palette

```
┌─────────────────────────────────────────────┐
│ PRIMARY COLOR: #DC4B7A (Vibrant Pink)       │
│ RGB: 220, 75, 122                           │
│ Used for: Main buttons, links, accents      │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│ SECONDARY COLOR: #F8EDF0 (Light Pink)       │
│ RGB: 248, 237, 240                          │
│ Used for: Backgrounds, cards, accents       │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│ BACKGROUND: #FFFFFF (White)                 │
│ RGB: 255, 255, 255                          │
│ Used for: Main background, cards            │
└─────────────────────────────────────────────┘
```

## Top Navigation Bar Structure

```
┌────────────────────────────────────────────────────────────────┐
│  🧶 Crochet Shop  |  Home  Shop  Search  Wishlist  Orders  | 🛒 💳 │
├────────────────────────────────────────────────────────────────┤
│                                                                  │
│  [DESKTOP VIEW]                                                │
│  - Brand on left                                               │
│  - Text navigation in center                                   │
│  - Action buttons on right                                     │
│  - Active page has underline indicator                         │
│                                                                │
└────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────┐
│  Crochet Shop         🛒  💳    │
├─────────────────────────────────┤
│                                   │
│  [MOBILE VIEW]                   │
│  - Brand on left                 │
│  - No text links (saves space)   │
│  - Icons on right                │
│  - Tap to navigate               │
│                                  │
└─────────────────────────────────┘
```

## Carousel Banner Structure

```
┌────────────────────────────────────────────┐
│         [CAROUSEL SLIDE]                   │
│  ┌──────────────────────────────────────┐  │
│  │ ┌─────────────────────────────────┐  │  │
│  │ │ 20% OFF        🧶               │  │  │
│  │ │ Cozy Blankets                   │  │  │
│  │ │ Stay warm with our hand-made    │  │  │
│  │ │ blankets                        │  │  │
│  │ │                                 │  │  │
│  │ │ [ SHOP NOW ]                    │  │  │
│  │ │                                 │  │  │
│  │ └─────────────────────────────────┘  │  │
│  └──────────────────────────────────────┘  │
│                                             │
│  ◉ ○ ○  (indicator dots)                  │
│                                             │
└────────────────────────────────────────────┘

Features:
- 3 rotating banners
- Auto-rotates every 5 seconds
- Different colors per banner
- Large emoji display
- "Shop Now" button
- Interactive dots to jump to slides
```

## Page Layout Example (Home Screen)

```
┌─────────────────────────────────────────────────────┐
│  🧶 Crochet Shop | Home Shop Search Wishlist Orders | 🛒 💳 │
├─────────────────────────────────────────────────────┤
│                                                       │
│  ┌──────────────────────────────────────────────┐   │
│  │  20% OFF        🧶                           │   │
│  │  Cozy Blankets                               │   │
│  │  [SHOP NOW]                                  │   │
│  │                                              │   │
│  │  ◉ ○ ○                                       │   │
│  └──────────────────────────────────────────────┘   │
│                                                       │
│  ┌────────────────────────────────────────────┐    │
│  │ 🧶 Welcome to Crochet Shop                 │    │
│  │ Discover handmade crochet items...         │    │
│  └────────────────────────────────────────────┘    │
│                                                       │
│  Featured Products                                   │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐          │
│  │ Product  │  │ Product  │  │ Product  │          │
│  │ Card 1   │  │ Card 2   │  │ Card 3   │          │
│  └──────────┘  └──────────┘  └──────────┘          │
│                                                       │
└─────────────────────────────────────────────────────┘
```

## Navigation Flow

```
Home (Featured)
  ↓
  ├─→ Shop (All Products)
  │   └─→ Product Detail
  │       └─→ Add to Cart
  │
  ├─→ Search
  │   └─→ Product Detail
  │
  ├─→ Wishlist
  │
  ├─→ Orders
  │   └─→ Order Detail
  │
  └─→ Account
      └─→ Profile Settings

[All screens maintain TopNavBar]
```

## Carousel Banners Details

### Banner 1: Cozy Blankets
- **Color**: #DC4B7A (Primary Pink)
- **Emoji**: 🧶
- **Offer**: 20% OFF
- **CTA**: Shop Now

### Banner 2: Adorable Toys  
- **Color**: #E8699F (Lighter Pink)
- **Emoji**: 🧸
- **Offer**: NEW COLLECTION
- **CTA**: Shop Now

### Banner 3: Winter Essentials
- **Color**: #C23B6A (Darker Pink)
- **Emoji**: 🎀
- **Offer**: LIMITED TIME
- **CTA**: Shop Now

## Responsive Breakpoints

```
Desktop (> 600px):
├─ Full navigation text visible
├─ All nav links shown
├─ Action buttons with labels
├─ 400px carousel height
└─ Full product grid

Mobile (< 600px):
├─ Navigation icons only
├─ Hidden nav link text
├─ Icon-only action buttons
├─ 300px carousel height
└─ Vertical stacking
```

## File Structure

```
lib/widgets/
├─ top_nav_bar.dart          [NEW] Browser-like navbar
├─ carousel_banner.dart       [NEW] Carousel component
├─ product_card.dart
├─ cart_item_card.dart
├─ review_card.dart
├─ custom_app_bar.dart
├─ bottom_nav_bar.dart        [DEPRECATED - no longer used]
└─ filter_bottom_sheet.dart

lib/screens/customer/
├─ home_screen.dart           [UPDATED] Uses TopNavBar + Carousel
├─ product_list_screen.dart   [UPDATED] Uses TopNavBar
├─ cart_screen.dart           [UPDATED] Uses TopNavBar
├─ search_screen.dart         [UPDATED] Uses TopNavBar
├─ wishlist_screen.dart       [To update]
├─ account_screen.dart        [To update]
├─ checkout_screen.dart
├─ order_history_screen.dart
├─ order_detail_screen.dart
└─ product_detail_screen.dart

lib/config/
├─ theme.dart                 [UPDATED] New colors
└─ routes.dart
```

## Key Features Summary

### 🎯 Top Navigation Bar
- ✅ Fixed at top (browser-like)
- ✅ Text-based with minimal icons
- ✅ Responsive design
- ✅ Active page indicator (underline)
- ✅ Cart and Account always accessible
- ✅ Works on all screen sizes

### 🎠 Carousel Banner
- ✅ 3 beautiful banners
- ✅ Auto-rotates every 5 seconds
- ✅ Smooth animations (800ms)
- ✅ Interactive dot indicators
- ✅ "Shop Now" button on each
- ✅ Gradient backgrounds
- ✅ Responsive sizing

### 🎨 Color Scheme
- ✅ Primary: #DC4B7A (Vibrant Pink)
- ✅ Secondary: #F8EDF0 (Light Pink)
- ✅ Background: White
- ✅ Professional, feminine aesthetic
- ✅ High contrast, accessible

### 📱 Responsive Design
- ✅ Mobile-optimized
- ✅ Desktop-friendly
- ✅ Adaptive layouts
- ✅ Touch-friendly sizes
- ✅ Works on all devices

---

## Usage Examples

### Using TopNavBar in a Screen
```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: TopNavBar(currentIndex: 0), // 0 for home, 1 for shop, etc.
    body: // ... content
  );
}
```

### Using CarouselBanner
```dart
CarouselBanner(
  onShopNow: () {
    Navigator.pushNamed(context, AppRoutes.productList);
  },
)
```

---

**Design System Ready! 🚀**

All visual elements are designed for a professional, modern e-commerce experience optimized for both web and mobile users.
