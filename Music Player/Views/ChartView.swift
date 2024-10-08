import SwiftUI

struct ChartView: View {
    
    @State private var chartEntries: [ChartEntry] = []
    @State private var selectCountry: Languages = .Germany
    @State private var selectCharts: ChartSelection = .top10
    
    
    var body: some View {
        
        ZStack{
            Image("back9")
                .resizable()
                 .scaledToFill()
                .ignoresSafeArea(edges: [.top, .bottom, .leading, .trailing])
            VStack{
                Image("MusicPlayerBack2")
                    .resizable()
                    .frame(width: 350, height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .padding(.bottom)
                
                VStack {
                    Picker("Country:", selection: $selectCountry) {
                        ForEach(Languages.allCases) { country in
                            Text(country.rawValue).tag(country)
                                .onChange(of: selectCountry){
                                    Task {
                                        do {
                                            try await self.DataAndJsonDecoder()
                                        } catch {
                                            print("Data not found: \(error)")
                                        }
                                    }
                                }
                        }
                    }
                    .pickerStyle(.segmented)
                    .background(Color(hue: 0.8, saturation: 0.5, brightness: 0.5))
                    .frame(width: 350)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    Picker("Top Charts", selection: $selectCharts) {
                        ForEach(ChartSelection.allCases) { charts in
                            Text(charts.rawValue).tag(charts)
                                .onChange(of: selectCharts){
                                    Task {
                                        do {
                                            try await self.DataAndJsonDecoder()
                                        } catch {
                                            print("Data not found: \(error)")
                                        }
                                    }
                                }
                        }
                    }
                    .pickerStyle(.segmented)
                    .background(Color(hue: 0.7, saturation: 0.5, brightness: 0.5))
                    .frame(width: 350)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                List{
                    ForEach(Array(chartEntries.enumerated()), id: \.element.id) { index, song in
                        /*
                         Gpt alternative auskommentiert
                            ForEach(chartEntries.indices, id: \.self) { index in
                             let song = chartEntries[index]
                         NavigationLink(destination: SongDetailView(selectedSong: song)) {

                         */
                        NavigationLink(destination: SongDetailView(selectedSong: song.self)) {
                            HStack{
                                Text("\(index + 1)")
                                    .font(.headline)
                                    .frame(width: 30, height: 70)
                                    .padding(.trailing, 10)
                                
                                AsyncImage(url: URL(string: song.artworkUrl100)) { image in
                                    image
                                        .resizable()
                                        .frame(width: 70, height: 70)
                                        .clipShape(.rect(cornerRadius: 12))
                                } placeholder: {
                                    ProgressView()
                                }
                                
                                VStack(alignment: .leading) {
                                    
                                    Text("\(song.artistName)")
                                        .font(.headline)
                                    
                                    Text("\(song.name)")
                                        .font(.subheadline)
                                }
                            }
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                    }
                    
                }
                .frame(width: 350)
                .clipShape(.rect(cornerRadius: 15))
                .padding(.vertical,20)
            }
            .navigationTitle("Music Player App")
            .onAppear() {
                Task {
                    do {
                        try await self.DataAndJsonDecoder()
                    } catch {
                        print("Data not found: \(error)")
                    }
                }
            }
        }
    }
    private func DataAndJsonDecoder() async throws {
        
        guard let path = URL(string: selectCountry.description + selectCharts.description) else {
            throw Errors.invalidURL
        }
        let (data, _) = try await URLSession.shared.data(from: path)
        
        let songs = try JSONDecoder().decode(ChartResult.self, from: data)
        self.chartEntries = songs.feed!.results
        
    }
}
#Preview {
    ChartView()
}
