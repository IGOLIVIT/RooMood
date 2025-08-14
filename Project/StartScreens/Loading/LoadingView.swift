//
//  LoadingView.swift
//  RooMood
//
//  Created by IGOR on 13/08/2025.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        
        ZStack {
            
            Color("bg")
                .ignoresSafeArea()
            
            VStack {
                
                Image("Appicon")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 140)
            }
            
            VStack {
                
                Spacer()
                
                ProgressView()
                    .padding(.bottom, 100)
            }
        }
    }
}

#Preview {
    LoadingView()
}
