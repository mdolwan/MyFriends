//
//  FavoriteAll.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 19/02/2023.
//

import Foundation

// MARK: - FavoriteAllElement
struct FavoriteAllElement: Codable {
    let result, hisID, username: String

    enum CodingKeys: String, CodingKey {
        case result
        case hisID = "hisId"
        case username = "Username"
    }
}

typealias FavoriteAll = [FavoriteAllElement]
