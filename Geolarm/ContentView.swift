import SwiftUI

struct ContentView: View {
	
    var body: some View {
		TabView {
			Tab("Map", systemImage: "map.fill") {
				MapTabView()
			}
			Tab("Alarms", systemImage: "alarm.fill") {
				AlarmsTabView()
			}
			Tab("Settings", systemImage: "gearshape.fill") {
				
			}
		}
    }
}

#Preview {
    ContentView()
}
