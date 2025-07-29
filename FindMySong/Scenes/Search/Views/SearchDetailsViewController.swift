//
//  SearchDetailsViewController.swift
//  FindMySong
//
//  Created by henrique.cisi on 28/07/25.
//

import UIKit

class SearchDetailsViewController: UIViewController {
    
    var viewModel: SearchDetailsViewModel!
    
    // MARK: - UI Components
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
    
    // MARK: - viewDidLoad
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        //MARK: Main Stack View
        let mainStackView = UIStackView()
        mainStackView.axis = .vertical
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(mainStackView)
        
        
        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            mainStackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 32),
            mainStackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -32),
            mainStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
        ])
        
        
        //MARK: Spotify Logo
        let logoView = UIView()
        
        logoView.addSubview(spotifyLogo)
        
        NSLayoutConstraint.activate([
            spotifyLogo.leadingAnchor.constraint(equalTo: logoView.leadingAnchor),
            spotifyLogo.topAnchor.constraint(equalTo: logoView.topAnchor),
            spotifyLogo.bottomAnchor.constraint(equalTo: logoView.bottomAnchor),
            spotifyLogo.heightAnchor.constraint(equalToConstant: 34),
            spotifyLogo.widthAnchor.constraint(equalToConstant: 123)
        ])
        
        mainStackView.addArrangedSubview(logoView)
        
        //MARK: Album Image
        let albumView = UIView()
        
        albumView.addSubview(albumLogo)
        
        mainStackView.addArrangedSubview(albumView)
        
        NSLayoutConstraint.activate([
            albumLogo.topAnchor.constraint(equalTo: albumView.topAnchor, constant: 32),
            albumLogo.leadingAnchor.constraint(equalTo: albumView.leadingAnchor),
            albumLogo.trailingAnchor.constraint(equalTo: albumView.trailingAnchor),
            albumLogo.bottomAnchor.constraint(equalTo: albumView.bottomAnchor),
            albumLogo.heightAnchor.constraint(equalToConstant: 330)
        ])
        
        // MARK: - TextContainer
        let textContainer = UIView()
        textContainer.translatesAutoresizingMaskIntoConstraints = false
        
        textContainer.addSubview(titleLabel)
        textContainer.addSubview(subtitleLabel)
        textContainer.addSubview(descriptionLabel)
        
        
        NSLayoutConstraint.activate([
            
            titleLabel.topAnchor.constraint(equalTo: textContainer.topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: textContainer.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: textContainer.trailingAnchor),
            
            
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor),
            subtitleLabel.leadingAnchor.constraint(equalTo: textContainer.leadingAnchor),
            subtitleLabel.trailingAnchor.constraint(equalTo: textContainer.trailingAnchor),
            
            
            descriptionLabel.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: textContainer.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: textContainer.trailingAnchor),
            
            
            descriptionLabel.bottomAnchor.constraint(equalTo: textContainer.bottomAnchor, constant: -114)
        ])
        
        
        mainStackView.addArrangedSubview(textContainer)
        
        mainStackView.addArrangedSubview(openWithSpotifyButton)
        
        NSLayoutConstraint.activate([
            openWithSpotifyButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        configureView()
    }
    
    //MARK: viewWillAppear
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: false)
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .systemBackground
        
        appearance.shadowColor = UIColor.black.withAlphaComponent(0.2)
        
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
    }
    
    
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
