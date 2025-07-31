//
//  UserProfileModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 30/07/25.
//

import Foundation

struct UserProfileModel: Decodable {
    let displayName: String?
    let email: String?
    let externalUrls: ExternalUrls?
    let followers: Followers?
    let href: String?
    let id: String?
    let images: [SpotifyImage]?
    let product: String?
    let type: String?
    let uri: String?
    let country: String?

    enum CodingKeys: String, CodingKey {
        case displayName = "display_name"
        case email
        case externalUrls = "external_urls"
        case followers
        case href
        case id
        case images
        case product
        case type
        case uri
        case country
    }
}
