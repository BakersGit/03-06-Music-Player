import SwiftUI

struct SongDetailView: View {
    
    var selectedSong: ChartEntry
    
    var body: some View {
        ZStack{
            Image("back6")
                .resizable()
                .scaledToFill()
                .opacity(0.7)
                .ignoresSafeArea(edges: [.top, .bottom, .leading, .trailing])
            VStack {
                Text("Song-Title: \(selectedSong.name)")
                    .font(.title2)
                    .padding()
                
                Text("InfoText.")
                    .padding()
                Button {
                    if let url = URL(string: selectedSong.url) {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    Image("appleMusic")
                        .resizable()
                        .frame(width: 150, height: 50)
                        .scaledToFill()
                }
                
            }
            .background(Color.white)
            .navigationTitle("Song Details")
        }
    }
}
/*
 #Preview {
 SongDetailView()
 }
 */
