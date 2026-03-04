//
//  vacationModelList.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/4/21.
//

import Foundation

// MARK: - Welcome
struct vacationModelList: Codable {
    let vacations: [Vacation]
}

// MARK: - Vacation
struct Vacation: Codable {
    let vacNameAr, startVac, endVac: String?
    let notes: String?
    let vacPeriod, empID: String?
    let jobnameAr: String?
    let requestStatus: String?
    let vacNameEn: String?
    let customID: String?
    let empDataEn, jobnameEn, empDataAr: String?
    let vacID: String?

    enum CodingKeys: String, CodingKey {
        case vacNameAr = "VAC_NAME_AR"
        case startVac = "START_VAC"
        case endVac = "END_VAC"
        case notes = "NOTES"
        case vacPeriod = "VAC_PERIOD"
        case empID = "EMP_ID"
        case jobnameAr = "JOBNAME_AR"
        case requestStatus = "REQUEST_STATUS"
        case vacNameEn = "VAC_NAME_EN"
        case customID = "CUSTOM_ID"
        case empDataEn = "EMP_DATA_EN"
        case jobnameEn = "JOBNAME_EN"
        case empDataAr = "EMP_DATA_AR"
        case vacID = "VAC_ID"
    }
}
