//
//  SongDetailView.swift
//  Music Player
//
//  Created by Kai Becker on 30.09.24.
//

import SwiftUI

struct SongDetailView: View {
    var body: some View {
        ZStack{
            Image("back6")
                .resizable()
                .scaledToFill()
                .opacity(0.7)
                .ignoresSafeArea(edges: [.top, .bottom, .leading, .trailing])
            VStack {
                Text("SongName ")
                    .font(.title2)
                    .padding()
                
                Text("InfoText.")
                    .padding()
            }
            .background(Color.white)
            .navigationTitle("Song Details")
        }
    }
}
#Preview {
    SongDetailView()
}
