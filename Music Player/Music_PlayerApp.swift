import SwiftUI

@main
struct Music_PlayerApp: App {
    var body: some Scene {
        WindowGroup {
            TabView{
                Tab("Charts", systemImage: "music.house"){
                    NavigationStack{
                        ChartView()
                    }
                }
                Tab("Search", systemImage: "magnifyingglass"){
                    NavigationStack {
                        SearchView()
                    }
                }
            }
        }
    }
}
