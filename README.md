# Pet Shop Application 🐾

A comprehensive Flutter-based Pet Shop mobile application with a modern, user-friendly interface for browsing pet products and services.

## Features ✨

### 1. **Home Screen**
- Search functionality for products and brands
- Promotional banners with special offers
- Trending products section
- Featured cards (Puppy Hour, Eco-friendly toys, etc.)
- Browse by pet types (Dog, Cat, Bird, Fish, Small Animal)
- Category filtering (All, Dog, Cat, Small Animal, Bird, Fish, Accessories)
- Product grid with detailed cards

### 2. **Product Detail Screen**
- High-quality product images
- Product information (name, description, price, weight)
- Star ratings and review counts
- Quantity selector with increment/decrement buttons
- Repeat order option
- Expandable sections for product details and composition
- Add to cart functionality
- Favorite/wishlist toggle

### 3. **Categories/Explore Screen**
- Search bar for product discovery
- Category tabs for different pet types
- Grid layout with category cards:
  - Dog Food
  - Dog Treats
  - Dog Treatment
  - Dog Grooming
  - Dog Toys
  - Dog Accessories
- Color-coded category cards with icons

### 4. **Services Screen**
- Service category grid with icons:
  - Grooming
  - Teeth Grooming
  - Flea Treatment
  - Paw Treatment
  - Medical Care
  - Spa Services
- Filter options (All, Grooming, Care, Health)
- Service cards with descriptions and pricing
- "Book Now" button for each service

### 5. **Cart/Favorites Screen**
- View all cart items
- Quantity management per item
- Remove items from cart
- Clear cart option
- Total price calculation
- Checkout functionality
- Empty cart state with call-to-action

## Technical Implementation 🛠️

### Architecture
- **MVC Pattern**: Models, Views (Screens), and Controllers (State Management)
- **Modular Design**: Reusable widgets and components
- **Material Design**: Following Flutter's Material Design guidelines

### Key Components

#### Models
- `Pet`: Pet entity with attributes
- `Product`: Product information model
- `Service`: Service offerings model
- `CartItem`: Shopping cart item model
- `SampleData`: Mock data for demonstration

#### Screens
- `HomeScreen`: Main shopping interface
- `ProductDetailScreen`: Detailed product view
- `CategoriesScreen`: Category exploration
- `ServicesScreen`: Pet services listing
- `CartScreen`: Shopping cart management

#### Widgets
- `ProductCard`: Reusable product display card
- `CategoryChip`: Category filter chips
- `ServiceCard`: Service display card
- `PromoBanner`: Promotional banner widget

### Flutter Concepts Used 📚

1. **StatefulWidget & StatelessWidget**: For managing component state
2. **ListView & GridView**: For scrollable lists and grids
3. **Navigation**: Screen transitions using Navigator
4. **Custom Widgets**: Reusable UI components
5. **Material Design**: AppBar, BottomNavigationBar, Cards, etc.
6. **Layouts**: Column, Row, Stack, Container
7. **Styling**: Theme customization and color schemes
8. **User Interaction**: Buttons, GestureDetector, InkWell
9. **Forms**: TextField for search functionality
10. **Dialogs & SnackBars**: User feedback mechanisms

## Color Scheme 🎨

- **Primary Orange**: `#FF8C42` - Call-to-action elements
- **Secondary Teal**: `#4ECDC4` - Accents and highlights
- **Purple**: `#6C5CE7` - Grooming services
- **Green**: `#00B894` - Care services
- **Red**: `#FF6B6B` - Health services

## Project Structure 📁

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── pet.dart             # Pet model
│   ├── product.dart         # Product model
│   ├── service.dart         # Service model
│   ├── cart_item.dart       # Cart item model
│   └── sample_data.dart     # Mock data
├── screens/
│   ├── home_screen.dart            # Home/Shop screen
│   ├── product_detail_screen.dart  # Product details
│   ├── categories_screen.dart      # Category explorer
│   ├── services_screen.dart        # Services listing
│   └── cart_screen.dart            # Shopping cart
└── widgets/
    ├── product_card.dart    # Product card widget
    ├── category_chip.dart   # Category filter chip
    ├── service_card.dart    # Service card widget
    └── promo_banner.dart    # Promotional banner
```

## How to Run 🚀

1. **Prerequisites**:
   - Flutter SDK installed
   - Android Studio or VS Code with Flutter extensions
   - Android Emulator or physical device

2. **Installation**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

## Design Principles Applied 🎯

- **User-Centered Design**: Intuitive navigation and clear visual hierarchy
- **Consistency**: Uniform styling and behavior across screens
- **Responsive Layout**: Adapts to different screen sizes
- **Visual Feedback**: Loading states, animations, and confirmations
- **Accessibility**: Clear labels and sufficient touch targets

## Future Enhancements 💡

- User authentication and profiles
- Real-time inventory management
- Payment gateway integration
- Order tracking system
- Push notifications for deals
- Pet adoption section
- Veterinary appointment booking
- User reviews and ratings
- Social sharing features
- Backend API integration

## Credits 👨‍💻

Developed as part of Mobile Application Development (MAD) practical coursework, implementing Flutter concepts from Practical-1 to Practical-6.

---

**Note**: This is a demonstration application. Images and some assets are represented with placeholder icons and colors for development purposes.
