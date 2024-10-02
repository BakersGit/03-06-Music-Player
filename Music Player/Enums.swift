import Foundation

enum Languages: String, CustomStringConvertible, CaseIterable, Identifiable {
    
    case Germany
    case USA
    case Japan
    case UK
    case France
    
    var id: String{
        self.rawValue
    }
    
    var description: String {
        switch self{
            
        case .Germany: return "https://rss.applemarketingtools.com/api/v2/de/music/most-played/"
        case .USA: return "https://rss.applemarketingtools.com/api/v2/us/music/most-played/"
        case .Japan: return "https://rss.applemarketingtools.com/api/v2/jp/music/most-played/"
        case .UK: return "https://rss.applemarketingtools.com/api/v2/gb/music/most-played/"
        case .France: return "https://rss.applemarketingtools.com/api/v2/fr/music/most-played/"
        }
    }
}

enum Errors: Error {
    case invalidData
    case invalidURL
    
    var description: String {
        switch self{
        case .invalidData: return "Invalid Data"
        case .invalidURL: return "Invalid URL"
        }
    }
}

enum ChartSelection: String, CustomStringConvertible, CaseIterable, Identifiable {
    case top10
    case top20
    case top50

    var id: String {
        self.rawValue
    }
    var description: String {
        switch self {
        case .top10: return "10/songs.json"
        case .top20: return "20/songs.json"
        case .top50: return "50/songs.json"
        }
    }
}
