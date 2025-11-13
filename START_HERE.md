# 🚀 START HERE - SoleSociety Setup Guide

Welcome to **SoleSociety** - your complete sneaker tracking app!

## 📋 What You Have

A fully functional iOS app with:
- ✅ Login/Registration system
- ✅ Search page with popular sneakers
- ✅ Like/save sneakers functionality  
- ✅ Detailed sneaker views with prices from multiple sites
- ✅ User profile management
- ✅ Complete Node.js backend ready to use

## 🎯 Two-Minute Quick Start

### Step 1: Install Node.js (if you haven't)
Download from: https://nodejs.org/ (choose LTS version)

### Step 2: Start the Backend
```bash
cd backend
npm install
npm start
```

You should see: `🚀 SoleSociety API Server running on port 3000`

### Step 3: Test It Works
Open your browser: http://localhost:3000/api/popular

You should see JSON data with sneaker information!

### Step 4: Run the iOS App
1. Open Xcode
2. Create a new iOS App project (or use existing)
3. Add all the Swift files from this project
4. Select iOS Simulator
5. Press `Cmd + R`
6. Login with: `demo` / `password`

**That's it!** You should see real sneaker data! 🎉

## 📚 Important Documents

### For Getting Started
1. **[BACKEND_SETUP.md](BACKEND_SETUP.md)** ⭐ MOST IMPORTANT
   - Detailed backend setup
   - How to connect iOS app to backend
   - Troubleshooting guide

2. **[QUICK_START.md](QUICK_START.md)**
   - How to use the app
   - Testing features
   - Development tips

### For Understanding the Code
3. **[ARCHITECTURE.md](ARCHITECTURE.md)**
   - System architecture
   - Data flow diagrams
   - Component details

4. **[PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)**
   - File organization
   - Code structure
   - State management

5. **[README.md](README.md)**
   - Complete project documentation
   - API details
   - All features explained

## 🔍 Understanding the Architecture

```
┌─────────────────┐
│   iOS App       │ ← Your SwiftUI app
│  (Swift)        │
└────────┬────────┘
         │
         │ REST API
         │ (HTTP/JSON)
         │
┌────────▼────────┐
│  Node.js        │ ← Backend server (backend/server.js)
│  Backend        │   
└────────┬────────┘
         │
         │ npm package
         │
┌────────▼────────┐
│  sneaks-api     │ ← Scrapes StockX, GOAT, etc.
└─────────────────┘
```

**Key Point:** The `sneaks-api` is a Node.js library, NOT a direct API. That's why you need the backend server!

## ⚡ Important Files

### Backend Files (Node.js)
| File | Purpose |
|------|---------|
| `backend/server.js` | Main server code |
| `backend/package.json` | Dependencies |
| `backend/test-api.js` | Test the sneaks-api |

### iOS App Files (Swift)
| File | Purpose |
|------|---------|
| `SoleSocietyApp.swift` | App entry point |
| `Services/SneakAPIService.swift` | API calls to backend |
| `Services/DatabaseManager.swift` | Local data storage |
| `Services/AuthManager.swift` | User authentication |
| `Views/SearchView.swift` | Main search page |
| `Views/LikedView.swift` | Liked sneakers |

## 🎮 Testing the Complete Flow

### Test 1: Backend API (without iOS app)

```bash
# Start backend
cd backend
npm start

# In another terminal, test:
curl http://localhost:3000/api/popular
```

You should see JSON with sneaker data!

### Test 2: iOS App with Mock Data

The app works immediately with mock data (no backend needed):
1. Run the iOS app in Xcode
2. Login: `demo` / `password`
3. You'll see 3 sample Yeezy sneakers

### Test 3: iOS App with Real Data

1. Make sure backend is running (`npm start` in backend folder)
2. In `Services/SneakAPIService.swift`, it's already set to `http://localhost:3000/api`
3. In the ViewModels (SearchView.swift, LikedView.swift, SneakerDetailView.swift):
   - Comment out the mock data calls
   - Uncomment the real API Task blocks
4. Rebuild the iOS app
5. You should now see REAL sneaker data from StockX!

## 🐛 Common Issues

### Issue 1: "npm: command not found"
**Solution:** Install Node.js from https://nodejs.org/

### Issue 2: Backend won't start
**Solution:** 
```bash
cd backend
rm -rf node_modules
npm install
npm start
```

### Issue 3: iOS app shows "Failed to load"
**Solutions:**
- Make sure backend is running (`npm start`)
- Check the URL in `SneakAPIService.swift` is `http://localhost:3000/api`
- iOS Simulator can use `localhost`
- Physical iPhone needs your computer's IP address (see BACKEND_SETUP.md)

### Issue 4: Empty search results
**This is normal!** The sneaks-api scrapes real websites which can take 2-10 seconds. Be patient!

## 📱 Using on Physical iPhone

The iOS Simulator can use `localhost`, but a physical iPhone cannot.

**For physical device:**
1. Find your computer's IP (e.g., 192.168.1.100)
2. Update `SneakAPIService.swift`:
   ```swift
   private let baseURL = "http://192.168.1.100:3000/api"
   ```
3. Ensure iPhone and computer are on same WiFi

See **[BACKEND_SETUP.md](BACKEND_SETUP.md)** for detailed instructions.

## 🚀 Deploying to Production

### Deploy Backend

**Option 1: Heroku**
```bash
cd backend
heroku create your-app-name
git push heroku main
```

**Option 2: Railway** (Easiest)
1. Go to https://railway.app
2. Sign in with GitHub
3. Deploy from GitHub repo
4. Copy the URL

**Then update iOS app:**
```swift
private let baseURL = "https://your-app.herokuapp.com/api"
```

See **[BACKEND_SETUP.md](BACKEND_SETUP.md)** for more deployment options.

## ✅ Checklist

### Backend Setup
- [ ] Node.js installed
- [ ] Backend dependencies installed (`npm install`)
- [ ] Backend running (`npm start`)
- [ ] Backend responds to curl test
- [ ] Can see JSON data in browser

### iOS App Setup
- [ ] All Swift files added to Xcode project
- [ ] App builds without errors
- [ ] Can login with demo/password
- [ ] See sneakers (mock data works)
- [ ] Connected to backend (optional)
- [ ] Real data loading (optional)

### Optional (Production)
- [ ] Backend deployed to hosting service
- [ ] iOS app updated with production URL
- [ ] Tested on physical device
- [ ] Ready for App Store

## 🎓 Learning Path

### Day 1: Get it Running
1. Read this file (START_HERE.md) ✓
2. Set up backend (15 minutes)
3. Run iOS app with mock data (15 minutes)
4. Explore the app features

### Day 2: Connect Real Data
1. Read BACKEND_SETUP.md
2. Enable real API calls in iOS app
3. Test with real sneaker data
4. Understand the data flow

### Day 3: Understand the Code
1. Read ARCHITECTURE.md
2. Read PROJECT_STRUCTURE.md
3. Explore the Swift files
4. Modify and experiment

### Day 4+: Deploy & Customize
1. Deploy backend to cloud
2. Test on physical device
3. Add your own features
4. Customize the UI

## 💡 Next Steps

Choose your path:

**Just want to see it work?**
→ Follow "Two-Minute Quick Start" above

**Want to understand everything?**
→ Read BACKEND_SETUP.md and ARCHITECTURE.md

**Ready to customize?**
→ Read PROJECT_STRUCTURE.md and start coding

**Want to deploy?**
→ Read the deployment section in BACKEND_SETUP.md

## 🆘 Getting Help

If stuck:
1. Check BACKEND_SETUP.md troubleshooting section
2. Check backend terminal for error messages
3. Check Xcode console for iOS errors
4. Verify backend is running (curl test)
5. Ensure using correct URL in iOS app

## 🎉 You're Ready!

You have everything you need:
- Complete iOS app (SwiftUI)
- Working backend (Node.js)
- Full documentation
- Mock data for testing
- Real API integration ready

**Start with the Two-Minute Quick Start above and you'll be tracking sneakers in no time!** 👟

Good luck! 🚀

