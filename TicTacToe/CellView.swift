//
//  CellView.swift
//  TicTacToe
//
//  Created by Ingrid Feng on 5/3/26.
//

import SwiftUI

struct CellView: View {
    let symbol: String
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
                .aspectRatio(1, contentMode: .fit)
            
            Text(symbol)
                .font(.system(size: 48, weight: .bold))
                .foregroundStyle(symbol == "X" ? .blue : .red)
        }
    }
}
