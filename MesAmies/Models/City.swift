//
//  City.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 11/01/2023.
//

import Foundation

// MARK: - CityElement
struct CityElement: Codable {
    let id, city: String
}

typealias City = [CityElement]
