import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text(localizedString(.home))
                }
                .tag(0)
            
            PublishView()
                .tabItem {
                    Image(systemName: "plus.circle.fill")
                    Text(localizedString(.publish))
                }
                .tag(1)
            
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text(localizedString(.profile))
                }
                .tag(2)
            
            SettingsView()
                .tabItem {
                    Image(systemName: "gearshape.fill")
                    Text(localizedString(.settings))
                }
                .tag(3)
        }
        .accentColor(.orange)
    }
}

#Preview {
    MainTabView()
}
