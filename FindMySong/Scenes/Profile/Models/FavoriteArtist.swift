//
//  FavoriteTrackModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 30/07/25.
//

import Foundation

struct FavoriteArtist: Codable {
    let externalUrls: ExternalUrls
    let followers: Followers
    let genres: [String]
    let href: String
    let id: String
    let images: [SpotifyImage]
    let name: String
    let popularity: Int
    let type: String
    let uri: String

    enum CodingKeys: String, CodingKey {
        case externalUrls = "external_urls"
        case followers
        case genres
        case href
        case id
        case images
        case name
        case popularity
        case type
        case uri
    }
}
