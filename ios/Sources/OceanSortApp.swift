import SwiftUI

@main
struct OceanSortApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .preferredColorScheme(.dark)
                .ignoresSafeArea(.all)
        }
    }
}
