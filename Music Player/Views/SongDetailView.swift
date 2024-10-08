import SwiftUI

struct SongDetailView: View {
    
    @State var song1 = false
    
    private let soundManager = SoundManager()
    
    var selectedSong: ChartEntry
    
    var body: some View {
        ZStack{
            Image("back6")
                .resizable()
                .scaledToFill()
                .opacity(0.7)
                .ignoresSafeArea(edges: [.top, .bottom, .leading, .trailing])
            VStack {
                AsyncImage(url: URL(string: selectedSong.artworkUrl100)) { image in
                    image
                        .resizable()
                        .frame(width: 375, height: 375)
                        .clipShape(.rect(cornerRadius: 12))
                } placeholder: {
                    ProgressView()
                }
                HStack{
                    VStack(alignment: .leading) {
                        
                        Text(selectedSong.name)
                            .font(.headline)
                            .padding()
                        
                        Text(selectedSong.artistName)
                            .font(.subheadline)
                            .padding()
                    }
                    Image(systemName: song1 ? "pause.circle.fill": "play.circle.fill")
                                .font(.system(size: 50))
                                .padding()
                                .onTapGesture {
                                    
                                    soundManager.playSound(sound: "")
                                    song1.toggle()
                                    
                                    if song1{
                                        soundManager.audioPlayer?.play()
                                    } else {
                                        soundManager.audioPlayer?.pause()
                                    }
                                }
                        Link(destination: URL(string: selectedSong.url)!) {
                            Image("appleMusic")
                                .resizable()
                                .frame(width: 150, height: 50)
                                .scaledToFill()
                        }
                        .padding(.bottom, -50)
                    
                }
                .background(Image("back2").resizable().scaledToFill())
                .frame(width: 375, height: 120)
                .clipShape(.rect(cornerRadius: 12))
                .navigationTitle("Song Detail")
            }
        }
    }
}



/*                        Button {
                            if let url = URL(string: selectedSong.url) {
                                UIApplication.shared.open(url)
                            }
                        } label: {
                            Image("appleMusic")
                                .resizable()
                                .frame(width: 150, height: 50)
                                .scaledToFill()
                        }
*/
