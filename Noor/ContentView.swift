import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                HomeView()
            }

            Tab("Prayer", systemImage: "clock") {
                PrayerView()
            }

            Tab("Quran", systemImage: "book.closed") {
                QuranView()
            }

            Tab("Tasbeeh", systemImage: "circle.grid.3x3") {
                TasbeehView()
            }

            Tab("More", systemImage: "ellipsis") {
                MoreView()
            }
        }
        .tint(.teal)
    }
}

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.035, green: 0.075, blue: 0.14)
                    .ignoresSafeArea()

                VStack(alignment: .leading, spacing: 20) {
                    Text("NOOR")
                        .font(.caption.bold())
                        .tracking(4)
                        .foregroundStyle(.yellow)

                    Text("Assalamu Alaikum")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)

                    Text("A calmer way to stay connected.")
                        .foregroundStyle(.white.opacity(0.7))

                    VStack(alignment: .leading, spacing: 10) {
                        Text("YOUR NEXT PRAYER")
                            .font(.caption.bold())
                            .foregroundStyle(.yellow)

                        Text("Prayer times coming soon")
                            .font(.title3.bold())
                            .foregroundStyle(.white)

                        Text("Your Abu Dhabi prayer countdown will appear here.")
                            .foregroundStyle(.white.opacity(0.7))
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    Spacer()
                }
                .padding(24)
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

struct PrayerView: View {
    var body: some View {
        PlaceholderView(title: "Prayer", subtitle: "Prayer times and countdown")
    }
}

struct QuranView: View {
    var body: some View {
        PlaceholderView(title: "Quran", subtitle: "Read and listen to the Quran")
    }
}

struct TasbeehView: View {
    @State private var count = 0

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.075, blue: 0.14)
                .ignoresSafeArea()

            VStack(spacing: 25) {
                Text("Tasbeeh")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text("\(count)")
                    .font(.system(size: 70))
                    .foregroundStyle(.yellow)

                Button {
                    count += 1
                } label: {
                    Image(systemName: "plus")
                        .font(.largeTitle)
                        .frame(width: 110, height: 110)
                        .background(.teal)
                        .foregroundStyle(.black)
                        .clipShape(Circle())
                }

                Button("Reset") {
                    count = 0
                }
                .foregroundStyle(.white)
            }
        }
    }
}

struct MoreView: View {
    var body: some View {
        PlaceholderView(title: "More", subtitle: "Hijri calendar, duas and settings")
    }
}

struct PlaceholderView: View {
    let title: String
    let subtitle: String

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.075, blue: 0.14)
                .ignoresSafeArea()

            VStack(spacing: 15) {
                Text(title)
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text(subtitle)
                    .foregroundStyle(.white.opacity(0.7))
            }
        }
    }
}
