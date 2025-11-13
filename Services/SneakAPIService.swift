//
//  SneakAPIService.swift
//  SoleSociety
//

import Foundation

class SneakAPIService {
    static let shared = SneakAPIService()
    
    // Replace with your backend server URL (e.g., "http://localhost:3000/api" for local testing)
    // or "https://your-backend.herokuapp.com/api" for production
    private let baseURL = "http://localhost:3000/api"
    
    private init() {}
    
    // getProducts(keyword, limit) - Search for sneakers
    func getProducts(keyword: String, limit: Int = 10) async throws -> [SneakerSearchResult] {
        // TODO: Replace with actual API call
        // For now, returning mock data based on the console log structure
        
        let urlString = "\(baseURL)/products?keyword=\(keyword.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")&limit=\(limit)"
        
        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let products = try JSONDecoder().decode([SneakerSearchResult].self, from: data)
        return products
    }
    
    // getProductPrices(styleID) - Get detailed sneaker info with prices
    func getProductPrices(styleID: String) async throws -> Sneaker {
        // TODO: Replace with actual API call
        
        let urlString = "\(baseURL)/product/\(styleID)"
        
        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let product = try JSONDecoder().decode(Sneaker.self, from: data)
        return product
    }
    
    // getMostPopular(limit) - Get most popular sneakers
    func getMostPopular(limit: Int = 10) async throws -> [SneakerSearchResult] {
        // TODO: Replace with actual API call
        
        let urlString = "\(baseURL)/popular?limit=\(limit)"
        
        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let products = try JSONDecoder().decode([SneakerSearchResult].self, from: data)
        return products
    }
    
    // Mock data for development/testing
    func getMockPopularSneakers() -> [SneakerSearchResult] {
        return [
            SneakerSearchResult(
                styleID: "FY2903",
                shoeName: "adidas Yeezy Boost 350 V2 Cinder",
                brand: "adidas",
                colorway: "Cinder/Cinder/Cinder",
                retailPrice: 220,
                thumbnail: "https://stockx.imgix.net/adidas-Yeezy-Boost-350-v2-Cinder-Product.jpg",
                releaseDate: "2020-03-21"
            ),
            SneakerSearchResult(
                styleID: "FY4176",
                shoeName: "adidas Yeezy Boost 350 V2 Cinder Reflective",
                brand: "adidas",
                colorway: "Cinder/Cinder/Cinder",
                retailPrice: 220,
                thumbnail: "https://stockx.imgix.net/adidas-Yeezy-Boost-350-v2-Cinder-Reflective.png",
                releaseDate: "2020-04-04"
            ),
            SneakerSearchResult(
                styleID: "YE7MP7001212",
                shoeName: "Yeezy Desert Boot Season 7 Cinder",
                brand: "Yeezy",
                colorway: "Cinder",
                retailPrice: 280,
                thumbnail: "https://stockx.imgix.net/Yeezy-Desert-Boot-Season-7-Cinder.png",
                releaseDate: "2019-02-12"
            )
        ]
    }
    
    func getMockSneakerDetail(styleID: String) -> Sneaker {
        return Sneaker(
            styleID: styleID,
            shoeName: "adidas Yeezy Boost 350 V2 Cinder",
            brand: "adidas",
            silhouette: "adidas Yeezy Boost 350 V2",
            colorway: "Cinder/Cinder/Cinder",
            retailPrice: 220,
            releaseDate: "2020-03-21",
            description: "The Yeezy Boost 350 V2 'Cinder' features a neutral look on its signature construction. Built with Primeknit, the Cinder upper includes a tonal monofilament stripe on the lateral side. A heel pull-loop provides easy on and off, while a similar finish marks the cage around the Boost midsole. A gum rubber outsole provides traction.",
            imageLinks: [
                "https://stockx.imgix.net/adidas-Yeezy-Boost-350-v2-Cinder-Product.jpg",
                "https://image.goat.com/attachments/product_template/additional_pictures/images/033/925/077/medium/585885_01.jpg.jpeg"
            ],
            thumbnail: "https://stockx.imgix.net/adidas-Yeezy-Boost-350-v2-Cinder-Product.jpg",
            urlKey: "adidas-yeezy-boost-350-v2-cinder",
            resellLinks: ResellLinks(
                stockX: "https://stockx.com/adidas-yeezy-boost-350-v2-cinder",
                goat: "https://www.goat.com/sneakers/yeezy-boost-350-v2-cinder-fy2903",
                flightClub: "https://www.flightclub.com/yeezy-boost-350-v2-cinder-fy2903",
                stadiumGoods: "https://www.stadiumgoods.com/adidas-yeezy-boost-350-v2-cinder-fy2903"
            ),
            lowestResellPrice: LowestResellPrice(
                stockX: 320,
                goat: 340,
                flightClub: 399,
                stadiumGoods: 390
            ),
            resellPrices: ResellPrices(
                stockX: ["4": 340, "5": 610, "6": 529, "7": 435, "8": 395],
                goat: ["4": 340, "5": 610, "6": 529, "7": 423, "8": 390],
                flightClub: ["4": 423, "5": 529, "6": 529, "7": 499, "8": 450],
                stadiumGoods: ["4": 590, "5": 689, "6": 632, "7": 630, "8": 630]
            )
        )
    }
}

enum APIError: LocalizedError {
    case invalidURL
    case noData
    case decodingError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError:
            return "Failed to decode response"
        }
    }
}

