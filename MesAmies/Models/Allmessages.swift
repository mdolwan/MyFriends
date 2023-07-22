//
//  AllLastMessages.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 21/07/2023.
//

import Foundation

// MARK: - Allmessage
struct Allmessage: Codable {
    // let id : String
    let  name, fromID, toID: String
    let text, time: String
    enum CodingKeys: String, CodingKey {
        //case id
        case name = "Name"
        case fromID = "FromId"
        case toID = "ToId"
        case text = "Text"
        case time = "Time"
    }
}

typealias Allmessages = [Allmessage]
