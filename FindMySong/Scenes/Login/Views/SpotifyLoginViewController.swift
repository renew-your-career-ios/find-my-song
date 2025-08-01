//
//  SpotifyWebViewController.swift
//  FindMySong
//
//  Created by henrique.cisi on 05/06/25.
//

import UIKit
import WebKit

// MARK: - Delegate Protocol
protocol SpotifyLoginViewControllerDelegate: AnyObject {
    func spotifyLoginViewController(_ controller: SpotifyLoginViewController, didReceiveCode code: String)
}

class SpotifyLoginViewController: UIViewController, WKNavigationDelegate {
    
    // MARK: - Properties
    private var webView: WKWebView!
    private let viewModel = SpotifyLoginViewModel()
    
    weak var delegate: SpotifyLoginViewControllerDelegate?
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Login with Spotify"
        view.backgroundColor = .systemBackground
        
        webView = WKWebView(frame: .zero)
        webView.navigationDelegate = self
        webView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(webView)
        
        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        if let url = viewModel.authURL {
            webView.load(URLRequest(url: url))
        }
    }
    
    // MARK: - WKNavigationDelegate
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        
        guard let url = navigationAction.request.url else {
            decisionHandler(.allow)
            return
        }
        
        if let code = viewModel.handleRedirectURL(url) {
            delegate?.spotifyLoginViewController(self, didReceiveCode: code)
            dismiss(animated: true)
            decisionHandler(.cancel)
        }
        else {
            decisionHandler(.allow)
        }
    }
}
