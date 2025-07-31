//
//  FavoriteSongsSection.swift
//  FindMySong
//
//  Created by henrique.cisi on 31/07/25.
//

import SwiftUI

struct FavoriteSongsSection: View {
    // MARK: - Properties
    
    let trackList: [FavoriteTrack]
    
    // MARK: - Body
    
    var body: some View {
        VStack {
            Text("Favorite Songs")
                .font(.system(size: 32, weight: .bold))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 40)
            
            
            VStack(spacing: 0) {
                if trackList.isEmpty {
                    Text("You haven’t liked any songs yet.")
                        .font(.system(size: 16))
                        .foregroundColor(.gray)
                }
                else {
                    ForEach(trackList, id: \.id) { track in
                        let artistNames = track.artists.map { $0.name }.joined(separator: ", ")
                        
                        HStack(alignment: .center, spacing: 16) {
                            if let imageUrlString = track.album.images.first?.url,
                               let imageUrl = URL(string: imageUrlString) {
                                AsyncImage(url: imageUrl) { image in
                                    image.resizable()
                                        .aspectRatio(contentMode: .fill)
                                } placeholder: {
                                    Color.gray.opacity(0.3)
                                }
                                .frame(width: 50, height: 50)
                                .cornerRadius(6)
                            } else {
                                Color.gray.opacity(0.3)
                                    .frame(width: 50, height: 50)
                                    .cornerRadius(6)
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(track.name)
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundColor(.primary)
                                Text(artistNames)
                                    .font(.system(size: 15))
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                        }
                        .padding(.vertical, 8)
                        
                        Divider()
                    }
                }
                
            }
            .padding(.top, 8)
        }
    }
    
}
