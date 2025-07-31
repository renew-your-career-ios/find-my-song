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
                    ProgressView("Loading profile...")
                        .progressViewStyle(CircularProgressViewStyle())
                    Spacer()
                }
            }
            else {
                ScrollView {
                    VStack(alignment: .leading,){
                        ProfileHeaderSection(profile: viewModel.profile)
                        FavoriteSongsSection(trackList: viewModel.favoriteTracks)
                        FavoriteBandsSection(artistList: viewModel.favoriteArtists)
                        SpotifyButton()
                    }
                    .padding()
                    .background(Color.white)
                }
                .padding(.horizontal, 16)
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

