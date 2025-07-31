//
//  LogoutService.swift
//  FindMySong
//
//  Created by henrique.cisi on 29/07/25.
//

import Foundation

final class LogoutService {
    // MARK: - Public Methods
    
    func logout(completion: @escaping (Bool) -> Void) {
        
        let accessTokenDeleted = KeyChainService.delete(forKey: "accessToken")
        let refreshTokenDeleted = KeyChainService.delete(forKey: "refreshToken")
        
        let success = accessTokenDeleted && refreshTokenDeleted
        
        if success {
            UserDefaults.standard.set(true, forKey: "loggedOut")
        }
        
        completion(success)
    }
}
