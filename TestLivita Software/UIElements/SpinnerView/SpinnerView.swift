//
//  SpinnerView.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//


import SwiftUI

struct SpinnerView: View {

    @State private var isAnimating = false
    let numberOfCircles = 6

    func foreverAnimation(_ delay: Double) -> Animation {
        Animation
            .easeInOut(duration: 1.5)
            .repeatForever(autoreverses: false)
            .delay(delay / 6)
    }

    var body: some View {
        ZStack {
            ForEach(0..<numberOfCircles, id: \.self) { i in
                VStack {
                    Circle()
                        .frame(width: 6, height: 6)
                        .foregroundColor(.white)
                    Spacer()
                }
                .frame(width: 35, height: 35)
                .opacity(1 - Double(i) / Double(numberOfCircles))
                .rotationEffect(
                    .degrees(isAnimating ? 360 : 0),
                    anchor: .center
                )
                .animation(
                    foreverAnimation(Double(i)),
                    value: isAnimating
                )
            }
        }
        .onAppear {
            isAnimating = true
        }
    }
}

struct SpinnerView_Previews: PreviewProvider {
    static var previews: some View {
        SpinnerView()
    }
}
