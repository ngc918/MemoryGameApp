import SwiftUI

// A single card in the game
struct Card: Identifiable {
    let id: Int               // unique id for each card
    let content: String       // emoji shown on the front
    var isFaceUp = false      // is the card currently face-up?
    var isMatched = false     // has the card been matched already?
}

struct ContentView: View {

    // All possible emojis we can use
    let allEmojis = [
        "🍎","🍌","🍇","🍓","🍑","🍉","🍍","🥝",
        "🍒","🥑","🌶️","🍆","🥕","🥔","🌽","🥬"
    ]

    // Game state
    @State private var cards: [Card] = []             // all cards on the board
    @State private var firstSelectedIndex: Int? = nil // index of first flipped card
    @State private var numberOfPairs = 6              // how many pairs to play with
    @State private var score = 0                      // player's score

    // Grid layout (4 flexible columns)
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        VStack {

            // Title
            Text("Memory Game")
                .font(.largeTitle)
                .padding(.top)

            // Score display
            Text("Score: \(score)")
                .font(.headline)
                .padding(.bottom, 4)

            // Picker to choose how many pairs to play with
            HStack {
                Text("Pairs:")
                Picker("Number of pairs", selection: $numberOfPairs) {
                    ForEach([2, 4, 6, 8], id: \.self) { value in
                        Text("\(value)").tag(value)
                    }
                }
                .pickerStyle(.segmented)
                .onChange(of: numberOfPairs) { oldValue, newValue in
                    newGame()
                }
            }
            .padding(.horizontal)

            // New Game button
            Button("New Game") {
                newGame()
            }
            .padding(8)
            .padding(.horizontal, 16)
            .background(Color.blue.opacity(0.2))
            .cornerRadius(10)
            .padding(.vertical, 8)

            // Scrollable grid of cards
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(cards) { card in
                        CardView(card: card)
                            .onTapGesture {
                                handleTap(on: card)
                            }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
        .onAppear {
            // Create the first game when the view appears
            newGame()
        }
    }

    // MARK: - Create a new game

    private func newGame() {
        // Choose N emojis randomly
        let chosen = Array(allEmojis.shuffled().prefix(numberOfPairs))
        var newCards: [Card] = []
        var idCounter = 0

        // Make a pair of cards for each emoji
        for emoji in chosen {
            newCards.append(Card(id: idCounter, content: emoji))
            idCounter += 1
            newCards.append(Card(id: idCounter, content: emoji))
            idCounter += 1
        }

        // Shuffle cards so their positions are random
        cards = newCards.shuffled()

        // Reset selection and score
        firstSelectedIndex = nil
        score = 0
    }

    // MARK: - Handle card taps and game logic

    private func handleTap(on card: Card) {
        // Find index of tapped card in the array
        guard let index = cards.firstIndex(where: { $0.id == card.id }) else { return }

        // If card is already matched or face up, ignore the tap
        if cards[index].isMatched || cards[index].isFaceUp {
            return
        }

        // If a card is already selected, this is the second card
        if let firstIndex = firstSelectedIndex {

            // Flip second card up with animation
            withAnimation(.easeIn(duration: 0.2)) {
                cards[index].isFaceUp = true
            }

            // Check if they match
            if cards[index].content == cards[firstIndex].content {
                // MATCH: mark both as matched (with animation)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    withAnimation(.spring()) {
                        cards[index].isMatched = true
                        cards[firstIndex].isMatched = true
                    }
                    // Increase score for a match
                    score += 2
                    firstSelectedIndex = nil
                }
            } else {
                // NOT A MATCH: flip both back down after a delay
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    withAnimation(.easeOut(duration: 0.2)) {
                        cards[index].isFaceUp = false
                        cards[firstIndex].isFaceUp = false
                    }
                    // Small penalty for wrong guess, but not below 0
                    score = max(score - 1, 0)
                    firstSelectedIndex = nil
                }
            }
        } else {
            // No card selected yet → this is the first card
            withAnimation(.easeIn(duration: 0.2)) {
                cards[index].isFaceUp = true
            }
            firstSelectedIndex = index
        }
    }
}

struct CardView: View {
    let card: Card

    var body: some View {
        ZStack {
            if card.isFaceUp {
                // Front of card
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white)
                RoundedRectangle(cornerRadius: 12)
                    .stroke(lineWidth: 2)
                Text(card.content)
                    .font(.largeTitle)
            } else {
                // Back of card
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.blue)
            }
        }
        .aspectRatio(2/3, contentMode: .fit)
        // Scale down and fade when matched
        .scaleEffect(card.isMatched ? 0.1 : 1.0)
        .opacity(card.isMatched ? 0 : 1)
        // Simple 3D flip effect based on face up / down
        .rotation3DEffect(
            .degrees(card.isFaceUp ? 0 : 180),
            axis: (x: 0, y: 1, z: 0)
        )
        // Animate changes in these properties
        .animation(.default, value: card.isFaceUp)
        .animation(.spring(), value: card.isMatched)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
