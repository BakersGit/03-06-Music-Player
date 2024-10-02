//
//  SearchView.swift
//  Music Player
//
//  Created by Kai Becker on 01.10.24.
//

import SwiftUI
struct SearchView: View {

    @State private var searchfield: String = ""
    @State private var searchResult: [ChartEntry] = []
    @State private var chartEntries: [Result] = []

    var body: some View {

        VStack {

            TextField("looking for", text: $searchfield)
                .background(Color(.gray))
                .padding(.horizontal)

            List(searchResult.filter { song in
                searchfield.isEmpty || song.name.lowercased().contains(searchfield.lowercased())

            }) { song in

                HStack{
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
            .navigationTitle("...")
        }
        .onAppear {
            Task {
                do {
                    try await DataAndJsonDecoder()
                } catch {
                    print("Error fetching data: \(error)")
                }
            }
        }
    }

    private func DataAndJsonDecoder() async throws {

        guard let path = URL(string: "https://itunes.apple.com/search?term=\(searchfield)&media=music") else {
            throw Errors.invalidURL
        }
        let (data, _) = try await URLSession.shared.data(from: path)

        let songs = try JSONDecoder().decode(Welcome.self, from: data)
        self.chartEntries = songs.results ?? []

    }
}

#Preview {
    SearchView()
}
