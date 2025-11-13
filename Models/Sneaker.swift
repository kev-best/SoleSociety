//
//  Sneaker.swift
//  SoleSociety
//

import Foundation

struct Sneaker: Codable, Identifiable {
    var id: String { styleID }
    let styleID: String
    let shoeName: String
    let brand: String?
    let silhouette: String?
    let colorway: String?
    let retailPrice: Int?
    let releaseDate: String?
    let description: String?
    let imageLinks: [String]
    let thumbnail: String?
    let urlKey: String?
    
    // Resell links
    let resellLinks: ResellLinks?
    
    // Lowest resell price for each site
    let lowestResellPrice: LowestResellPrice?
    
    // Resell prices by size
    let resellPrices: ResellPrices?
    
    var mainImage: String {
        thumbnail ?? imageLinks.first ?? ""
    }
    
    var displayPrice: String {
        if let stockxPrice = lowestResellPrice?.stockX {
            return "$\(stockxPrice)"
        } else if let retailPrice = retailPrice {
            return "$\(retailPrice)"
        }
        return "N/A"
    }
}

struct ResellLinks: Codable {
    let stockX: String?
    let goat: String?
    let flightClub: String?
    let stadiumGoods: String?
}

struct LowestResellPrice: Codable {
    let stockX: Int?
    let goat: Int?
    let flightClub: Int?
    let stadiumGoods: Int?
}

struct ResellPrices: Codable {
    let stockX: [String: Int]?
    let goat: [String: Int]?
    let flightClub: [String: Int]?
    let stadiumGoods: [String: Int]?
}

// For API search results that don't have full details
struct SneakerSearchResult: Codable, Identifiable {
    var id: String { styleID }
    let styleID: String
    let shoeName: String
    let brand: String?
    let colorway: String?
    let retailPrice: Int?
    let thumbnail: String?
    let releaseDate: String?
    
    var displayPrice: String {
        if let retailPrice = retailPrice {
            return "$\(retailPrice)"
        }
        return "N/A"
    }
}

