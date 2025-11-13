# SoleSociety Architecture Documentation

## System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         iOS App Layer                         │
│                      (Swift/SwiftUI)                          │
│                                                               │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │  LoginView   │  │  SearchView  │  │  LikedView   │      │
│  │              │  │              │  │              │      │
│  │  - Username  │  │  - Popular   │  │  - Liked     │      │
│  │  - Password  │  │  - Search    │  │    Sneakers  │      │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘      │
│         │                  │                  │              │
│         ▼                  ▼                  ▼              │
│  ┌─────────────────────────────────────────────────┐        │
│  │            AuthManager (State)                  │        │
│  │  - isLoggedIn: Bool                             │        │
│  │  - currentUser: User?                           │        │
│  └─────────────────┬───────────────────────────────┘        │
│                    │                                         │
│  ┌─────────────────┴───────────────────────────────┐        │
│  │         DatabaseManager (Local Storage)         │        │
│  │  - Users (UserDefaults)                         │        │
│  │  - Liked Sneakers (UserDefaults)                │        │
│  └─────────────────────────────────────────────────┘        │
│                                                               │
│  ┌─────────────────────────────────────────────────┐        │
│  │         SneakAPIService (Network Layer)         │        │
│  │  - getProducts()                                │        │
│  │  - getProductPrices()                           │        │
│  │  - getMostPopular()                             │        │
│  └────────────────────┬────────────────────────────┘        │
└───────────────────────┼─────────────────────────────────────┘
                        │
                        │ HTTP/REST
                        │ (JSON)
                        │
┌───────────────────────┼─────────────────────────────────────┐
│                       ▼                                       │
│                  Backend Server                               │
│                 (Node.js/Express)                             │
│                                                               │
│  ┌─────────────────────────────────────────────────┐        │
│  │              API Endpoints                      │        │
│  │                                                 │        │
│  │  GET  /api/popular?limit=10                    │        │
│  │  GET  /api/products?keyword=...&limit=10       │        │
│  │  GET  /api/product/:styleId                    │        │
│  └────────────────────┬────────────────────────────┘        │
│                       │                                       │
│                       ▼                                       │
│  ┌─────────────────────────────────────────────────┐        │
│  │            sneaks-api (npm package)             │        │
│  │                                                 │        │
│  │  - getMostPopular(limit, callback)             │        │
│  │  - getProducts(keyword, limit, callback)       │        │
│  │  - getProductPrices(styleID, callback)         │        │
│  └────────────────────┬────────────────────────────┘        │
└───────────────────────┼─────────────────────────────────────┘
                        │
                        │ Web Scraping
                        │
┌───────────────────────┼─────────────────────────────────────┐
│                       ▼                                       │
│                External Data Sources                          │
│                                                               │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐       │
│  │ StockX  │  │  GOAT   │  │ Flight  │  │ Stadium │       │
│  │         │  │         │  │  Club   │  │  Goods  │       │
│  └─────────┘  └─────────┘  └─────────┘  └─────────┘       │
└─────────────────────────────────────────────────────────────┘
```

## Component Details

### 1. iOS App Layer

#### Views (UI)
- **LoginView**: Authentication interface
- **SearchView**: Browse and search sneakers
- **LikedView**: Display saved sneakers
- **SneakerDetailView**: Detailed sneaker information
- **ProfileView**: User profile and settings

#### State Management
- **AuthManager**: Manages authentication state
  - Observable object shared across app
  - Persists login state
  - Provides current user info

#### Data Layer
- **DatabaseManager**: Local data persistence
  - Uses UserDefaults for prototype
  - Manages users and relationships
  - Handles liked sneakers per user

- **SneakAPIService**: Network communication
  - Async/await Swift pattern
  - JSON encoding/decoding
  - Error handling

### 2. Backend Server Layer

#### Express Server
- **Routes**: REST API endpoints
- **Middleware**: CORS, JSON parsing, error handling
- **Controllers**: Business logic for each endpoint

#### API Integration
- **sneaks-api**: Node.js library that scrapes:
  - StockX for primary data
  - GOAT, Flight Club, Stadium Goods for prices

### 3. Data Sources

External websites scraped by sneaks-api:
- **StockX**: Primary source, popular sneakers
- **GOAT**: Additional prices and images
- **Flight Club**: Resell prices
- **Stadium Goods**: Resell prices

## Data Flow Examples

### Example 1: User Searches for Sneakers

```
1. User types "Yeezy" in SearchView
   ↓
2. SearchViewModel.searchSneakers("Yeezy")
   ↓
3. SneakAPIService.getProducts("Yeezy", 10)
   ↓
4. HTTP GET http://localhost:3000/api/products?keyword=Yeezy&limit=10
   ↓
5. Backend: sneaks.getProducts("Yeezy", 10, callback)
   ↓
6. sneaks-api scrapes StockX for results
   ↓
7. Backend sends JSON response
   ↓
8. iOS app decodes to [SneakerSearchResult]
   ↓
9. SearchView displays results in grid
```

### Example 2: User Likes a Sneaker

```
1. User taps heart button in SneakerDetailView
   ↓
2. SneakerDetailViewModel.toggleLike(userId)
   ↓
3. DatabaseManager.toggleLike(styleID, userId)
   ↓
4. UserDefaults: Update user.likedSneakerStyleIDs array
   ↓
5. AuthManager.refreshCurrentUser()
   ↓
6. LikedView automatically updates (SwiftUI)
```

### Example 3: User Views Sneaker Details

```
1. User taps sneaker card with styleID "FY2903"
   ↓
2. Navigate to SneakerDetailView(styleID: "FY2903")
   ↓
3. SneakerDetailViewModel.loadSneaker()
   ↓
4. SneakAPIService.getProductPrices("FY2903")
   ↓
5. HTTP GET http://localhost:3000/api/product/FY2903
   ↓
6. Backend: sneaks.getProductPrices("FY2903", callback)
   ↓
7. sneaks-api scrapes:
   - StockX for main data
   - GOAT for prices
   - Flight Club for prices
   - Stadium Goods for prices
   ↓
8. Backend aggregates and sends JSON
   ↓
9. iOS app decodes to Sneaker object
   ↓
10. SneakerDetailView displays all information
```

## Technology Stack

### iOS App
- **Language**: Swift 5.7+
- **UI Framework**: SwiftUI
- **State Management**: Combine (@Published, ObservableObject)
- **Networking**: URLSession with async/await
- **Storage**: UserDefaults (prototype)
- **Min iOS**: 16.0

### Backend
- **Runtime**: Node.js 14+
- **Framework**: Express.js 4.x
- **API Library**: sneaks-api 1.0.11
- **Middleware**: cors, express.json

### Data Format
- **Protocol**: HTTP/REST
- **Format**: JSON
- **Encoding**: UTF-8

## Security Considerations

### Current (Prototype)
- ⚠️ Passwords stored in plain text
- ⚠️ Local storage only (UserDefaults)
- ⚠️ No API authentication
- ⚠️ HTTP allowed (not just HTTPS)

### Production Recommendations
- ✅ Hash passwords (bcrypt)
- ✅ Use proper database (CoreData, Firebase, or REST API)
- ✅ Implement JWT authentication
- ✅ HTTPS only
- ✅ Rate limiting on backend
- ✅ Input validation
- ✅ Secure API keys

## Scalability Considerations

### Current Limitations
- UserDefaults has size limits
- No pagination
- No caching
- Sequential API calls
- Real-time scraping (slow)

### Production Improvements
- Database with indexes
- Implement pagination
- Cache API responses (Redis)
- Batch API calls
- Background job for data collection
- CDN for images

## Error Handling

### iOS App
- Network errors: Show error message
- Decoding errors: Log and use fallback
- Empty results: Show empty state
- Loading states: Show spinner

### Backend
- API errors: Return appropriate HTTP status
- Scraping failures: Return error JSON
- Missing parameters: 400 Bad Request
- Not found: 404 Not Found
- Server errors: 500 Internal Server Error

## Performance Metrics

### Expected Response Times
- Login: Instant (local)
- Get Popular: 2-5 seconds
- Search: 2-5 seconds
- Product Details: 5-10 seconds
- Like/Unlike: Instant (local)

### Optimization Opportunities
1. Cache popular sneakers (refresh every hour)
2. Cache product details (refresh daily)
3. Preload images
4. Implement pagination
5. Background sync for liked sneakers

## Future Enhancements

### Phase 1 (Current)
- ✅ Basic authentication
- ✅ Search and browse
- ✅ Like sneakers
- ✅ View details

### Phase 2 (Recommended)
- [ ] Price alerts
- [ ] Size selection
- [ ] Share sneakers
- [ ] User collections
- [ ] Comments/reviews

### Phase 3 (Advanced)
- [ ] Social features
- [ ] Price history charts
- [ ] Push notifications
- [ ] Wishlist
- [ ] Compare sneakers
- [ ] AR try-on

## Development Workflow

```
1. Make changes to iOS app
   ↓
2. Test with mock data first
   ↓
3. Start backend server
   ↓
4. Test with real API
   ↓
5. Fix any issues
   ↓
6. Deploy backend
   ↓
7. Update iOS app with production URL
   ↓
8. Submit to App Store
```

## Testing Strategy

### iOS App
- Unit tests for ViewModels
- UI tests for critical flows
- Manual testing on device

### Backend
- Endpoint tests (curl/Postman)
- Load testing
- Error handling tests

### Integration
- End-to-end flow tests
- Network failure scenarios
- Data consistency checks

