//
//  SettingsViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 29/07/25.
//

import Foundation

final class SettingsViewModel {
    
    //MARK: View Bind
    var onLogoutSuccess: (() -> Void)?
        
    private var rawItems: [SettingsModel] {
        [
            SettingsModel(type: .appVersion, title: "Version", detail: appVersion),
            SettingsModel(type: .privacyPolicy,title: "Privacy Policy", detail: nil)
        ]
    }
    private let logoutService = LogoutService()
    
    var appVersion: String {
        return Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "N/A"
    }
    
    let privacyURL = URL(string: "https://www.accenture.com/br-pt/support/privacy-policy")
    
    var cellViewModels: [SettingsCellViewModel] {
        rawItems.map { SettingsCellViewModel(model: $0) }
    }
    
    func logout() {
        logoutService.logout { [weak self] success in
            if success {
                self?.onLogoutSuccess?()
            }
        }
    }}
