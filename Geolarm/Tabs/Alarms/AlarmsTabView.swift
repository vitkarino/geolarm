import SwiftUI
import MapKit

struct Alarm: Identifiable {
	let id = UUID()
	let name: String
	let locationName: String
	let coordinate: CLLocationCoordinate2D
}

struct AlarmsTabView: View {
	
	let alarms: [Alarm] = [
		Alarm(
			name: "City Hall Arrival",
			locationName: "San Francisco City Hall",
			coordinate: CLLocationCoordinate2D(latitude: 37.7793, longitude: -122.4193)
		),
		Alarm(
			name: "Library Study Session",
			locationName: "SF Public Library",
			coordinate: CLLocationCoordinate2D(latitude: 37.7789, longitude: -122.4158)
		),
		Alarm(
			name: "Playground Pickup",
			locationName: "Diller Civic Center Playground",
			coordinate: CLLocationCoordinate2D(latitude: 37.7796, longitude: -122.4148)
		)
	]
	
	var body: some View {
		NavigationStack {
			List(alarms) { alarm in
				HStack(spacing: 12) {
					VStack(alignment: .leading, spacing: 4) {
						Text(alarm.name)
							.font(.headline)
						Text(alarm.locationName)
							.font(.caption)
							.foregroundStyle(.secondary)
					}
					Spacer()
					Map(position: .constant(.region(MKCoordinateRegion(center: alarm.coordinate, span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01))))) {
						Marker("", coordinate: alarm.coordinate)
					}
					.mapControlVisibility(.hidden)
					.frame(width: 90, height: 90)
					.clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
					.allowsHitTesting(false)
				}
				.padding(.vertical, 4)
			}
			.navigationTitle("Alarms")
		}
	}
}
