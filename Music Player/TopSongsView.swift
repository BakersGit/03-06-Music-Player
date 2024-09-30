
import SwiftUI

struct TopSongsView: View {
    var body: some View {
        ZStack{
            Image("back9")
                .resizable()
                .scaledToFill()
            //                .opacity(0.9)
                .ignoresSafeArea(edges: [.top, .bottom, .leading, .trailing])
            
            VStack(alignment: .leading) {
                List{
                    NavigationLink(destination: SongDetailView()) {
                        HStack{
                            Image("back6")
                                .resizable()
                                .frame(width: 90, height: 90)
                                .clipShape(.rect(cornerRadius: 15))
                            
                            VStack(alignment: .leading) {
                                
                                Text("Linkin Park")
                                    .font(.headline)
                                
                                Text("The Emptiness Machine")
                                    .font(.subheadline)
                            }
                            .padding(15)
                        }
                        .padding(15)
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                
            }
            .frame(width: 350)
            .clipShape(.rect(cornerRadius: 15))
            .padding(.vertical,20)
            
        }
        .navigationTitle("Top 10")
//        .navigationBarTitleDisplayMode(.inline)
//        .toolbarBackground(Color.white, for: .navigationBar).toolbarBackground(Color.white, for: .navigationBar)
    }
}
#Preview {
    TopSongsView()
}
