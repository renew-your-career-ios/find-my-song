//
//  SettingsCellViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 29/07/25.
//

struct SettingsCellViewModel {
    let type: SettingsItemType
    let title: String
    let detail: String?
    let showChevron: Bool
    
    init(model: SettingsModel) {
        self.type = model.type
        self.title = model.title
        self.detail = model.detail
        self.showChevron = (model.detail?.isEmpty ?? true)
    }
}
