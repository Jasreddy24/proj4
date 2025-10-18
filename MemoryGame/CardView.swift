//
//  CardView.swift
//  MemoryGameApp
//
//  Created by Jaswanth Reddy on 10/8/24.
//
import Foundation
import SwiftUI

struct CardView: View {
    
    let card : Card
    
    var body: some View{
        
        ZStack{
            if card.isMatched{
                Color.clear
            } else if card.isFlipped {
                
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white)
                    .shadow(radius: 5)
                Text(card.content)
                    .font(.largeTitle)
                
            }else {
                RoundedRectangle(cornerRadius: 10)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.black, Color.blue.opacity(0.5)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Text("🧠")
                    .font(.largeTitle)
            }
        }.rotation3DEffect(.degrees(card.isFlipped ? 180 : 0), axis: (x: 0.0, y: 1.0, z: 0.0))
        
            .opacity(card.isMatched ? 0 : 1)
            .animation(.easeInOut(duration: 0.5), value: card.isMatched)
        
    }
    }

