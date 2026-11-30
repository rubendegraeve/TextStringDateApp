import SwiftUI

@main
struct TextStringDateAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                // Alle Text()-views in de app gebruiken Vlaamse opmaak (zie Appendix A)
                .environment(\.locale, Locale(identifier: "nl_BE"))
        }
    }
}
