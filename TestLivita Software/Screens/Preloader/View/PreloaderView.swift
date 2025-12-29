//
//  PreloaderView.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import SwiftUI

struct PreloaderView: View {
    @ObservedObject var viewModel: PreloaderViewModel
    @State var isVisible: Bool = false
    var body: some View {
        ZStack {
            Color.theme.color1D1D1D
                .ignoresSafeArea(.all)
            VStack {
                Spacer()
               
                    SpinnerView()
                        .frame(width: 35, height: 35)
                        .padding(.bottom, 20)
                
                
            }
        }
        .onAppear() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {

                viewModel.showOnboarding()
            }
        }
    }
}

#Preview {
    PreloaderView(viewModel: PreloaderViewModel())
}
