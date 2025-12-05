import SwiftUI

struct MapTabView: View {
	var body: some View {
		ZStack(alignment: .bottom) {
			MapView()
			SearchBarView()
		}
	}
}

