//
//  SettingsViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 29/07/25.
//

import Foundation

final class SettingsViewModel {
    
    // MARK: - View Bindings
    
    var onLogoutSuccess: (() -> Void)?
    
    // MARK: - Private Properties
    
    private var rawItems: [SettingsModel] {
        [
            SettingsModel(type: .appVersion, title: "Version", detail: appVersion),
            SettingsModel(type: .privacyPolicy,title: "Privacy Policy", detail: nil)
        ]
    }
    private let logoutService = LogoutService()
    
    // MARK: - Computed Properties
    
    var appVersion: String {
        return Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "N/A"
    }
    
    var cellViewModels: [SettingsCellViewModel] {
        rawItems.map { SettingsCellViewModel(model: $0) }
    }
    
    let privacyURL = URL(string: "https://www.accenture.com/br-pt/support/privacy-policy")
    // MARK: - Public Methods
    
    func logout() {
        logoutService.logout { [weak self] success in
            if success {
                self?.onLogoutSuccess?()
            }
        }
    }}
