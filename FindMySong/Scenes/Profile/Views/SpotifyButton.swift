//
//  SpotifyButton.swift
//  FindMySong
//
//  Created by henrique.cisi on 31/07/25.
//

import SwiftUI

struct SpotifyButton: View {
    var body: some View {
            VStack {
                Link("See more on Spotify", destination: URL(string: "https://open.spotify.com/")!)
                    .font(.system(size: 17, weight: .regular))
                    .foregroundColor(Color(red: 30/255, green: 215/255, blue: 96/255, opacity: 1))
                    .padding(.top, 56)
                    .padding(.bottom, 32)
            }
            .frame(maxWidth: .infinity)
        }
}
