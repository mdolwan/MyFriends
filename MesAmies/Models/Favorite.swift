//
//  favorite.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 19/02/2023.
//
//   let favorite = try? JSONDecoder().decode(Favorite.self, from: jsonData)

import Foundation

// MARK: - Favorite
struct FavoriteElement: Codable {
    let result: String
    

}
typealias Favorite = [FavoriteElement]
