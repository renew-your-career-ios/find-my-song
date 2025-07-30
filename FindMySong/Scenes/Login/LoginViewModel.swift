//
//  LoginViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 24/07/25.
//

import Foundation

final class LoginViewModel {
    
    //MARK: - View Bindings
    var showLoading: ((Bool) -> Void)?
    var showLoginError: (() -> Void)?
    var showBiometricsError: (() -> Void)?
    var navigateToHome: (() -> Void)?
    
    // MARK: - Computed properties
    var hasBiometricPreference: Bool {
        return UserDefaults.standard.bool(forKey: "prefersBiometricAuthentication")
    }
    
    // MARK: - Public Methods
    func attemptBiometricLogin() {
        let didLogout = UserDefaults.standard.bool(forKey: "loggedOut")
        
        guard hasBiometricPreference, !didLogout  else { return }
        
        BiometryService.shared.authenticateUser {result in
            switch result {
            case .success:
                self.handleBiometricSuccess()
            default:
                self.handleLoginError()
            }
        }
        
    }
    
    // MARK: - Token Handling
    func fetchTokens(with code: String) {
        showLoading?(true)
        
        Task {
            defer {
                showLoading?(false)
            }
            
            do {
                let (accessToken, refreshToken) = try await SpotifyService.shared.requestAccessToken(withCode: code)
                handleSuccessfulLogin(accessToken: accessToken, refreshToken: refreshToken)
            } catch {
                handleLoginError()
            }
        }
    }
    
    private func fetchTokensOnRefresh(with savedToken: String) {
        showLoading?(true)
        
        Task {
            defer {
                showLoading?(false)
            }
            
            do {
                let (accessToken, maybeNewRefreshToken) = try await SpotifyService.shared.refreshToken(with: savedToken)
                handleSuccessfulLogin(accessToken: accessToken,refreshToken: maybeNewRefreshToken ?? savedToken)
                
            } catch {
                handleBiometricLoginError()
            }
        }
    }
    
    // MARK: - Login Flow
    private func handleSuccessfulLogin(accessToken: String, refreshToken: String) {
        let accessSaved = KeyChainService.create(value: accessToken, forKey: "accessToken")
        let refreshSaved = KeyChainService.create(value: refreshToken, forKey: "refreshToken")
        
        guard accessSaved, refreshSaved else { return }
        
        UserDefaults.standard.set(false, forKey: "loggedOut")
        
        navigateToHome?()
    }
    
    private func handleBiometricSuccess() {
        guard let savedToken = KeyChainService.read(forKey: "refreshToken") else {
            handleLoginError()
            return
        }
        
        fetchTokensOnRefresh(with: savedToken)
    }
    
    // MARK: - Error Handling
    private func handleLoginError() {
        showLoginError?()
    }

    private func handleBiometricLoginError() {
        showBiometricsError?()
    }
}
