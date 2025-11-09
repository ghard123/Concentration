//
//  ContentView.swift
//  Concentration
//
//  Created by Greg on 22/10/2025.
//

import SwiftUI
import AVFAudio

struct ContentView: View {
    @State private var totalGuesses = 0
    @State private var gameMessage = "Game message"
    let tileBack = "⚪️"
    @State private var tiles = ["🚙", "🚀"]
    @State private var emojiShowing = Array(repeating: false, count: 4)
    @State private var guesses: [Int] = []
    @State private var disableButtons = false
    
    var body: some View {
        VStack {
            Text("Total guesses \(totalGuesses)")
                .font(.largeTitle)
                .fontWeight(.black)
            Spacer()
            HStack {
                Button(emojiShowing[0] == false ? tileBack : tiles[0]) {
                    buttonTapped(index: 0)
                }
                Button(emojiShowing[1] == false ? tileBack : tiles[1]) {
                    buttonTapped(index: 1)
                }
                Button(emojiShowing[2] == false ? tileBack : tiles[2]) {
                    buttonTapped(index: 2)
                }
                Button(emojiShowing[3] == false ? tileBack : tiles[3]) {
                    buttonTapped(index: 3)
                }
            }
            .disabled(disableButtons)
            .font(.largeTitle)
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .tint(.white)
            Text(gameMessage)
                .font(.title)
                .frame(height: 80)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
            Spacer()
            if guesses.count == 2 {
                Button("Another try?") {
                    
                }
                .buttonStyle(.glassProminent)
                .font(.largeTitle)
                .tint(tiles[guesses[0]] == tiles[guesses[1]] ? .mint : .pink)
            }
        }
        .onAppear {
            tiles = tiles + tiles
            tiles.shuffle()
            print(tiles)
        }
    }
    func buttonTapped(index: Int) {
        if emojiShowing[index] == false {
            emojiShowing[index] = true
            totalGuesses += 1
            guesses.append(index)
            print(guesses)
            print(emojiShowing)
            if guesses.count == 2 {
                checkForMatch()
                disableButtons = true
            }
        }
    }
    func checkForMatch() {
        if tiles[guesses[0]] == tiles[guesses[1]] {
            gameMessage = "✅"
        } else {
            gameMessage = "❌"
        }
    }
}

#Preview {
    ContentView()
}

