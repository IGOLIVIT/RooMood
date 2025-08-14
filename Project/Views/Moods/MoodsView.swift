//
//  MoodsView.swift
//  RooMood
//
//  Created by IGOR on 13/08/2025.
//

import SwiftUI

struct MoodsView: View {
    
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
                                    
                    VStack {
                        
                        Text("Choose your mood")
                            .foregroundColor(.white)
                            .font(.system(size: 24, weight: .bold))
                        
                        HStack {
                            
                            ForEach(viewModel.picMoods, id: \.self) { index in
                            
                                Button(action: {
                                    
                                    viewModel.cur_MoodPic = index
                                    
                                }, label: {
                                    
                                    Image(index)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .padding(10)
                                })
                                .opacity(viewModel.cur_MoodPic == index ? 1 : 0.4)
                            }
                        }
                        
                        if viewModel.cur_MoodPic.isEmpty {
                            
                            Button(action: {}, label: {
                                
                                Text("Confirm \(Image(systemName: "checkmark"))")
                                    .foregroundColor(.white.opacity(0.4))
                                    .font(.system(size: 22, weight: .medium))
                                    .padding()
                                    .background(RoundedRectangle(cornerRadius: 12).fill(Color.white.opacity(0.2)))
                            })
                            .disabled(viewModel.cur_MoodPic.isEmpty ? true : false)
                            .padding(.bottom)
                            
                        } else {
                            
                            Button(action: {
                                
                                viewModel.TotalMoods += 1
                                
                                if viewModel.cur_MoodPic == "Good" {
                                    
                                    viewModel.totGood += 1
                                    
                                } else if viewModel.cur_MoodPic == "Bad" {
                                    
                                    viewModel.totBad += 1
                                    
                                } else if viewModel.cur_MoodPic == "Okay" {
                                    
                                    viewModel.totOkay += 1
                                    
                                } else if viewModel.cur_MoodPic == "Great" {
                                    
                                    viewModel.totGreat += 1
                                    
                                } else {
                                    
                                    viewModel.totTerrible += 1
                                }
                                
                                viewModel.moPic = viewModel.cur_MoodPic
                                viewModel.moTx = viewModel.cur_MoodPic
                                
                                viewModel.addMood()
                                
                                viewModel.cur_MoodPic = ""
                                
                                viewModel.fetchMoods()
                                                                
                            }, label: {
                                
                                Text("Confirm \(Image(systemName: "checkmark"))")
                                    .foregroundColor(.white)
                                    .font(.system(size: 22, weight: .medium))
                                    .padding()
                                    .background(RoundedRectangle(cornerRadius: 12).fill(Color("bg")))
                            })
                            .padding(.bottom)

                        }
                        
                        ScrollView(.vertical, showsIndicators: false) {

                            LazyVStack {
                                
                                ForEach(viewModel.moods, id: \.self) { index in
                                
                                    HStack {
                                        
                                        Image(index.moPic ?? "")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                        
                                        VStack(alignment: .leading, spacing: 12) {
                                            
                                            Text(index.moTx ?? "")
                                                .foregroundColor(.white)
                                                .font(.system(size: 20, weight: .bold))
                                            
                                            Text((index.moDate ?? Date()).convertDate(format: "dd MMM YYYY, hh:mm"))
                                                .foregroundColor(.white.opacity(0.5))
                                                .font(.system(size: 18, weight: .regular))
                                        }
                                        
                                        Spacer()
                                        
                                        Button(action: {
                                            
                                            viewModel.selectedMood = index
                                            
                                            withAnimation(.spring()) {
                                                
                                                viewModel.isDelete = true
                                            }
                                            
                                        }, label: {
                                            
                                            Image(systemName: "trash")
                                                .foregroundColor(Color("pr2"))
                                                .font(.system(size: 22, weight: .regular))
                                        })
                                    }
                                    .padding()
                                    .frame(height: 80)
                                    .background(Color("bg3"))
                                    .cornerRadius(20)
                                }
                            }
                    }
                
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color("bg2"))
            }
        }
        .onAppear {
            
            viewModel.fetchMoods()
        }
        .sheet(isPresented: $viewModel.isSettings, content: {
            
            SettingsView()
        })
        .overlay(
            
            ZStack {
                
                Color.black.opacity(viewModel.isDelete ? 0.5 : 0)
                    .ignoresSafeArea()
                    .onTapGesture {
                        
                        withAnimation(.spring()) {
                            
                            viewModel.isDelete = false
                        }
                    }
                
                VStack(spacing: 15) {
                    
                    Text("Delete?")
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))
                        .multilineTextAlignment(.center)
                    
                    Text("This action cannot be undone.")
                        .foregroundColor(.white)
                        .font(.system(size: 15, weight: .regular))
                        .multilineTextAlignment(.center)
                    
                    Rectangle()
                        .fill(.black.opacity(0.2))
                        .frame(maxWidth: .infinity)
                        .frame(height: 1)
                    
                    HStack {
                        
                        Button(action: {
                            
                            if viewModel.selectedMood?.moPic ?? "" == "Good" {
                                
                                viewModel.totGood -= 1
                                
                            } else if viewModel.selectedMood?.moPic ?? "" == "Bad" {
                                
                                viewModel.totBad -= 1
                                
                            } else if viewModel.selectedMood?.moPic ?? "" == "Okay" {
                                
                                viewModel.totOkay -= 1
                                
                            } else if viewModel.selectedMood?.moPic ?? "" == "Great" {
                                
                                viewModel.totGreat -= 1
                                
                            } else {
                                
                                viewModel.totTerrible -= 1
                            }
                            
                            viewModel.TotalMoods -= 1

                            CoreDataStack.shared.deleteMood(withMoTx: viewModel.selectedMood?.moTx ?? "", completion: {
                                
                                viewModel.fetchMoods()
                            })
                            
                            withAnimation(.spring()) {
                                
                                viewModel.isDelete = false
                            }
                            
                        }, label: {
                            
                            Text("Delete")
                                .foregroundColor(.red)
                                .font(.system(size: 18, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .frame(height: 45)
                            
                        })
                        
                        Button(action: {
                            
                            withAnimation(.spring()) {
                                
                                viewModel.isDelete = false
                            }
                            
                        }, label: {
                            
                            Text("Cancel")
                                .foregroundColor(.blue)
                                .font(.system(size: 17, weight: .regular))
                                .frame(maxWidth: .infinity)
                                .frame(height: 45)
                            
                        })
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).fill(Color("bg3")))
                .padding()
                .offset(y: viewModel.isDelete ? 0 : UIScreen.main.bounds.height)
            }
        )
    }
}

#Preview {
    MoodsView()
}
