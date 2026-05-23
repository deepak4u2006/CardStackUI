import SwiftUI
struct CardCarouselView: View {
    @State private var index = 0
    private let cards = ["Main", "Travel", "Savings"]
    var body: some View {
        ZStack {
            FintechTheme.background.ignoresSafeArea()
            VStack(spacing: 24) {
                TabView(selection: $index) {
                    ForEach(0..<cards.count, id: \.self) { i in
                        VStack(alignment: .leading) {
                            Text(cards[i]).font(.caption).foregroundStyle(.white.opacity(0.8))
                            Text("•••• 4242").font(.title2.bold())
                            Spacer()
                            Text("VISHWA DEEPAK").font(.caption)
                        }
                        .foregroundStyle(.white)
                        .padding(24)
                        .frame(height: 200)
                        .frame(maxWidth: .infinity)
                        .background(FintechTheme.cardGradient(index: i))
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .padding(.horizontal)
                        .tag(i)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .frame(height: 240)
                Text("Swipe cards · haptic-ready UI kit").foregroundStyle(FintechTheme.textSecondary)
            }
        }.preferredColorScheme(.dark)
    }
}
