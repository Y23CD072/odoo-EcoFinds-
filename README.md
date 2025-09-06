# Eco Marketplace Android App

A comprehensive Android marketplace application built with Kotlin and following Material Design principles. This app allows users to buy and sell products in an eco-friendly marketplace.

## Features

### Authentication
- User registration and login
- Secure password handling
- User profile management

### Product Management
- Browse products with search and filtering
- Add new products with detailed information
- Product categories and sorting
- Image support for products

### Shopping Cart
- Add products to cart
- Real-time cart counter updates
- Remove items from cart
- Checkout functionality

### User Dashboard
- View personal listings
- Track purchase history
- Edit user profile
- Manage product listings

### Product Details
- Comprehensive product information
- Multiple product images support
- Detailed specifications
- Add to cart functionality

## Technical Stack

- **Language**: Kotlin
- **UI Framework**: Android Views with Material Design
- **Database**: Room (SQLite)
- **Architecture**: MVVM with Repository pattern
- **Dependency Injection**: Manual dependency injection
- **Image Loading**: Glide
- **Navigation**: Activity-based navigation

## Project Structure

```
app/
├── src/main/java/com/eco/marketplace/
│   ├── data/                    # Data models and database
│   │   ├── dao/                 # Data Access Objects
│   │   ├── User.kt
│   │   ├── Product.kt
│   │   ├── CartItem.kt
│   │   ├── Purchase.kt
│   │   └── AppDatabase.kt
│   ├── repository/              # Repository layer
│   │   └── MarketplaceRepository.kt
│   ├── ui/                      # UI components
│   │   ├── auth/                # Authentication screens
│   │   ├── home/                # Home/Landing screen
│   │   ├── product/             # Product-related screens
│   │   ├── cart/                # Shopping cart
│   │   ├── profile/             # User profile
│   │   ├── listing/             # My listings
│   │   └── purchase/            # Purchase history
│   └── MainActivity.kt
└── src/main/res/                # Resources
    ├── layout/                  # XML layouts
    ├── drawable/                # Icons and images
    ├── values/                  # Strings, colors, themes
    └── xml/                     # Configuration files
```

## Getting Started

### Prerequisites
- Android Studio Arctic Fox or later
- Android SDK 24 or higher
- Java 8 or higher

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd Eco
```

2. Open the project in Android Studio

3. Sync the project with Gradle files

4. Build and run the app on an emulator or physical device

### Building APK

To build a release APK:

1. Open terminal in project root
2. Run the following command:
```bash
./gradlew assembleRelease
```

The APK will be generated in `app/build/outputs/apk/release/`

For Windows:
```cmd
gradlew.bat assembleRelease
```

## App Flow

1. **Launch**: App checks if user is logged in
2. **Authentication**: New users can sign up, existing users can log in
3. **Home**: Browse products, search, and filter
4. **Product Details**: View detailed product information and add to cart
5. **Cart**: Review items and proceed to checkout
6. **Profile**: Manage user information and view listings/purchases
7. **Add Product**: Sellers can add new products to the marketplace

## Key Features Implementation

### Real-time Cart Counter
- Cart counter updates automatically when items are added/removed
- Counter appears in toolbar across all relevant screens

### Search Functionality
- Search products by title or description
- Real-time search results
- "No results found" handling

### Product Management
- Comprehensive product form with all required fields
- Image upload support (placeholder implementation)
- Product status tracking (Available, Sold, Pending)

### User Experience
- Material Design components
- Responsive layouts
- Intuitive navigation
- Error handling and user feedback

## Database Schema

### Users Table
- id (Primary Key)
- username
- email
- password
- profilePicture
- otherInfo
- createdAt

### Products Table
- id (Primary Key)
- title, category, description
- price, quantity, condition
- yearOfManufacture, brand, model
- dimensions, weight, material, color
- originalPackaging, manualIncluded
- workingConditionDescription
- images (JSON array)
- sellerId, status, createdAt

### Cart Items Table
- id (Primary Key)
- productId, userId
- quantity, addedAt

### Purchases Table
- id (Primary Key)
- productId, buyerId, sellerId
- quantity, totalPrice
- purchaseDate, status

## Future Enhancements

- Push notifications
- Payment integration
- Image upload functionality
- Advanced filtering and sorting
- Product reviews and ratings
- Chat functionality between buyers and sellers
- Offline support
- Dark theme support

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contributing

1. Fork the project
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## Support

For support, email support@ecomarketplace.com or create an issue in the repository.
