//
//  HomeViewController.swift
//  FindMySong
//
//  Created by henrique.cisi on 24/07/25.
//

import UIKit
import SwiftUI

final class HomeViewController: UITabBarController {
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        
        setupTabs()
        setupTopBorder()
    }
    
    // MARK: - Setup Methods
    private func setupTabs() {
        let searchVC = SearchViewController()
        searchVC.tabBarItem = UITabBarItem(title: "Search", image: UIImage(systemName: "magnifyingglass"), tag: 0)
        
        let profileSwiftUIView = ProfileView()
        let profileVC = UIHostingController(rootView: profileSwiftUIView)
        profileVC.tabBarItem = UITabBarItem(title: "Profile", image: UIImage(systemName: "person"), tag: 1)
        
        let settingsVC = SettingsViewController()
        settingsVC.tabBarItem = UITabBarItem(title: "Settings", image: UIImage(systemName: "gear"), tag: 2)
        
        viewControllers = [
            UINavigationController(rootViewController: searchVC),
            UINavigationController(rootViewController: profileVC),
            UINavigationController(rootViewController: settingsVC)
        ]
    }
    
    private func setupTopBorder() {
        let topBorder = UIView()
        
        topBorder.translatesAutoresizingMaskIntoConstraints = false
        topBorder.backgroundColor = .systemGray2
        
        tabBar.addSubview(topBorder)
        
        NSLayoutConstraint.activate([
            topBorder.topAnchor.constraint(equalTo: tabBar.topAnchor),
            topBorder.leadingAnchor.constraint(equalTo: tabBar.leadingAnchor),
            topBorder.trailingAnchor.constraint(equalTo: tabBar.trailingAnchor),
            topBorder.heightAnchor.constraint(equalToConstant: 0.2)
        ])
        
    }
}
