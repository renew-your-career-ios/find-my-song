//
//  SearchResponse.swift
//  FindMySong
//
//  Created by henrique.cisi on 25/07/25.
//
import Foundation

struct SearchResponse: Codable {
    let albums: AlbumsResponse?
    let tracks: TracksResponse?
    let artists: ArtistsResponse?
}

struct AlbumsResponse: Codable {
    let items: [Album]
}

struct TracksResponse: Codable {
    let items: [Track]
}

struct ArtistsResponse: Codable {
    let items: [Artist]
}
