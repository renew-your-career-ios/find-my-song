//
//  MusicCellViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 29/07/25.
//
import Foundation

struct MusicCellViewModel {
    // MARK: - Properties
    
    let title: String
    let subtitle: String
    let imageURL: String
    
    // MARK: - Init
    init(item: SearchResultItem) {
        switch item {
        case .album(let album):
            title = album.name ?? ""
            subtitle = album.artists?.first?.name ?? ""
            imageURL = album.images?.first?.url ?? ""
        case .artist(let artist):
            title = artist.name ?? ""
            subtitle = "Artist"
            imageURL = artist.images?.first?.url ?? ""
        case .track(let track):
            title = track.name ?? ""
            subtitle = track.artists?.first?.name ?? ""
            imageURL = track.album?.images?.first?.url ?? ""
        }
    }
}
