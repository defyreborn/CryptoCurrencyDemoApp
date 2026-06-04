//
//  Coin.swift
//  CryptocurrencyApp
//
//  Created by Mubashshir Shaikh on 04/06/26.
//


struct Coin: Codable, Identifiable {
    let id : String
    let name : String
    let symbol: String
    let image: String
    let currentPrice : Double
    let marketCap : Double
    let priceChangePercentage24H : Double?
    
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case symbol
        case image
        case currentPrice = "current_price"
        case marketCap = "market_cap"
        case priceChangePercentage24H = "price_change_percentage_24h"
    }
}

//{
//        "id": "bitcoin",
//        "symbol": "btc",
//        "name": "Bitcoin",
//        "image": "https://coin-images.coingecko.com/coins/images/1/large/bitcoin.png?1696501400",
//        "current_price": 64033,
//        "market_cap": 1284731746977,
//        "market_cap_rank": 1,
//        "fully_diluted_valuation": 1284733349816,
//        "total_volume": 58272342759,
//        "high_24h": 67376,
//        "low_24h": 61557,
//        "price_change_24h": -3194.2897526266606,
//        "price_change_percentage_24h": -4.75147,
//        "market_cap_change_24h": -57465527065.09863,
//        "market_cap_change_percentage_24h": -4.28145,
//        "circulating_supply": 20038378.0,
//        "total_supply": 20038403.0,
//        "max_supply": 21000000.0,
//        "ath": 126080,
//        "ath_change_percentage": -49.21233,
//        "ath_date": "2025-10-06T18:57:42.558Z",
//        "atl": 67.81,
//        "atl_change_percentage": 94331.48099,
//        "atl_date": "2013-07-06T00:00:00.000Z",
//        "roi": null,
//        "last_updated": "2026-06-04T05:50:50.583Z"
//    }
