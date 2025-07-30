//
//  UINavigationController+Style.swift
//  FindMySong
//
//  Created by henrique.cisi on 29/07/25.
//

import UIKit

extension UINavigationController {
    func applyDefaultNavigationBarAppearance(
        backgroundColor: UIColor = .systemBackground,
        shadowColor: UIColor = UIColor.black.withAlphaComponent(0.2)
    ) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = backgroundColor
        appearance.shadowColor = shadowColor
        
        navigationBar.standardAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
    }
}
