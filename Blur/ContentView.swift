//
//  ContentView.swift
//  Blur
//
//  Created by ali soner inceoglu on 9/14/25.
//

import SwiftUI

struct Stretch: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

extension View {
    func stretched() -> some View {
        modifier(Stretch())
    }
}

struct ContentView: View {
    var body: some View {
        ZStack {
            MovingCircle(color: .red, size: 200, blur: 20,
                         animationDuration: 6.0, interval: 10.0)
            MovingCircle(color: .yellow, size: 150, blur: 30,
                         animationDuration: 5.0, interval: 8.0)
            
            VStack {
                Text("Hello World")
            }
            .stretched()
            .background(.ultraThinMaterial)
        }
    }
}

#Preview {
    ContentView()
}
