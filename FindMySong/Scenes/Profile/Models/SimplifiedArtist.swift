//
//  SimplifiedArtist.swift
//  FindMySong
//
//  Created by henrique.cisi on 30/07/25.
//

struct SimplifiedArtist: Codable {
    let externalUrls: ExternalUrls
    let href: String
    let id: String
    let name: String
    let type: String
    let uri: String

    enum CodingKeys: String, CodingKey {
        case externalUrls = "external_urls"
        case href, id, name, type, uri
    }
}
