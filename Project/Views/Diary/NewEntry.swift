//
//  NewEntry.swift
//  RooMood
//
//  Created by IGOR on 14/08/2025.
//

import SwiftUI

struct NewEntry: View {
    
    @StateObject var viewModel: DiaryViewModel
    @Environment(\.presentationMode) var back
    
    var body: some View {

        ZStack {
            
            Color("bg")
                .ignoresSafeArea()
            
            VStack {
                
                ZStack {
                    
                    Text("New entry")
                        .foregroundColor(.white)
                        .font(.system(size: 24, weight: .semibold))
                    
                    HStack {
                        
                        Button(action: {
                            
                            viewModel.isBack = true
                            
                        }, label: {
                            
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white)
                                .font(.system(size: 22, weight: .medium))
                        })
                        
                        Spacer()
                        
                        Button(action: {
                            
                            viewModel.TotalDiaries += 1
                            
                            viewModel.addDiary()
                            
                            viewModel.diName = ""
                            viewModel.diEntry = ""
                            
                            viewModel.fetchDiaries()
                            
                            withAnimation(.spring()) {
                                
                                back.wrappedValue.dismiss()
                            }
                            
                        }, label: {
                            
                            Text("Save")
                                .foregroundColor(.white)
                                .font(.system(size: 18, weight: .medium))
                        })
                        .opacity(viewModel.diName.isEmpty || viewModel.diEntry.isEmpty ? 0.4 : 1)
                        .disabled(viewModel.diName.isEmpty || viewModel.diEntry.isEmpty ? true : false)
                    }
                }
                .padding()
                
                VStack {
                    
                    ScrollView(.vertical, showsIndicators: false) {
                        
                        VStack(spacing: 14) {
                            
                            VStack(alignment: .leading, spacing: 12) {
                                
                                Text("Name")
                                    .foregroundColor(Color.white)
                                    .font(.system(size: 14, weight: .regular))
                                
                                ZStack(content: {
                                    
                                    Text("Enter entry name")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 15, weight: .regular))
                                        .opacity(viewModel.diName.isEmpty ? 1 : 0)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    
                                    TextField("", text: $viewModel.diName)
                                        .foregroundColor(Color.white)
                                        .font(.system(size: 16, weight: .regular))
                                    
                                })
                                
                            }
                            .padding(20)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(RoundedRectangle(cornerRadius: 15).fill(Color("bg3")))
                            
                            VStack(alignment: .leading, spacing: 12) {
                                
                                Text("Entry")
                                    .foregroundColor(Color.white)
                                    .font(.system(size: 14, weight: .regular))
                                
                                ZStack(content: {
                                    
                                    Text("Write down your thoughts")
                                        .foregroundColor(.gray)
                                        .font(.system(size: 15, weight: .regular))
                                        .opacity(viewModel.diEntry.isEmpty ? 1 : 0)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    
                                    TextField("", text: $viewModel.diEntry)
                                        .foregroundColor(Color.white)
                                        .font(.system(size: 16, weight: .regular))
                                    
                                })
                                
                            }
                            .padding(20)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(RoundedRectangle(cornerRadius: 15).fill(Color("bg3")))
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color("bg2"))
                }
            }
        }
        .overlay(
            
            ZStack {
                
                Color.black.opacity(viewModel.isBack ? 0.5 : 0)
                    .ignoresSafeArea()
                    .onTapGesture {
                        
                        withAnimation(.spring()) {
                            
                            viewModel.isBack = false
                        }
                    }
                
                VStack(spacing: 15) {
                    
                    Text("Unsaved changes")
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))
                        .multilineTextAlignment(.center)
                    
                    Text("Are you sure you want to close? All changes will be lost.")
                        .foregroundColor(.white)
                        .font(.system(size: 15, weight: .regular))
                        .multilineTextAlignment(.center)
                    
                    Rectangle()
                        .fill(.black.opacity(0.2))
                        .frame(maxWidth: .infinity)
                        .frame(height: 1)
                    
                    HStack {
                        
                        Button(action: {
                                                        
                            withAnimation(.spring()) {
                                
                                viewModel.isBack = false
                            }
                            
                        }, label: {
                            
                            Text("Cancel")
                                .foregroundColor(.white)
                                .font(.system(size: 18, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .frame(height: 45)
                            
                        })
                        
                        Button(action: {
                            
                            viewModel.diName = ""
                            viewModel.diEntry = ""
                            
                            withAnimation(.spring()) {
                                
                                viewModel.isBack = false
                                viewModel.isAdd = false
                            }
                            
                        }, label: {
                            
                            Text("Close")
                                .foregroundColor(.white)
                                .font(.system(size: 18, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .frame(height: 45)
                            
                        })
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).fill(Color("bg3")))
                .padding()
                .offset(y: viewModel.isBack ? 0 : UIScreen.main.bounds.height)
            }
        )
    }
}

#Preview {
    NewEntry(viewModel: DiaryViewModel())
}
