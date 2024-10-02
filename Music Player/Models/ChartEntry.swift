import Foundation

struct ChartResult: Codable {
    let feed: Feed?
}

struct Feed: Codable {
    let title: String
    let country: String
    let updated: String
    let results: [ChartEntry] 
}

struct ChartEntry: Codable, Identifiable {
    let id: String
    let name: String
    let artistName: String
    let artworkUrl100: String
    let url: String
}
