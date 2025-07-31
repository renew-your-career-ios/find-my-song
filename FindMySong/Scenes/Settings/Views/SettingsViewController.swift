//
//  SettingsViewController.swift
//  FindMySong
//
//  Created by henrique.cisi on 29/07/25.
//

import Foundation
import UIKit

final class SettingsViewController: UIViewController {
    // MARK: - Properties
    
    private let viewModel = SettingsViewModel()
    private var items: [SettingsCellViewModel] = []
    
    // MARK: - Computed Properties
    
    private let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.isHidden = true
        return tableView
    }()
    
    private let logoutButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Logout", for: .normal)
        button.backgroundColor = UIColor(red: 0.47, green: 0.47, blue: 0.50, alpha: 0.12)
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    //MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Settings"
        view.backgroundColor = .systemBackground
        
        // MARK: Main Stack View Setup
        let mainStackView = UIStackView()
        
        mainStackView.axis = .vertical
        mainStackView.alignment = .fill
        mainStackView.distribution = .equalSpacing
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(mainStackView)
        
        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            mainStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            mainStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
        //MARK: Spacer
        let spacerView = UIView()
        spacerView.translatesAutoresizingMaskIntoConstraints = false
        spacerView.heightAnchor.constraint(equalToConstant: 32).isActive = true
        
        mainStackView.addArrangedSubview(spacerView)
        
        //MARK: Table
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView.separatorStyle = .none
        
        mainStackView.addArrangedSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.leadingAnchor.constraint(equalTo: mainStackView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: mainStackView.trailingAnchor),
        ])
        
        //MARK: Logout Button
        view.addSubview(logoutButton)
        
        NSLayoutConstraint.activate([
            logoutButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            logoutButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            logoutButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -32),
            logoutButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        configureView()
        bindWithViewModel()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.applyDefaultNavigationBarAppearance()
    }
    
    // MARK: - Private Methods
    private func configureView() {
        items = viewModel.cellViewModels
        tableView.isHidden = false
        tableView.reloadData()
        
        logoutButton.addTarget(self, action: #selector(onLogoutPressed), for: .touchUpInside)
    }
    
    

    
    //MARK: - ViewModelBind
    func bindWithViewModel() {
        viewModel.onLogoutSuccess = { [weak self] in
            self?.navigateToLoginScreen()
        }
    }
    
    // MARK: - Actions
    @objc func onLogoutPressed(){
        viewModel.logout()
    }
    
    func navigateToLoginScreen() {
        let loginViewController = LoginViewController()
        
        let navController = UINavigationController(rootViewController: loginViewController)
        
        navController.setNavigationBarHidden(true, animated: false)

        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController = navController
            window.makeKeyAndVisible()
        }
    }
}

// MARK: - UITableViewDataSource

extension SettingsViewController:  UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let item = items[indexPath.row]
        
        let cell = UITableViewCell(style: .value1, reuseIdentifier: "Cell")
        
        
        cell.textLabel?.attributedText = NSAttributedString(
            string: item.title,
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular)]
        )
        
        if let detail = item.detail {
            cell.detailTextLabel?.text = detail
        }
        
        cell.accessoryType = item.showChevron ? .disclosureIndicator : .none
        
        return cell
    }
}

// MARK: - UITableViewDelegate

extension SettingsViewController:  UITableViewDelegate{
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let selectedItem = items[indexPath.row]
        
        switch selectedItem.type {
        case .privacyPolicy:
            if let url = viewModel.privacyURL {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
            
        default:
            break
        }
    }
}
