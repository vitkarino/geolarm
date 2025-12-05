import SwiftUI

struct SearchBarView: View {
	
	@State private var searchText: String = ""
	
	var body: some View {
		HStack(spacing: 12) {
			Image(systemName: "magnifyingglass")
				.foregroundStyle(.secondary)
			
			TextField("Search for a place", text: $searchText)
				.textFieldStyle(.plain)
				.textInputAutocapitalization(.never)
				.autocorrectionDisabled()
		}
		.padding(.horizontal, 16)
		.padding(.vertical, 12)
		.background(
			RoundedRectangle(cornerRadius: 18, style: .continuous)
				.fill(.clear)
				.glassEffect()
		)
		.padding(.horizontal, 16)
		.padding(.bottom, 10)
	}
}

