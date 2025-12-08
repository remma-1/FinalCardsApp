import SwiftUI

@main
struct FinalCardsAppApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                SplashScreen()
            }
            .environment(\.layoutDirection, .rightToLeft)
        }
    }
}
