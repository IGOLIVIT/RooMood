//
//  OB2.swift
//  RooMood
//
//  Created by IGOR on 13/08/2025.
//

import SwiftUI

struct OB2: View {
    var body: some View {

        ZStack {
            
            Color("bg2")
                .ignoresSafeArea()
            
            VStack {
                
                Image("r2")
                    .resizable()
                    .ignoresSafeArea()
            }
            
            VStack {
                
                Spacer()
                
                VStack(spacing: 8) {
                    
                    HStack {
                        
                        Circle()
                            .fill(.white.opacity(0.3))
                            .frame(width: 10)
                        
                        Circle()
                            .fill(Color("prim"))
                            .frame(width: 10)
                        
                        Circle()
                            .fill(.white.opacity(0.3))
                            .frame(width: 10)
                    }
                    .padding(.bottom)
                    
                    Text("Start the timer and record goals")
                        .foregroundColor(.white)
                        .font(.system(size: 23, weight: .medium))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Spacer()
                    
                    NavigationLink(destination: {
                        
                        OB3()
                            .navigationBarBackButtonHidden()
                        
                    }, label: {
                        
                        Text("Next")
                            .foregroundColor(Color("prim"))
                            .font(.system(size: 16, weight: .regular))
                            .padding(12)
                            .padding(.horizontal)
                            .background(RoundedRectangle(cornerRadius: 14).stroke(Color("prim"), lineWidth: 2))
                            .padding(2)
                    })
                    .frame(maxWidth: .infinity, alignment: .trailing)

                }
                .padding()
                .frame(maxWidth: .infinity)
                .frame(height: 180)
                .background(Color("bg"))
            }
        }
    }
}

#Preview {
    OB2()
}
