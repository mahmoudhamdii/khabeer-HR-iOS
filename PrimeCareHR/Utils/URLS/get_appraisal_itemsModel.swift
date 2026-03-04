//
//  File.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/28/21.
//

import Foundation

// MARK: - Welcome
struct get_appraisal_itemsModel: Codable {
    let dates: Dates
    let items: [Item]

    enum CodingKeys: String, CodingKey {
        case dates
        case items = "Items"
    }
}

// MARK: - Dates
struct Dates: Codable {
    let yearEvalStartDate, contractstdate, yearEvalEndDate, endDate: String?
    let evaluateOrNo: String

    enum CodingKeys: String, CodingKey {
        case yearEvalStartDate = "YEAR_EVAL_START_DATE"
        case contractstdate = "CONTRACTSTDATE"
        case yearEvalEndDate = "YEAR_EVAL_END_DATE"
        case endDate = "END_DATE"
        case evaluateOrNo = "EVALUATE_OR_NO"
    }
}

// MARK: - HritemvallistDetails
struct HritemvallistDetails: Codable {
    let hritemvallistDetailsRow: [Item]
    
    enum CodingKeys: String, CodingKey {
        case hritemvallistDetailsRow = "HRITEMVALLIST_DETAILS_ROW"
    }
    
    init() {
        hritemvallistDetailsRow = []
    }
}

// MARK: - Item
struct Item: Codable {
    let parentSer: String?
    let itemcode: String?
    let previewID: String?
    let subitemarname: String?
    let serialParent, itemweight: String?
    let branchid, serial: String?
    let sort: String?
    var hritemvallistDetails: HritemvallistDetails
    let subitemenname: String?
    let evalMethodCode: String?
    var itemDisplayDetails: ItemDisplayDetails?
    let percent: String?

    enum CodingKeys: String, CodingKey {
        case parentSer = "PARENT_SER"
        case itemcode = "ITEMCODE"
        case previewID = "PREVIEW_ID"
        case subitemarname = "SUBITEMARNAME"
        case serialParent = "SERIAL_PARENT"
        case itemweight = "ITEMWEIGHT"
        case branchid = "BRANCHID"
        case serial = "SERIAL"
        case sort = "SORT"
        case hritemvallistDetails = "HRITEMVALLIST_DETAILS"
        case subitemenname = "SUBITEMENNAME"
        case evalMethodCode = "EVAL_METHOD_CODE"
        case itemDisplayDetails = "ITEM_DISPLAY_DETAILS"
        case percent = "PERCENT"
    }
    
    init(from decoder: Decoder) throws {
        let value = try decoder.container(keyedBy: CodingKeys.self)
        hritemvallistDetails = HritemvallistDetails()
        if let singleAlert = try? value.decode(HritemvallistDetails.self, forKey: CodingKeys.hritemvallistDetails) {
            hritemvallistDetails = singleAlert
        }
        parentSer = try? value.decode(String.self, forKey: CodingKeys.parentSer)
        itemcode = try? value.decode(String.self, forKey: CodingKeys.itemcode)
        previewID = try? value.decode(String.self, forKey: CodingKeys.previewID)
        subitemarname = try? value.decode(String.self, forKey: CodingKeys.subitemarname)
        serialParent = try? value.decode(String.self, forKey: CodingKeys.serialParent)
        itemweight = try? value.decode(String.self, forKey: CodingKeys.itemweight)
        branchid = try? value.decode(String.self, forKey: CodingKeys.branchid)
        serial = try? value.decode(String.self, forKey: CodingKeys.serial)
        sort = try? value.decode(String.self, forKey: CodingKeys.sort)
        subitemenname = try? value.decode(String.self, forKey: CodingKeys.subitemenname)
        evalMethodCode = try? value.decode(String.self, forKey: CodingKeys.evalMethodCode)
        percent = try? value.decode(String.self, forKey: CodingKeys.percent)
        
        itemDisplayDetails = ItemDisplayDetails()
        if let singleAlert = try? value.decode(ItemDisplayDetails.self, forKey: CodingKeys.itemDisplayDetails) {
            itemDisplayDetails = singleAlert
        }
    }
}

// MARK: - ItemDisplayDetails
struct ItemDisplayDetails: Codable {
    let itemDisplayDetailsRow: [ItemDisplayDetailsRow]

    enum CodingKeys: String, CodingKey {
        case itemDisplayDetailsRow = "ITEM_DISPLAY_DETAILS_ROW"
    }
    
    init() {
        itemDisplayDetailsRow = []
    }
}

// MARK: - ItemDisplayDetailsRow
struct ItemDisplayDetailsRow: Codable {
    let nameAr, id, nameEn: String

    enum CodingKeys: String, CodingKey {
        case nameAr = "NAME_AR"
        case id = "ID"
        case nameEn = "NAME_EN"
    }
}

