//
//  SettingsView.swift
//  RooMood
//
//  Created by IGOR on 13/08/2025.
//

import SwiftUI
import StoreKit

struct SettingsView: View {
    
    @Environment(\.presentationMode) var router
    
    var body: some View {

        ZStack {
            
            Color("bg")
                .ignoresSafeArea()
            
            VStack {
                
                ZStack {
                    
                    Text("Settings")
                        .foregroundColor(.white)
                        .font(.system(size: 24, weight: .semibold))
                    
                    HStack {
                        
                        Button(action: {
                            
                            router.wrappedValue.dismiss()
                            
                        }, label: {
                            
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white)
                                .font(.system(size: 22, weight: .medium))
                        })
                        
                        Spacer()
                    
                    }
                }
                .padding()
                
                VStack {
                    
                    ScrollView(.vertical, showsIndicators: false) {
                        
                        VStack(spacing: 14) {
                         
                            Button(action: {
                                
                                SKStoreReviewController.requestReview()
                                
                            }, label: {
                                
                                HStack {
                                    
                                    Image(systemName: "star")
                                        .foregroundColor(.white)
                                        .font(.system(size: 18, weight: .regular))
                                    
                                    Text("Rate the app")
                                        .foregroundColor(.white)
                                        .font(.system(size: 17, weight: .medium))
                                    
                                    Spacer()
                                }
                                .padding()
                                .background(Color("bg"))
                                .cornerRadius(14)
                            })
                            
                            Button(action: {
                                
                                guard let url = URL(string: "https://www.termsfeed.com/live/11fb07e8-4932-4286-96a6-435d1209c1e9") else { return }
                                
                                UIApplication.shared.open(url)
                                
                            }, label: {
                                
                                HStack {
                                    
                                    Image(systemName: "doc.text")
                                        .foregroundColor(.white)
                                        .font(.system(size: 18, weight: .regular))
                                    
                                    Text("Usage Policy")
                                        .foregroundColor(.white)
                                        .font(.system(size: 17, weight: .medium))
                                    
                                    Spacer()
                                }
                                .padding()
                                .background(Color("bg"))
                                .cornerRadius(14)
                            })
                        }
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color("bg2"))
            }
        }
    }
}

#Preview {
    SettingsView()
}
