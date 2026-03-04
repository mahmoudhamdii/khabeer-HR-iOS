//
//  Category.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/10/21.
//

import Foundation
import UIKit
// MARK: - Welcome
struct CategoryBigModel: Codable {
    let category: [Category]?
    let group: [Group]?
    let blob: [BLOB]?
    let baseURL: String?

    enum CodingKeys: String, CodingKey {
        case category = "CATEGORY"
        case group = "GROUP"
        case blob = "BLOB"
        case baseURL = "BaseUrl"
    }
}

// MARK: - Category
struct Category: Codable {
    let nameEn, id: String
    let countCategories: String?
    let nameAr, groupID: String

    enum CodingKeys: String, CodingKey {
        case nameEn = "NAME_EN"
        case id = "ID"
        case countCategories = "COUNT_CATEGORIES"
        case nameAr = "NAME_AR"
        case groupID = "GROUP_ID"
    }
}

// MARK: - Group
struct Group: Codable {
    let countGroups: String?
    let id, nameAr, nameEn: String

    enum CodingKeys: String, CodingKey {
        case countGroups = "COUNT_GROUPS"
        case id = "ID"
        case nameAr = "NAME_AR"
        case nameEn = "NAME_EN"
    }
}
struct BLOB: Codable {
    let descAr, masterDescAr: String?
    let serial, dateEnter: String?
    let welcomeEXTENSION, masterDescEn: String?
    let ownerType: String?
    let notes: String?
    let serialBlob, catID, userEnter, ownerID: String?
    let blobType, objectID: String
    let blobPathTemp: String?
    let scanningFilingMethod: String
    let blobPath, descEn: String?
    let groupID: String?
    let typeUrl = true
    
    var bufferStatues = "1"

    enum CodingKeys: String, CodingKey {
        case descAr = "DESC_AR"
        case masterDescAr = "MASTER_DESC_AR"
        case serial = "SERIAL"
        case dateEnter = "DATE_ENTER"
        case welcomeEXTENSION = "EXTENSION"
        case masterDescEn = "MASTER_DESC_EN"
        case ownerType = "OWNER_TYPE"
        case notes = "NOTES"
        case serialBlob = "SERIAL_BLOB"
        case catID = "CAT_ID"
        case userEnter = "USER_ENTER"
        case ownerID = "OWNER_ID"
        case blobType = "BLOB_TYPE"
        case objectID = "OBJECT_ID"
        case blobPathTemp = "BLOB_PATH_TEMP"
        case scanningFilingMethod = "SCANNING_FILING_METHOD"
        case blobPath = "BLOB_PATH"
        case descEn = "DESC_EN"
        case groupID = "GROUP_ID"

    }
}


struct ArrayOfURLImage {
    var URL :URL?
    var Image:UIImage?
    var BolbObject:BLOB?
}


struct resonseOfSavedImages: Codable {
    let imageNames: [String]
    let imageFolder: String
}
