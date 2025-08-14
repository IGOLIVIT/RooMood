//
//  DiaryView.swift
//  RooMood
//
//  Created by IGOR on 13/08/2025.
//

import SwiftUI

struct DiaryView: View {

    @StateObject var viewModel = DiaryViewModel()
    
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
                    
                    Text("Diary")
                        .foregroundColor(.white)
                        .font(.system(size: 32, weight: .bold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                }
                .padding()
                
                ScrollView(.vertical, showsIndicators: false) {
                    
                    Button(action: {
                        
                        withAnimation(.spring()) {
                            
                            viewModel.isAdd = true
                        }
                        
                    }, label: {
                        
                        Text("New entry \(Image(systemName: "plus"))")
                            .foregroundColor(.white)
                            .font(.system(size: 20, weight: .semibold))
                            .padding()
                            .background(Color("bg"))
                            .cornerRadius(15)
                    })
                    .padding(.bottom)
                    
                    if viewModel.diaries.isEmpty {
                        
                        Text("You don't have any diary entries yet.")
                            .foregroundColor(.white.opacity(0.4))
                            .font(.system(size: 17, weight: .regular))
                            .padding(.vertical)
                        
                    } else {
                        
                        LazyVStack {
                            
                            ForEach(viewModel.diaries, id: \.self) { index in
                                
                                VStack(alignment: .leading, spacing: 14) {
                                    
                                    HStack {
                                        
                                        Text(index.diName ?? "")
                                            .foregroundColor(.white)
                                            .font(.system(size: 22, weight: .semibold))
                                        
                                        Spacer()
                                        
                                        Button(action: {
                                            
                                            viewModel.selectedDiary = index
                                            
                                            withAnimation(.spring()) {
                                                
                                                viewModel.isDelete = true
                                            }
                                            
                                        }, label: {
                                            
                                            Image(systemName: "trash")
                                                .foregroundColor(Color("pr2"))
                                                .font(.system(size: 22, weight: .regular))
                                            
                                        })
                                        
                                        Button(action: {
                                            
                                            viewModel.isDetail.toggle()
                                            
                                        }, label: {
                                            
                                            if viewModel.isDetail {
                                                
                                                Image(systemName: "chevron.up")
                                                    .foregroundColor(.white)
                                                    .font(.system(size: 22, weight: .medium))
                                                
                                            } else {
                                                
                                                Image(systemName: "chevron.down")
                                                    .foregroundColor(.white)
                                                    .font(.system(size: 22, weight: .medium))
                                            }
                                        })
                                    }
                                    
                                    Text((index.diDate ?? Date()).convertDate(format: "dd MMM YYYY, hh:mm"))
                                        .foregroundColor(.white.opacity(0.4))
                                        .font(.system(size: 18, weight: .regular))
                                    
                                    if viewModel.isDetail {
                                        
                                        VStack(alignment: .leading) {
                                            
                                            Text(index.diEntry ?? "")
                                                .foregroundColor(.white)
                                                .font(.system(size: 18, weight: .regular))
                                        }
                                    }
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(RoundedRectangle(cornerRadius: 15).fill(Color("bg3")))
                            }
                        }
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color("bg2"))
            }
        }
        .sheet(isPresented: $viewModel.isAdd, content: {
            
            NewEntry(viewModel: viewModel)
        })
        .onAppear {
            
            viewModel.fetchDiaries()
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
                            
                            viewModel.TotalDiaries -= 1

                            CoreDataStack.shared.deleteDiary(withDiEntry: viewModel.selectedDiary?.diEntry ?? "", completion: {
                                
                                viewModel.fetchDiaries()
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
    DiaryView()
}
