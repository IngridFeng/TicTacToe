//
//  ContentView.swift
//  TicTacToe
//
//  Created by Ingrid Feng on 5/3/26.
//

import SwiftUI

struct ContentView: View {
    @State private var gameViewModel = GameViewModel()
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Tic Tac Toe").font(.largeTitle).bold()
            
            statusText
            
            board
            
            Button {
                gameViewModel.reset()
            } label: {
                Label("Reset", systemImage: "arrow.counterclockwise")
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(.secondary.opacity(0.5))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding()
    }
    
    // MARK: - Subviews
    var statusText: some View {
        Group {
            if let winner = gameViewModel.winner {
                Text("\(winner.symbol) wins! 🎉")
            } else if gameViewModel.isDraw {
                Text("It's a draw!")
            } else {
                Text("\(gameViewModel.currentPlayer.symbol)'s turn")
            }
        }.font(.title2)
    }
    
    var board: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 8) {
            ForEach(0..<9, id: \.self) { index in
                CellView(symbol: gameViewModel.board[index])
                    .onTapGesture {
                        gameViewModel.tap(index: index)
                    }
            }
            
        }        .padding()

    }
}

#Preview {
    ContentView()
}
