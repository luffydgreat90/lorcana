//
//  ContentView.swift
//  Lorcana
//
//  Created by marlon von ansale on 18/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    struct Card: Identifiable {
        let id = UUID()
        let name: String
        let character: String
        let cost: Int
        let rarity: String
        let color: Color
        let imageName: String
        let flavorText: String
    }
    
    private let sampleCards: [Card] = [
        Card(
            name: "Enchanted Mickey",
            character: "Mickey Mouse",
            cost: 5,
            rarity: "Legendary",
            color: .red,
            imageName: "sparkles",
            flavorText: "A touch of magic turns any duel into a show."
        ),
        Card(
            name: "Ariel, Voice of the Sea",
            character: "Ariel",
            cost: 4,
            rarity: "Rare",
            color: .teal,
            imageName: "waveform",
            flavorText: "Her song carries across the waves and into the hearts of allies."
        ),
        Card(
            name: "Simba, Rising King",
            character: "Simba",
            cost: 6,
            rarity: "Epic",
            color: .orange,
            imageName: "crown",
            flavorText: "Every roar reminds the Pride Lands who truly leads."
        )
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.8)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Disney Lorcana")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                        
                        Text("Card Collection")
                            .font(.title3.weight(.medium))
                            .foregroundStyle(.white.opacity(0.85))
                    }
                    .padding(.horizontal)
                    .padding(.top)
                    
                    List {
                        ForEach(sampleCards) { card in
                            CardRow(card: card)
                                .listRowBackground(
                                    LinearGradient(
                                        colors: [
                                            card.color.opacity(0.45),
                                            Color.black.opacity(0.6)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                        }
                    }
                    .scrollContentBackground(.hidden)
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .padding([.horizontal, .bottom])
                }
            }
            .navigationTitle("")
            .navigationBarHidden(true)
        }
    }
}

private struct CardRow: View {
    let card: ContentView.Card
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [card.color.opacity(0.9), card.color.opacity(0.5)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 64, height: 96)
                    .shadow(color: .black.opacity(0.4), radius: 8, x: 0, y: 6)
                
                Image(systemName: card.imageName)
                    .font(.title)
                    .foregroundStyle(.white)
                    .shadow(radius: 4)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(card.name)
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                    Spacer()
                    
                    Text("\(card.cost)")
                        .font(.headline.bold())
                        .padding(6)
                        .background(.ultraThinMaterial, in: Circle())
                        .foregroundStyle(card.color)
                }
                
                Text(card.character)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.9))
                
                Text(card.flavorText)
                    .font(.footnote)
                    .foregroundStyle(.white.opacity(0.8))
                    .lineLimit(2)
                
                HStack {
                    Text(card.rarity.uppercased())
                        .font(.caption2.bold())
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.15))
                        )
                        .foregroundStyle(.yellow.opacity(0.9))
                    
                    Spacer()
                    
                    Image(systemName: "sparkles")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                }
                .padding(.top, 4)
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    ContentView()
}
