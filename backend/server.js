// SoleSociety Backend Server
// This server uses the sneaks-api npm package and exposes REST endpoints
// for the iOS app to consume

const express = require('express');
const cors = require('cors');
const SneaksAPI = require('sneaks-api');

const app = express();
const sneaks = new SneaksAPI();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors()); // Allow requests from iOS app
app.use(express.json());

// Health check endpoint
app.get('/', (req, res) => {
    res.json({ 
        message: 'SoleSociety API Server',
        status: 'running',
        version: '1.0.0'
    });
});

// Get most popular sneakers
// GET /api/popular?limit=10
app.get('/api/popular', (req, res) => {
    const limit = parseInt(req.query.limit) || 10;
    
    console.log(`Fetching ${limit} most popular sneakers...`);
    
    sneaks.getMostPopular(limit, (err, products) => {
        if (err) {
            console.error('Error fetching popular sneakers:', err);
            return res.status(500).json({ 
                error: 'Failed to fetch popular sneakers',
                details: err.message 
            });
        }
        
        console.log(`Successfully fetched ${products.length} popular sneakers`);
        res.json(products);
    });
});

// Search for sneakers by keyword
// GET /api/products?keyword=yeezy&limit=10
app.get('/api/products', (req, res) => {
    const keyword = req.query.keyword;
    const limit = parseInt(req.query.limit) || 10;
    
    if (!keyword) {
        return res.status(400).json({ 
            error: 'Missing keyword parameter' 
        });
    }
    
    console.log(`Searching for "${keyword}" (limit: ${limit})...`);
    
    sneaks.getProducts(keyword, limit, (err, products) => {
        if (err) {
            console.error('Error searching sneakers:', err);
            return res.status(500).json({ 
                error: 'Failed to search sneakers',
                details: err.message 
            });
        }
        
        console.log(`Found ${products.length} sneakers matching "${keyword}"`);
        res.json(products);
    });
});

// Get detailed product information by style ID
// GET /api/product/:styleId
app.get('/api/product/:styleId', (req, res) => {
    const styleId = req.params.styleId;
    
    if (!styleId) {
        return res.status(400).json({ 
            error: 'Missing style ID parameter' 
        });
    }
    
    console.log(`Fetching details for style ID: ${styleId}...`);
    
    sneaks.getProductPrices(styleId, (err, product) => {
        if (err) {
            console.error('Error fetching product details:', err);
            return res.status(500).json({ 
                error: 'Failed to fetch product details',
                details: err.message 
            });
        }
        
        if (!product) {
            return res.status(404).json({ 
                error: 'Product not found' 
            });
        }
        
        console.log(`Successfully fetched details for: ${product.shoeName}`);
        res.json(product);
    });
});

// Error handling middleware
app.use((err, req, res, next) => {
    console.error('Unhandled error:', err);
    res.status(500).json({ 
        error: 'Internal server error',
        details: err.message 
    });
});

// Start server
app.listen(PORT, () => {
    console.log(`🚀 SoleSociety API Server running on port ${PORT}`);
    console.log(`📍 Base URL: http://localhost:${PORT}`);
    console.log(`\nAvailable endpoints:`);
    console.log(`  GET  /                          - Health check`);
    console.log(`  GET  /api/popular?limit=10      - Get most popular sneakers`);
    console.log(`  GET  /api/products?keyword=...  - Search sneakers`);
    console.log(`  GET  /api/product/:styleId      - Get product details`);
    console.log(`\nPress Ctrl+C to stop the server\n`);
});

// Graceful shutdown
process.on('SIGTERM', () => {
    console.log('SIGTERM signal received: closing HTTP server');
    server.close(() => {
        console.log('HTTP server closed');
    });
});

