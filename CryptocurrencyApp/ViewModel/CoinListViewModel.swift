//
//  CoinListViewModel.swift
//  CryptocurrencyApp
//
//  Created by Mubashshir Shaikh on 04/06/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class CoinListViewModel: ObservableObject {
    
    @Published var coins : [Coin] = []
    @Published var filteredCoins : [Coin] = []
    
    @Published var searchText = ""
    
    @Published var isLoading = false
    @Published var hasMorePages = true
    
    private let service = CoinGeckoService()
    
    private var currentPage = 1
    
    
    func loadInitial() async {
        currentPage = 1
        coins.removeAll()
        
        hasMorePages = true

        await fetchPage()
    }
    
    func fetchNextPageIfNeeded(currentCoin: Coin) async {
        guard let last = filteredCoins.last else { return }
        
        guard last.id == currentCoin.id else { return }
        
        guard !isLoading else { return }
        
        guard hasMorePages else { return }
        
        currentPage += 1
    }
    
    
    private func fetchPage() async {
        
        isLoading = true
        
        do {
            
            let newCoins = try await service.fetchCoins(page: currentPage)
            
            if newCoins.isEmpty {
                hasMorePages = false
            }
            
            coins.append(contentsOf: newCoins)
            
        } catch {
            print(error)
        }
        
        isLoading = false
    }
}
