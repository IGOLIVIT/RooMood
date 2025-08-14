//
//  StatisticsView.swift
//  RooMood
//
//  Created by IGOR on 13/08/2025.
//

import SwiftUI

struct StatisticsView: View {

    @StateObject var viewModel = MoodsViewModel()
    
    var body: some View {

        ZStack {
            
            Color("bg")
                .ignoresSafeArea()
            
            VStack {
                
                VStack {
                    
                    Button(action: {
                        
                        withAnimation(.spring()) {
                            
                            viewModel.isSettings = true
                        }
                        
                    }, label: {
                        
                        HStack {
                            
                            Text("Settings")
                                .foregroundColor(.black)
                                .font(.system(size: 12, weight: .regular))
                            
                            Image(systemName: "gearshape.fill")
                                .foregroundColor(.black)
                                .font(.system(size: 12, weight: .regular))
                            
                        }
                        .padding(6)
                        .background(Color("prim"))
                        .cornerRadius(12)
                    })
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    
                    Text("Moods")
                        .foregroundColor(.white)
                        .font(.system(size: 32, weight: .bold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                }
                .padding()
                
                ScrollView(.vertical, showsIndicators: false) {
                
                    VStack {
                        
                        HStack {
                            
                            ForEach(viewModel.picMoods, id: \.self) { index in
                                
                                VStack(spacing: 4) {
                                    
                                    Image(index)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .padding(10)
                                    
                                    Text(index)
                                        .foregroundColor(.white)
                                        .font(.system(size: 16, weight: .medium))
                                }
                            }
                        }
                        
                        HStack {
                            
                            Text("\(viewModel.totGood)")
                                .foregroundColor(.white)
                                .font(.system(size: 16, weight: .medium))
                                .frame(maxWidth: .infinity)
                            
                            Text("\(viewModel.totOkay)")
                                .foregroundColor(.white)
                                .font(.system(size: 16, weight: .medium))
                                .frame(maxWidth: .infinity)
                            
                            Text("\(viewModel.totBad)")
                                .foregroundColor(.white)
                                .font(.system(size: 16, weight: .medium))
                                .frame(maxWidth: .infinity)
                            
                            Text("\(viewModel.totGreat)")
                                .foregroundColor(.white)
                                .font(.system(size: 16, weight: .medium))
                                .frame(maxWidth: .infinity)
                            
                            Text("\(viewModel.totTerrible)")
                                .foregroundColor(.white)
                                .font(.system(size: 16, weight: .medium))
                                .frame(maxWidth: .infinity)
                        }
                        
                        VStack(spacing: 13) {
                            
                            Text("Total moods recorded")
                                .foregroundColor(.white)
                                .font(.system(size: 24, weight: .bold))
                            
                            Text("\(viewModel.TotalMoods)")
                                .foregroundColor(.white)
                                .font(.system(size: 34, weight: .bold))
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color("bg3"))
                        .cornerRadius(20)
                        .padding(.top)
                        
                        VStack(spacing: 13) {
                            
                            Text("Total diary entries")
                                .foregroundColor(.white)
                                .font(.system(size: 24, weight: .bold))
                            
                            Text("\(viewModel.TotalDiaries)")
                                .foregroundColor(.white)
                                .font(.system(size: 34, weight: .bold))
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color("bg3"))
                        .cornerRadius(20)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color("bg2"))
            }
        }
        .sheet(isPresented: $viewModel.isSettings, content: {
            
            SettingsView()
        })
    }
}

#Preview {
    StatisticsView()
}
