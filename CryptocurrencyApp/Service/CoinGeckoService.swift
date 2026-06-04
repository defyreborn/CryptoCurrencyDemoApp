//
//  CoinGeckoService.swift
//  CryptocurrencyApp
//
//  Created by Mubashshir Shaikh on 04/06/26.
//
import Foundation

final class CoinGeckoService {
    
    func fetchCoins(page: Int) async throws -> [Coin] {
        let urlString = "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=100&page=1&sparkline=false"
        
        let url = URL(string: urlString)!
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        return try JSONDecoder().decode([Coin].self, from: data)
    }
}
