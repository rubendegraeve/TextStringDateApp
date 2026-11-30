import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Getallen", systemImage: "number") {
                GetallenView()
            }
            Tab("Bedragen", systemImage: "eurosign") {
                BedragenView()
            }
            Tab("Jaartallen", systemImage: "calendar") {
                JaartallenView()
            }
            Tab("Datums", systemImage: "calendar.badge.clock") {
                DatumsView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(\.locale, Locale(identifier: "nl_BE"))
}
