//
//  SearchDetailsViewController.swift
//  FindMySong
//
//  Created by henrique.cisi on 28/07/25.
//

import UIKit

class SearchDetailsViewController: UIViewController {
    
    var viewModel: SearchDetailsViewModel!
    
    // MARK: - Computed Properties
    let spotifyLogo: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "spotify_logo"))
        
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        return imageView
        
    }()
    
    let albumLogo: UIImageView = {
        let imageView = UIImageView()
        
        imageView.backgroundColor = .systemGray6
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.layer.cornerRadius = 5
        imageView.clipsToBounds = true
        
        return imageView
    }()
    
    let titleLabel: UILabel = {
        let label = UILabel()
        
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 32, weight: .regular)
        return label
    }()
    
    let subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15, weight: .light)
        
        return label
    }()
    
    let descriptionLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 15, weight: .bold)
        
        return label
    }()
    
    let openWithSpotifyButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Open on Spotify", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17)
        button.backgroundColor = UIColor(red: 0.12, green: 0.84, blue: 0.38, alpha: 1.0)
        button.tintColor = .white
        button.layer.cornerRadius = 25
        button.translatesAutoresizingMaskIntoConstraints = false
        
        return button
    }()
    
    // MARK: - Lyfecicle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        // MARK: Main Stack View Setup
        let mainStackView = UIStackView()
        mainStackView.axis = .vertical
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(mainStackView)
        
        
        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            mainStackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 32),
            mainStackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -32),
            mainStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        ])
        
        
        // MARK: Spotify Logo Container
        let logoContainer = UIView()
        logoContainer.translatesAutoresizingMaskIntoConstraints = false
        logoContainer.addSubview(spotifyLogo)
        
        NSLayoutConstraint.activate([
            spotifyLogo.leadingAnchor.constraint(equalTo: logoContainer.leadingAnchor),
            spotifyLogo.topAnchor.constraint(equalTo: logoContainer.topAnchor),
            spotifyLogo.bottomAnchor.constraint(equalTo: logoContainer.bottomAnchor),
            spotifyLogo.heightAnchor.constraint(equalToConstant: 34),
            spotifyLogo.widthAnchor.constraint(equalToConstant: 123)
        ])
        
        mainStackView.addArrangedSubview(logoContainer)
        
        mainStackView.setCustomSpacing(32, after: logoContainer)
        
        // MARK: Album Image
        mainStackView.addArrangedSubview(albumLogo)
        
        mainStackView.setCustomSpacing(32, after: albumLogo)
        
        // MARK: Text Container
        mainStackView.addArrangedSubview(titleLabel)
        
        mainStackView.setCustomSpacing(16, after: titleLabel)
        
        mainStackView.addArrangedSubview(subtitleLabel)
        
        mainStackView.setCustomSpacing(8, after: subtitleLabel)
        
        mainStackView.addArrangedSubview(descriptionLabel)
        
        mainStackView.setCustomSpacing(96, after: descriptionLabel)
        
        
        // MARK: Button
        mainStackView.addArrangedSubview(openWithSpotifyButton)
        
        NSLayoutConstraint.activate([
            openWithSpotifyButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        mainStackView.setCustomSpacing(32, after: openWithSpotifyButton)
        
        configureView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: false)
        navigationController?.applyDefaultNavigationBarAppearance()
    }
    
    // MARK: - Private Methods
    
    private func configureView() {
        titleLabel.text = viewModel.title
        
        subtitleLabel.attributedText = NSAttributedString(
            string: viewModel.subtitle,
            attributes: [.kern: 2]
        )
        
        descriptionLabel.attributedText = NSAttributedString(
            string: viewModel.description,
            attributes: [.kern: 2]
        )
        
        if let url = viewModel.imageURL {
            loadImage(from: url)
        }
        
        openWithSpotifyButton.addTarget(self, action: #selector(onOpenWithSpotifyButtonPressed), for: .touchUpInside)
    }
    
    @objc private func onOpenWithSpotifyButtonPressed() {
        if let url = viewModel.spotifyURL {
            UIApplication.shared.open(url)
        }
    }
    
    private func loadImage(from url: URL) {
        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            guard let data = data, error == nil,
                  let image = UIImage(data: data) else { return }
            
            DispatchQueue.main.async {
                self?.albumLogo.image = image
            }
        }.resume()
    }
}
