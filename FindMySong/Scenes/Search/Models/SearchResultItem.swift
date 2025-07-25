//
//  SearchResultItem.swift
//  FindMySong
//
//  Created by henrique.cisi on 25/07/25.
//

import Foundation
import UIKit

enum SearchResultItem {
    case album(Album)
    case artist(Artist)
    case track(Track)
}

extension SearchResultItem {
    var title: String {
        switch self {
        case .album(let album): return album.name ?? ""
        case .artist(let artist): return artist.name ?? ""
        case .track(let track): return track.name ?? ""
        }
    }
    
    var subtitle: String {
        switch self {
        case .album(let album): return album.artists?.first?.name ?? ""
        case .artist: return "Artist"
        case .track(let track): return track.artists?.first?.name ?? ""
        }
    }
    
    var image: String {
        switch self {
        case .album(let album): return album.images?.first?.url ?? ""
        case .artist(let artist): return artist.images?.first?.url ?? ""
        case .track(let track):  return track.album?.images?.first?.url ?? ""
        }
    }
}
