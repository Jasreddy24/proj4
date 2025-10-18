//
//  ContentView.swift
//  Flashcard
//
//  Created by Jaswanth Reddy on 10/8/24.
//

import SwiftUI


struct ContentView: View {
    
    @State private var showSizeOptions = false
    @State private var selectedSize = 3
    @State private var cards: [Card] = []
    @State private var flippedCards: [UUID] = []
    @State private var isGameComplete = false
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        return ZStack {
            LinearGradient(gradient: Gradient(colors: [.black, .orange]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 10) {
                HStack {
                    Button("Choose Size") {
                        showSizeOptions.toggle()
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.blue)
                    .foregroundStyle(Color.white)
                    .cornerRadius(15)
                    
                    Spacer()
                    
                    Text("Memory Game")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button("Reset game..") {
                        resetGame()
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.blue)
                    .foregroundStyle(Color.white)
                    .cornerRadius(15)
                }
                .padding(.horizontal)
                
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach(cards) { card in
                            CardView(card: card)
                                .aspectRatio(2/3, contentMode: .fit)
                                .onTapGesture {
                                    withAnimation {
                                        flipCard(card)
                                    }
                                }
                        }
                    }
                    .padding(.horizontal, 10)
                }
            }
            .padding(.top)
        }
        .sheet(isPresented: $showSizeOptions) {
            VStack(spacing: 20) {
                Text ("Choose Size")
                    .font (.headline)
                
                Button ("3 Pairs") { updateGameSize(3) }
                Button ("6 Pairs") { updateGameSize(6) }
                Button ("9 Pairs") { updateGameSize(9) }
            }
            .presentationDetents ([.height (200) ])
        }
        .alert("Awesome!", isPresented: $isGameComplete) {
            Button ("Play Again Now...", action: resetGame)
        } message: {
            Text ("Game Completed!")
        }
        .onAppear {
            resetGame()
        }
        
        func updateGameSize(_ size: Int) {
            
            selectedSize = size
            resetGame()
            showSizeOptions = false
        }
        
        func resetGame() {
            
            let emojis = ["🍇", "🍈", "🍉", "🍊", "🍋", "🍋‍🟩", "🍌", "🍍", "🥭", "🍎", "🍏"]
            cards = (0..<selectedSize).flatMap { i in
                [Card(content: emojis[i]), Card(content: emojis[i])]}
            .shuffled()
            flippedCards = []
        }
        
        func flipCard(_ card: Card) {
            guard let index = cards.firstIndex(where: { $0.id == card.id }) else { return }
            guard !cards[index].isMatched else { return }
            guard flippedCards.count < 2 else { return }
            
            cards[index].isFlipped.toggle()
            
            if cards[index].isFlipped {
                flippedCards.append(card.id)
                
                if flippedCards.count == 2 {
                    checkForMatch()
                }
            } else {
                flippedCards.removeAll { $0 == card.id }
            }
        }
        
        func checkForMatch() {
            guard flippedCards.count == 2 else { return }
            
            let flippedCardIndices = cards.indices.filter { flippedCards.contains(cards[$0].id) }
            if cards[flippedCardIndices[0]].content == cards[flippedCardIndices[1]].content {
                withAnimation(.easeInOut(duration: 0.5)) {
                    cards[flippedCardIndices[0]].isMatched = true
                    cards[flippedCardIndices[1]].isMatched = true
                }
                
                // Check if all cards are matched
                if cards.allSatisfy({ $0.isMatched }) {
                    isGameComplete = true
                }
            } else {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    withAnimation {
                        cards[flippedCardIndices[0]].isFlipped = false
                        cards[flippedCardIndices[1]].isFlipped = false
                    }
                }
            }
            flippedCards = []
        }
    }
}
