# Complete Backend Setup Guide

## Understanding the Architecture

```
┌─────────────────┐
│                 │
│   iOS App       │  Swift/SwiftUI
│  (SoleSociety)  │
│                 │
└────────┬────────┘
         │ HTTP/REST
         │ Requests
         ▼
┌─────────────────┐
│                 │
│  Node.js Server │  Express.js
│   (Backend)     │
│                 │
└────────┬────────┘
         │ Function
         │ Calls
         ▼
┌─────────────────┐
│                 │
│  sneaks-api     │  npm package
│   (npm)         │  (scrapes StockX, GOAT, etc.)
│                 │
└─────────────────┘
```

**Key Point:** The `sneaks-api` is a Node.js library, NOT a REST API. Your iOS app cannot use it directly. You need to create a Node.js backend that:
1. Uses the `sneaks-api` npm package
2. Exposes REST API endpoints
3. Your iOS app calls these endpoints

## Step-by-Step Setup

### Part 1: Set Up the Backend (5 minutes)

#### 1. Install Node.js
Download and install from: https://nodejs.org/
- Choose the LTS (Long Term Support) version
- Verify installation:
```bash
node --version
npm --version
```

#### 2. Set Up the Backend Project
```bash
# Navigate to the backend folder
cd backend

# Install dependencies
npm install
```

This will install:
- `express`: Web server framework
- `cors`: Allow iOS app to make requests
- `sneaks-api`: The sneaker data library

#### 3. Test the sneaks-api
```bash
npm test
```

You should see output like:
```
✅ Success! Found 3 popular sneakers
✅ Success! Found 3 sneakers
✅ Success! Name: adidas Yeezy Boost 350 V2 Cinder
```

#### 4. Start the Server
```bash
npm start
```

You should see:
```
🚀 SoleSociety API Server running on port 3000
📍 Base URL: http://localhost:3000
```

#### 5. Test the API Endpoints

Open a new terminal and test:

```bash
# Test health check
curl http://localhost:3000/

# Test popular sneakers
curl http://localhost:3000/api/popular?limit=3

# Test search
curl "http://localhost:3000/api/products?keyword=yeezy&limit=3"

# Test product details
curl http://localhost:3000/api/product/FY2903
```

Or open in your browser:
- http://localhost:3000/api/popular
- http://localhost:3000/api/products?keyword=jordan

### Part 2: Connect iOS App to Backend

#### Option A: Using iOS Simulator (Easiest)

The iOS Simulator can access `localhost` directly.

1. Make sure your backend is running (`npm start` in backend folder)

2. The iOS app is already configured for this:
```swift
// In Services/SneakAPIService.swift
private let baseURL = "http://localhost:3000/api"
```

3. Run your iOS app in the simulator
4. It should connect automatically!

#### Option B: Using Physical iPhone (Requires IP Address)

Physical devices can't access "localhost", so you need your computer's IP address.

**On Mac:**
1. System Preferences → Network
2. Look for "Status: Connected"
3. Note your IP address (e.g., 192.168.1.100)

**On Windows:**
1. Open Command Prompt
2. Type `ipconfig`
3. Look for "IPv4 Address" under your active connection

**Update the iOS app:**

In `Services/SneakAPIService.swift`, change:
```swift
private let baseURL = "http://192.168.1.100:3000/api"
// Replace with YOUR computer's IP address
```

**Important:** Your iPhone and computer must be on the same WiFi network!

### Part 3: Enable Real Data in iOS App

#### 1. Open SearchView.swift

Find `loadPopularSneakers()` method and:

**Comment out the mock data:**
```swift
// Using mock data for now
// DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
//     self.popularSneakers = self.apiService.getMockPopularSneakers()
//     self.isLoading = false
// }
```

**Uncomment the real API call:**
```swift
Task {
    do {
        let sneakers = try await apiService.getMostPopular(limit: 10)
        await MainActor.run {
            self.popularSneakers = sneakers
            self.isLoading = false
        }
    } catch {
        print("Error loading popular sneakers: \(error)")
        await MainActor.run {
            self.isLoading = false
        }
    }
}
```

Do the same for `searchSneakers()` method.

#### 2. Open LikedView.swift

In `loadLikedSneakers()`, uncomment the Task block and comment out mock data.

#### 3. Open SneakerDetailView.swift

In `loadSneaker()`, uncomment the Task block and comment out mock data.

#### 4. Rebuild and Run

Build and run your iOS app. It should now fetch real data from your backend!

## Testing the Complete Flow

1. **Start Backend:**
```bash
cd backend
npm start
```

2. **Run iOS App** in Xcode

3. **Test Features:**
   - Login with demo credentials
   - See real popular sneakers on Search tab
   - Search for "Jordan" or "Yeezy"
   - Tap a sneaker to see full details
   - Like a sneaker
   - Check Liked tab

## Troubleshooting

### Issue: "Failed to load sneakers"

**Check 1:** Is the backend running?
```bash
curl http://localhost:3000/
```
Should return: `{"message": "SoleSociety API Server", ...}`

**Check 2:** Is the URL correct in iOS app?
- Simulator: use `http://localhost:3000/api`
- Device: use `http://YOUR_IP:3000/api`

**Check 3:** Check Xcode console for error messages

### Issue: "Connection refused"

- Make sure backend is running
- Check firewall settings
- For device: ensure both are on same WiFi

### Issue: Images not loading

Images load from external URLs (StockX, GOAT). Check:
- Internet connection
- URLs are valid in the API response

### Issue: Slow responses

The sneaks-api scrapes websites in real-time, which can be slow. This is normal. Consider:
- Adding loading indicators (already implemented)
- Caching responses
- Using pagination

## Deployment (Optional)

### Deploy Backend to Heroku

1. Install Heroku CLI: https://devcenter.heroku.com/articles/heroku-cli

2. Create and deploy:
```bash
cd backend
heroku create your-app-name
git init
git add .
git commit -m "Initial commit"
git push heroku main
```

3. Update iOS app:
```swift
private let baseURL = "https://your-app-name.herokuapp.com/api"
```

### Deploy to Railway (Easier)

1. Go to https://railway.app
2. Sign up with GitHub
3. "New Project" → "Deploy from GitHub repo"
4. Select your backend folder
5. Railway will auto-detect Node.js and deploy
6. Copy the provided URL
7. Update iOS app with the URL

### Deploy to Render

1. Go to https://render.com
2. "New" → "Web Service"
3. Connect your GitHub repo
4. Select backend folder
5. Deploy
6. Use the provided URL in iOS app

## Production Checklist

- [ ] Backend deployed and accessible
- [ ] iOS app updated with production URL
- [ ] Error handling implemented
- [ ] Loading states working
- [ ] Test on physical device
- [ ] Add rate limiting to backend
- [ ] Add caching to reduce API calls
- [ ] Monitor backend logs

## Development Tips

### Keep Backend Running

Use `nodemon` for auto-restart during development:
```bash
npm install -g nodemon
nodemon backend/server.js
```

### View Backend Logs

The server logs all requests:
```
Fetching 10 most popular sneakers...
Successfully fetched 10 popular sneakers
Searching for "yeezy" (limit: 10)...
Found 8 sneakers matching "yeezy"
```

### Test Backend Without iOS App

Use tools like:
- Postman: https://www.postman.com
- Insomnia: https://insomnia.rest
- curl commands in terminal

## API Response Times

- `getMostPopular`: ~2-5 seconds
- `getProducts`: ~2-5 seconds  
- `getProductPrices`: ~5-10 seconds (scrapes multiple sites)

These are normal for the sneaks-api since it scrapes websites in real-time.

## Next Steps

1. ✅ Set up backend (you are here)
2. ✅ Test backend endpoints
3. ✅ Connect iOS app
4. ✅ Enable real data
5. 🚀 Test complete flow
6. 🚀 Deploy to production (optional)

## Support

If you encounter issues:
1. Check backend logs (terminal where server is running)
2. Check Xcode console for iOS errors
3. Test backend endpoints independently
4. Verify network connectivity

Good luck! 🚀👟

