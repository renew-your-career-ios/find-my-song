//
//  SpotifyWebviewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 24/07/25.
//

import Foundation

class SpotifyLoginViewModel {
    
    private let service = SpotifyService.shared
    
    var authURL: URL? {
        return service.getSpotifyAuthURL()
    }
    
    func handleRedirectURL(_ url: URL) -> String? {
        guard service.isSpotifyCallbackUrlValid(url),
              let code = service.getSpotifyAccessCode(from: url) else {
            return nil
        }
        return code
    }
}
