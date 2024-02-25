//
//  AllMessages.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 31/05/2022.
//

import Foundation

// MARK: - GetMessage
struct GetMessage: Codable  {
    let messegeID, fromID, toID: String
    let time, message: String

    enum CodingKeys: String, CodingKey {
        case messegeID = "MessegeId"
        case fromID = "FromId"
        case toID = "ToId"
        case time = "Time"
        case message = "Message"
    }
}

typealias GetMessages = [GetMessage]

/*
 import Foundation

 // MARK: - Allmessage
 struct Allmessage: Codable {
     let id, name, fromID, toID: String
     let text, time: String

     enum CodingKeys: String, CodingKey {
         case id
         case name
         case fromID
         case toID
         case text
         case time
     }
 }

 typealias Allmessages = [Allmessage]
 */
