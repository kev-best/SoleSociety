# SoleSociety - Sneaker Tracking App

A SwiftUI iOS application for tracking and discovering sneakers using the SneakAPI.

## Features

### 🔐 Authentication
- User registration and login
- Secure user management with unique user IDs
- Demo credentials: `username: demo` | `password: password`

### 🔍 Search & Discovery
- Browse most popular sneakers curated by StockX
- Search for sneakers by keyword
- View detailed sneaker information including:
  - Multiple product images
  - Brand and colorway details
  - Retail and resell prices from multiple platforms (StockX, GOAT, Flight Club, Stadium Goods)
  - Release dates and style IDs
  - Product descriptions

### ❤️ Liked Sneakers
- Like/unlike sneakers to save them to your profile
- View all your liked sneakers in one place
- Persistent storage linked to your user ID

### 👤 User Profile
- View your profile information
- See statistics (number of liked sneakers)
- Logout functionality

## Project Structure

```
SoleSociety/
├── SoleSocietyApp.swift          # Main app entry point
├── ContentView.swift             # Root view with auth routing
├── Models/
│   ├── Sneaker.swift            # Sneaker data models
│   └── User.swift               # User data model
├── Services/
│   ├── SneakAPIService.swift    # API service layer
│   ├── DatabaseManager.swift     # Local data persistence
│   └── AuthManager.swift         # Authentication management
└── Views/
    ├── LoginView.swift          # Login/Registration page
    ├── MainTabView.swift        # Main tab navigation
    ├── SearchView.swift         # Search & popular sneakers
    ├── LikedView.swift          # Liked sneakers display
    ├── SneakerDetailView.swift  # Detailed sneaker view
    ├── ProfileView.swift        # User profile
    └── Components/
        └── SneakerCardView.swift # Reusable sneaker card

## API Integration

The app uses a **Node.js backend** that integrates with the `sneaks-api` npm package.

### Architecture
```
iOS App → Node.js Backend → sneaks-api → Web Scraping (StockX, GOAT, etc.)
```

### Backend Endpoints

The backend provides three REST API endpoints:

#### 1. GET /api/products?keyword=...&limit=10
Search for sneakers by keyword and return a list of products.

#### 2. GET /api/product/:styleId
Get detailed information about a specific sneaker including:
- Complete image gallery
- Price maps for all sizes across multiple resell platforms
- Detailed product information

#### 3. GET /api/popular?limit=10
Get the most popular sneakers currently trending on StockX.

### Setting Up the Backend

See **[BACKEND_SETUP.md](BACKEND_SETUP.md)** for complete setup instructions.

Quick start:
```bash
cd backend
npm install
npm start
```

The backend will run on `http://localhost:3000`

## Data Models

### Sneaker
- `styleID`: Unique identifier for the sneaker
- `shoeName`: Full name of the sneaker
- `brand`: Manufacturer (e.g., adidas, Nike)
- `colorway`: Color description
- `retailPrice`: Original retail price
- `releaseDate`: Official release date
- `imageLinks`: Array of product images
- `resellLinks`: Links to resell platforms
- `lowestResellPrice`: Lowest prices from each platform
- `resellPrices`: Size-to-price mappings

### User
- `id`: Unique user identifier (UUID)
- `username`: User's username
- `password`: User's password (should be hashed in production)
- `likedSneakerStyleIDs`: Array of liked sneaker style IDs

## Database Structure

The app uses UserDefaults for prototype data storage with the following structure:

### Users Table
| Field | Type | Description |
|-------|------|-------------|
| id | String (UUID) | Unique user identifier |
| username | String | User's username |
| password | String | User's password |
| likedSneakerStyleIDs | [String] | Array of liked sneaker style IDs |

### Relationships
- User ID ↔ Style IDs (One-to-Many)

## Setup Instructions

### Prerequisites
- Xcode 14.0 or later
- iOS 16.0 or later
- Swift 5.7 or later

### Installation

#### Part 1: Backend Setup

1. Install Node.js from https://nodejs.org/

2. Set up the backend:
```bash
cd backend
npm install
npm start
```

3. Verify it's working:
```bash
curl http://localhost:3000/api/popular
```

#### Part 2: iOS App Setup

1. Open the project in Xcode:
   - File → New → Project → iOS App
   - Use the Swift files provided

2. The app is pre-configured for local development:
   - Uses `http://localhost:3000/api` by default
   - Works with iOS Simulator

3. Build and run:
   - Select iOS Simulator
   - Press `Cmd + R` to build and run
   - Login with demo/password

For detailed instructions, see **[BACKEND_SETUP.md](BACKEND_SETUP.md)**

### API Configuration

To integrate with your actual SneakAPI backend:

1. Update the `baseURL` in `SneakAPIService.swift`
2. Uncomment the actual API call implementations
3. Comment out or remove the mock data implementations
4. Ensure your API responses match the expected model structures

## Mock Data

The app includes mock data for development and testing:
- Demo user account (username: `demo`, password: `password`)
- Sample sneaker data including Yeezy models
- Mock popular sneakers list

## TODO for Production

- [ ] Replace UserDefaults with a proper database (CoreData, Realm, or Backend API)
- [ ] Implement password hashing for security
- [ ] Add error handling and retry logic for API calls
- [ ] Implement caching for improved performance
- [ ] Add loading states and pull-to-refresh
- [ ] Implement image caching
- [ ] Add unit tests and UI tests
- [ ] Implement deep linking for sneaker sharing
- [ ] Add size selection for price tracking
- [ ] Implement push notifications for price drops

## Architecture

The app follows the MVVM (Model-View-ViewModel) architecture:
- **Models**: Data structures (Sneaker, User)
- **Views**: SwiftUI views
- **ViewModels**: Business logic and state management (SearchViewModel, LikedViewModel, etc.)
- **Services**: API and data management (SneakAPIService, DatabaseManager, AuthManager)

## Dependencies

This project uses native SwiftUI and Foundation frameworks with no external dependencies.

## License

This project is for educational purposes.

