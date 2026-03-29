import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem{
                    Label("Dogs", systemImage: "dog")
                }
            Cats()
                .tabItem{
                    Label("Cats", systemImage: "cat")
                }
        }
    }
}
#Preview {
    ContentView()
}
