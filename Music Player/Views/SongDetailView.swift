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
                Text("Song: \(selectedSong.name)")
                    .font(.title2)
                    .padding()
                
                Text("Artist: \(selectedSong.artistName)")
                    .padding()
                AsyncImage(url: URL(string: selectedSong.artworkUrl100)) { image in
                    image
                        .resizable()
                        .frame(width: 70, height: 70)
                        .clipShape(.rect(cornerRadius: 12))
                } placeholder: {
                    ProgressView()
                }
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
                
                Link(destination: URL(string: selectedSong.url)!) {
                                            Image("appleMusic")
                                                .resizable()
                                                .frame(width: 150, height: 50)
                                                .scaledToFill()
                                        }
                .padding(.bottom, 15)
                
            }
            .frame(width: 350, height: 600)
            .background(Color.white)
            .clipShape(.rect(cornerRadius: 12))
            .navigationTitle("Song Details")
        }
    }
}
