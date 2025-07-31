//
//  ProfileHeaderSection.swift
//  FindMySong
//
//  Created by henrique.cisi on 31/07/25.
//
import SwiftUI

struct ProfileHeaderSection: View {
    // MARK: - Properties
    
    let profile: UserProfile?
    
    // MARK: - Body
    var body: some View {
        HStack(alignment: .center) {
            if let imageUrlString = profile?.images?.first?.url,
               let imageUrl = URL(string: imageUrlString) {
                AsyncImage(url: imageUrl) { image in
                    image.resizable()
                        .scaledToFill()
                        .clipShape(Circle())
                } placeholder: {
                    Circle()
                        .fill(Color.gray.opacity(0.1))
                }
                .frame(width: 119, height: 119)
            } else {
                Circle()
                    .fill(Color.gray.opacity(0.1))
                    .frame(width: 119, height: 119)
                    .overlay(
                        Text(String(profile?.displayName?.first ?? "U" ).uppercased())
                            .font(.system(size: 64, weight: .bold))
                            .foregroundColor(.gray)
                    )
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(profile?.displayName ?? "User")
                    .font(.system(size: 32, weight: .bold))
                
                
                Text("\(profile?.followers?.total ?? 0)")
                    .font(.system(size: 16, weight: .semibold))
                + Text(" followers")
                    .font(.system(size: 16, weight: .regular))
                
                
                Text(profile?.product?.uppercased() ?? "FREE")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(Color(red: 60/255, green: 60/255, blue: 67/255, opacity: 0.6))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 4)
                    .background(Color(red: 242/255, green: 242/255, blue: 247/255, opacity: 1))
                    .cornerRadius(5)
                
            }.padding(.leading, 32)
        }
        .padding(.top, 16)
    }
}
