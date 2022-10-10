//
//  uploadPhoto.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 06/10/2022.
//


import Foundation

// MARK: - UploadPhotoElement
struct UploadPhotoElement: Codable {
    let message, status, userID: String

    enum CodingKeys: String, CodingKey {
        case message = "Message"
        case status = "Status"
        case userID = "userId"
    }
}

typealias UploadPhoto = [UploadPhotoElement]
