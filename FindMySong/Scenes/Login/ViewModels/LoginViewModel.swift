//
//  LoginViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 24/07/25.
//

import Foundation

final class LoginViewModel {
    
    // MARK: - View Bindings
    
    var showLoading: ((Bool) -> Void)?
    var showLoginError: (() -> Void)?
    var showBiometricsError: (() -> Void)?
    var navigateToHome: (() -> Void)?
    
    // MARK: - Computed Properties
    
    var hasBiometricPreference: Bool {
        return UserDefaults.standard.bool(forKey: "prefersBiometricAuthentication")
    }
    
    var canAttemptBiometricLogin: Bool {
        return hasBiometricPreference && !UserDefaults.standard.bool(forKey: "loggedOut")
    }
    
    // MARK: - Public Methods
    
    func attemptBiometricLogin() {
        BiometryService.shared.authenticateUser { result in
            switch result {
            case .success:
                self.handleBiometricSuccess()
            default:
                self.handleLoginError()
            }
        }
    }
    
    func fetchTokens(with code: String) {
        showLoading?(true)
        
        Task {
            defer { showLoading?(false) }
            
            do {
                let (accessToken, refreshToken) = try await SpotifyService.shared.requestAccessToken(withCode: code)
                handleSuccessfulLogin(accessToken: accessToken, refreshToken: refreshToken)
            } catch {
                handleLoginError()
            }
        }
    }
    
    // MARK: - Token Handling (Private)
    
    private func fetchTokensOnRefresh(with savedToken: String) {
        showLoading?(true)
        
        Task {
            defer { showLoading?(false) }
            
            do {
                let (accessToken, maybeNewRefreshToken) = try await SpotifyService.shared.refreshToken(with: savedToken)
                handleSuccessfulLogin(accessToken: accessToken, refreshToken: maybeNewRefreshToken ?? savedToken)
            } catch {
                handleBiometricLoginError()
            }
        }
    }
    
    // MARK: - Login Flow (Private)
    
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
    
    // MARK: - Error Handling (Private)
    
    private func handleLoginError() {
        showLoginError?()
    }

    private func handleBiometricLoginError() {
        showBiometricsError?()
    }
}
