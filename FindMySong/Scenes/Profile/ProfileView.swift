//
//  ProfileViewController.swift
//  FindMySong
//
//  Created by henrique.cisi on 30/07/25.
//

import SwiftUI

struct ProfileView: View {
    
    @StateObject var viewModel = ProfileViewModel()
    
    var body: some View {
        Group {
            if viewModel.isLoading {
                VStack {
                        Spacer()
                        HStack(spacing: 12) {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .gray))
                                .scaleEffect(1.2)
                            Text("Loading profile...")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemBackground))
            }
            else {
                ScrollView {
                    VStack(alignment: .leading,){
                        ProfileHeaderSection(profile: viewModel.profile)
                        FavoriteSongsSection(trackList: viewModel.favoriteTracks)
                        FavoriteBandsSection(artistList: viewModel.favoriteArtists)
                    }
                    .padding()
                    .background(Color.white)
                }
                .padding(.horizontal, 16)
                SpotifyButton()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Profile")
                        .font(.headline)
                        .bold()
                }
            }
            .toolbarBackground(Color.white, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .task {
                await viewModel.loadAllData()
            }
    }
}

