//
//  ProfileViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 30/07/25.
//
import SwiftUI
import os

@MainActor
final class ProfileViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var profile: UserProfile?
    @Published var favoriteTracks: [FavoriteTrack] = []
    @Published var favoriteArtists: [FavoriteArtist] = []
    
    @Published var isLoading: Bool = true
    
    // MARK: - Private Properties
    
    private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "FindMySong", category: "ProfileViewModel")
    
    // MARK: - Data Loading

    func loadAllData() async {
        isLoading = true
        do {
            defer {
                isLoading = false
            }
            guard let accessToken = KeyChainService.read(forKey: "accessToken") else {
                logger.error("Token not found on KeyChain")
                return
            }
            
            self.profile = try await SpotifyService.shared.fetchUserProfile(with: accessToken)
            self.favoriteTracks = try await SpotifyService.shared.fetchFavoriteTracks(with: accessToken)
            self.favoriteArtists = try await SpotifyService.shared.fetchFavoriteArtists(with: accessToken)
        }
        catch {
           logger.error("Failed to load profile data: \(error.localizedDescription)")
        }
    }
}
