//
//  Street.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 10/01/2023.
//

import Foundation

// MARK: - StreetElement
struct StreetElement: Codable {
    let id, street: String
   
}

typealias Street = [StreetElement]
