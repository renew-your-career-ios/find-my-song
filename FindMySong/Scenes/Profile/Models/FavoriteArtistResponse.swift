//
//  FavoriteTrackResponse.swift
//  FindMySong
//
//  Created by henrique.cisi on 30/07/25.
//

struct FavoriteTrackResponse: Codable {
    let href: String
    let items: [FavoriteTrack]
    let limit: Int
    let next: String?
    let offset: Int
    let previous: String?
    let total: Int
}
