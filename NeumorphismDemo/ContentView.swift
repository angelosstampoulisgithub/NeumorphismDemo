//
//  ContentView.swift
//  NeumorphismDemo
//
//  Created by Angelos Staboulis on 8/9/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
           
            Color("Background") // Custom background color from Assets
                .ignoresSafeArea()
                .overlay {
                    ZStack{
                        VStack{
                            Text("Neumorphism Button")
                        }.frame(maxWidth: .infinity,maxHeight: .infinity,alignment: .top)
                    }
                }
            Button(action: {
                print("Button tapped")
            }) {
                Image(systemName: "heart.fill")
                    .font(.system(size: 30))
                    .foregroundColor(.pink)
                    .padding(30)
                    .background(
                        Circle()
                            .fill(Color("Background"))
                            .shadow(color: .white.opacity(0.8), radius: 10, x: -10, y: -10)
                            .shadow(color: .black.opacity(0.2), radius: 10, x: 10, y: 10)
                    )
            }
        }
    }
}

#Preview {
    ContentView()
}
