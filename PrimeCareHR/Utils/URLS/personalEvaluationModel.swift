//
//  File.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/27/21.
//

import Foundation

// MARK: - Welcome
struct personalEvaluationModel: Codable {
    let appraisalcodes: [Appraisalcode]
    let appraisaltype: [Appraisaltype]

    enum CodingKeys: String, CodingKey {
        case appraisalcodes = "APPRAISALCODES"
        case appraisaltype = "APPRAISALTYPE"
    }
}

// MARK: - Appraisalcode
struct Appraisalcode: Codable {
    let nameAr, id, itemweight, displayNameAr: String?
    let itemtype: String?
    let previewType, appraisalPeriodType, nameEn, filterColumn: String?
    let displayNameEn: String?

    enum CodingKeys: String, CodingKey {
        case nameAr = "NAME_AR"
        case id = "ID"
        case itemweight = "ITEMWEIGHT"
        case displayNameAr = "DISPLAY_NAME_AR"
        case itemtype = "ITEMTYPE"
        case previewType = "PREVIEW_TYPE"
        case appraisalPeriodType = "APPRAISAL_PERIOD_TYPE"
        case nameEn = "NAME_EN"
        case filterColumn = "FILTER_COLUMN"
        case displayNameEn = "DISPLAY_NAME_EN"
    }
}

// MARK: - Appraisaltype
struct Appraisaltype: Codable {
    let nameAr, nameEn, id: String?

    enum CodingKeys: String, CodingKey {
        case nameAr = "NAME_AR"
        case nameEn = "NAME_EN"
        case id = "ID"
    }
}


struct WorkFlowModel: Codable {
    let root: [WorkFlowModelRoot]

    enum CodingKeys: String, CodingKey {
        case root = "Root"
    }
}

// MARK: - Root
struct WorkFlowModelRoot: Codable {
    let sheetid, color: String?
    let nameAr, processCategory: String?
    let daysCount, id, hasSheet: String?
    let shortNameEn: String?
    let processAppcode, processSort, generalSetup, mobileFlag: String?
    let shortNameAr: String?
    let objectID: String?
    let nameEn: String?
    let processMandatory, parentProcessInfoCode, processInfoCode, parentProcess: String?
    let processAppcodeVal: String?
    let processEnabled: String?
    let picName: String?

    enum CodingKeys: String, CodingKey {
        case sheetid = "SHEETID"
        case color = "COLOR"
        case nameAr = "NAME_AR"
        case processCategory = "PROCESS_CATEGORY"
        case daysCount = "DAYS_COUNT"
        case id = "ID"
        case hasSheet = "HAS_SHEET"
        case shortNameEn = "SHORT_NAME_EN"
        case processAppcode = "PROCESS_APPCODE"
        case processSort = "PROCESS_SORT"
        case generalSetup = "GENERAL_SETUP"
        case mobileFlag = "MOBILE_FLAG"
        case shortNameAr = "SHORT_NAME_AR"
        case objectID = "OBJECT_ID"
        case nameEn = "NAME_EN"
        case processMandatory = "PROCESS_MANDATORY"
        case parentProcessInfoCode = "PARENT_PROCESS_INFO_CODE"
        case processInfoCode = "PROCESS_INFO_CODE"
        case parentProcess = "PARENT_PROCESS"
        case processAppcodeVal = "PROCESS_APPCODE_VAL"
        case processEnabled = "PROCESS_ENABLED"
        case picName = "PIC_NAME"
    }
}
