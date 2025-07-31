//
//  SearchDetailsViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 28/07/25.
//


import Foundation
import UIKit

final class SearchDetailsViewModel {
    
    // MARK: - Properties
    
    private let item: SearchResultItem
    
    // MARK: - Init
    
    init(item: SearchResultItem) {
        self.item = item
    }
    
    // MARK: - Computed Properties
    var title: String {
        switch item {
        case .album(let album): return album.name ?? ""
        case .artist(let artist): return artist.name ?? ""
        case .track(let track): return track.name ?? ""
        }
    }
    
    var subtitle: String {
        switch item {
        case .album(let album): return album.artists?.first?.name ?? "Unknown artist"
        case .artist(let artist): return artist.genres?.first ?? "No genre listed"
        case .track(let track): return track.album?.name ?? "Unknown album"
        }
    }
    
    var description: String {
        switch item {
        case .album(let album):
            let releaseYear = String(album.releaseDate?.prefix(4) ?? "Unknown release year")
            return "\(releaseYear) • \(album.totalTracks ?? 0) tracks"
        case .artist(let artist):
            let followers = artist.followers?.total ?? 0
            return SearchDetailsViewModel.formatFollowers(followers) + " seguidores"
        case .track(let track):
            return track.artists?.first?.name ?? "Unknown artist"
        }
    }
    
    var imageURL: URL? {
        switch item {
        case .album(let album):
            return URL(string: album.images?.first?.url ?? "")
        case .artist(let artist):
            return URL(string: artist.images?.first?.url ?? "")
        case .track(let track):
            return URL(string: track.album?.images?.first?.url ?? "")
        }
    }
    
    var spotifyURL: URL? {
        switch item {
        case .album(let album):
            return URL(string: album.externalUrls?.spotify ?? "")
        case .artist(let artist):
            return URL(string: artist.externalUrls?.spotify ?? "")
        case .track(let track):
            return URL(string: track.externalUrls?.spotify ?? "")
        }
    }
    
    // MARK: - Helper
    static func formatFollowers(_ number: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.locale = Locale(identifier: "pt_BR")
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: number)) ?? "\(number)"
    }
}
