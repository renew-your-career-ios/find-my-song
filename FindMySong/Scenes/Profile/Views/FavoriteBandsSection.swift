//
//  FavoriteBandsSection.swift
//  FindMySong
//
//  Created by henrique.cisi on 31/07/25.
//

import SwiftUI
struct FavoriteBandsSection: View {
    // MARK: - Properties
    
    let artistList: [FavoriteArtist]
    
    // MARK: - Body
    
    var body: some View {
        VStack {
            Text("Favorite Bands")
                .font(.system(size: 32, weight: .bold))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 40)
            
            VStack(spacing: 0) {
                if artistList.isEmpty {
                    Text("You haven’t followed any artists yet.")
                        .font(.system(size: 16))
                        .foregroundColor(.gray)
                }
                else {
                    ForEach(artistList, id: \.id) { artist in
                        HStack(alignment: .center, spacing: 16) {
                            
                            if let imageUrlString = artist.images.first?.url,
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
                                Text(artist.name)
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundColor(.primary)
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

