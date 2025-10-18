//
//  Card.swift
//  MemoryGameApp
//
//  Created by Jaswanth Reddy on 10/25/24.
//

import Foundation

struct Card: Identifiable {
    let id = UUID()
    let content: String
    var isFlipped = false
    var isMatched = false
}
