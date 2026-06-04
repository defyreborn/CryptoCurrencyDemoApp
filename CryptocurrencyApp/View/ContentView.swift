//
//  ContentView.swift
//  CryptocurrencyApp
//
//  Created by Mubashshir Shaikh on 04/06/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = CoinListViewModel()
    
    var body: some View {

        NavigationView {
            
            VStack(spacing: 12) {
                filterSection
                
                List {
                    ForEach(viewModel.coins) { coin in
                        
                        CoinRow(coin: coin)
                            .task {
                                await viewModel.fetchNextPageIfNeeded(
                                    currentCoin: coin
                                )
                            }
                        
                        if viewModel.isLoading {
                            
                            HStack {
                                Spacer()
                                
                                ProgressView()
                                
                                Spacer()
                            }
                            .listRowSeparator(.hidden)
                        }
                        
                        if !viewModel.hasMorePages {
                            HStack {
                                Spacer()
                                Text("End of results")
                                    .foregroundColor(.secondary)
                                Spacer()
                            }
                        }
                        
                    }
                    
                    
                }
                .listStyle(.plain)
            }
            .navigationTitle("Crypto Market")
            .task {
                await viewModel.loadInitial()
            }
        }
        
    }
    
    
    private var filterSection: some View {
        VStack(spacing: 8) {
            
//            TextField("Search by Name or Symbol")
        }
    }
}


//#Preview {
//    ContentView()
//}
