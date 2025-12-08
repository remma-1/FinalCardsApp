//
//  ContentView.swift
//  FinalCardsApp
//
//  Created by reema  on 15/06/1447 AH.
//

import SwiftUI

// Renamed to avoid duplicate 'ContentView' type that conflicts with ContentView-Views.swift.
// This view is not used by the app; it’s kept only for preview/testing if needed.
struct PlaceholderHelloView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    PlaceholderHelloView()
}
