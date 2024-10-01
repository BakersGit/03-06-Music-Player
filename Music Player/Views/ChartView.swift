import SwiftUI

struct ChartView: View {
    
    @State private var chartEntries: [ChartEntry] = []
    @State private var selectedCountry: countrySelectionPicker = .de
    
    var body: some View {
        
        ZStack{
            Image("back9")
                .resizable()
                .scaledToFill()
  //              .opacity(0.9)
                .ignoresSafeArea(edges: [.top, .bottom, .leading, .trailing])
            
            VStack(alignment: .leading) {
                Picker("Select Country", selection: $selectedCountry) {
 //                   ForEach(countrySelectionPicker.allCases) { Country in
 //                       Text(Country.rawValue).tag(Country)
                    Text("Germany").tag("de")
                    Text("USA").tag("us")
                }
                .tint(.black)
                .padding()

                List{
                    ForEach(chartEntries, id: \.id) { song in
                        NavigationLink(destination: SongDetailView()) {
                            HStack{
                                Image("back8")
                                    .resizable()
                                    .frame(width: 90, height: 90)
                                    .clipShape(.rect(cornerRadius: 15))
                                
                                VStack(alignment: .leading) {
                                    
                                    Text("Artist: \(song.artistName)")
                                        .font(.headline)
                                    
                                    Text("Song: \(song.name)")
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
                .task {
                    DataAndJsonDecoder()
                }
            }
            .frame(width: 350)
            .clipShape(.rect(cornerRadius: 15))
            .padding(.vertical,20)
            
        }
        .navigationTitle("Top 10")
        //        .navigationBarTitleDisplayMode(.inline)
        //        .toolbarBackground(Color.white, for: .navigationBar).toolbarBackground(Color.white, for: .navigationBar)
    }
    
    private func DataAndJsonDecoder() {
        
        guard let path = Bundle.main.path(forResource: "Charts", ofType: "json") else {
            print("Error. File does not Exist")
            return
        }
        do {
            let data = try Data(contentsOf: URL(filePath: path))
            print("path found")
            
            let chartResult  = try JSONDecoder().decode(ChartResult.self, from: data)
            print("Data found. Loading Data")
            
            self.chartEntries = chartResult.feed.results

        } catch {
            
            print("Error: \(error)")
            
            return
        }
    }
}
#Preview {
    ChartView()
}
