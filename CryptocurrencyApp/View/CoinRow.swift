//
//  CoinRow.swift
//  CryptocurrencyApp
//
//  Created by Mubashshir Shaikh on 04/06/26.
//
import Foundation
import SwiftUI


struct CoinRow: View {
    
    let coin : Coin

    var body: some View {
        
        HStack {
            
            AsyncImage(
                url: URL(string: coin.image)
            ) { image in
                
                image
                    .resizable()
                    .scaledToFit()
                
            } placeholder: {
                 ProgressView()
            }
            .frame(width: 30, height: 30)
            
            
            
            VStack(alignment: .leading) {
                Text(coin.name)
                
                Text(coin.symbol.uppercased())
                    .font(.caption)
            }
            
            Spacer()
            
            VStack(alignment: .trailing) {
                Text ("$\(coin.currentPrice)")
                
                Text("\(coin.priceChangePercentage24H ?? 0)")
                    .foregroundColor(
                        (coin.priceChangePercentage24H ?? 0) >= 0
                        ? .green
                        : .red
                    )
            }
        }
    }
}
