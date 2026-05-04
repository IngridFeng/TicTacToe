//
//  GameViewModel.swift
//  TicTacToe
//
//  Created by Ingrid Feng on 5/3/26.
//

import SwiftUI

enum Player {
    case x, o

    var symbol: String {
        switch self {
        case .x: return "X"
        case .o: return "O"
        }
    }
}

@Observable
class GameViewModel {
    var board: [String] = Array(repeating: "", count: 9)
    var currentPlayer: Player = .x
    var winner: Player?
    var isDraw: Bool = false

    var isGameOver: Bool {
        winner != nil || isDraw
    }

    func tap(index: Int) {
        guard board[index].isEmpty, !isGameOver else { return }

        board[index] = currentPlayer.symbol

        if checkWinner() {
            winner = currentPlayer
        } else if board.allSatisfy({ !$0.isEmpty }) {
            isDraw = true
        } else {
            currentPlayer = currentPlayer == .x ? .o : .x
        }
    }

    func reset() {
        board = Array(repeating: "", count: 9)
        currentPlayer = .x
        winner = nil
        isDraw = false
    }

    private func checkWinner() -> Bool {
        let lines: [(Int, Int, Int)] = [
            (0, 1, 2), (3, 4, 5), (6, 7, 8),
            (0, 3, 6), (1, 4, 7), (2, 5, 8),
            (0, 4, 8), (2, 4, 6),
        ]
        // contains = any in kotlin, in = ->
        return lines.contains { a, b, c in
            let symbol = board[a]
            return !symbol.isEmpty && symbol == board[b] && symbol == board[c]
        }
    }
}
