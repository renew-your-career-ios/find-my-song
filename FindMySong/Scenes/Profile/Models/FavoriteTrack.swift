//
//  FavoriteTrackModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 30/07/25.
//

struct FavoriteTrack: Codable {
    let album: SimplifiedAlbum
    let artists: [SimplifiedArtist]
    let availableMarkets: [String]
    let discNumber: Int
    let durationMS: Int
    let explicit: Bool
    let externalIDs: ExternalIds
    let externalUrls: ExternalUrls
    let href: String
    let id: String
    let isPlayable: Bool?
    let name: String
    let popularity: Int
    let previewURL: String?
    let trackNumber: Int
    let type: String
    let uri: String
    let isLocal: Bool
    
    enum CodingKeys: String, CodingKey {
        case album, artists
        case availableMarkets = "available_markets"
        case discNumber = "disc_number"
        case durationMS = "duration_ms"
        case explicit
        case externalIDs = "external_ids"
        case externalUrls = "external_urls"
        case href, id
        case isPlayable = "is_playable"
        case name, popularity
        case previewURL = "preview_url"
        case trackNumber = "track_number"
        case type, uri
        case isLocal = "is_local"
    }
}
