//
//  SpotifyLoginViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 24/07/25.
//

import Foundation

final class SpotifyLoginViewModel {
    
    // MARK: - Dependencies
    
    private let service = SpotifyService.shared
    
    // MARK: - Computed Properties
    
    var authURL: URL? {
        return service.getSpotifyAuthURL()
    }
    
    // MARK: - Public Methods
    
    func handleRedirectURL(_ url: URL) -> String? {
        guard service.isSpotifyCallbackUrlValid(url),
              let code = service.getSpotifyAccessCode(from: url) else {
            return nil
        }
        return code
    }
}
