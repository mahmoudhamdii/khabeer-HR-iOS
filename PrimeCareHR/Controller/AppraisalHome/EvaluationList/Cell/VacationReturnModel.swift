//
//  VacationReturnModel.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/21/21.
//

import Foundation
struct VacationReturnModel: Codable {
    let vacationstartdate, vacationenddate, requestNo, vacenname: String?
    let vacationperiod, vactypecode, vacarname: String?
    let ABSENT_NOTIFICATION :[Row]?

    enum CodingKeys: String, CodingKey {
        case vacationstartdate = "VACATIONSTARTDATE"
        case vacationenddate = "VACATIONENDDATE"
        case requestNo = "REQUEST_NO"
        case vacenname = "VACENNAME"
        case vacationperiod = "VACATIONPERIOD"
        case vactypecode = "VACTYPECODE"
        case vacarname = "VACARNAME"
        case ABSENT_NOTIFICATION = "ABSENT_NOTIFICATION"

    }
}

struct imageClerk: Codable {
    let empPicClob: String?
    let filingMethodForPic, baseURL, empPicPath: String?

    enum CodingKeys: String, CodingKey {
        case empPicClob = "EMP_PIC_CLOB"
        case filingMethodForPic = "FILING_METHOD_FOR_PIC"
        case baseURL = "BaseURL"
        case empPicPath = "EMP_PIC_PATH"
    }
}


import Foundation

// MARK: - Welcome
struct VacationDetailsPeriodBigModel: Codable {
    let vacationDetails: [VacationDetails]?

    let vacPeriod: VacPeriod?
}

// MARK: - VacPeriod
struct VacPeriod: Codable {
    let vNoOfTakenDays, vRemain, vSickvacPeriod: String?

    enum CodingKeys: String, CodingKey {
        case vNoOfTakenDays = "V_NO_OF_TAKEN_DAYS"
        case vRemain = "V_REMAIN"
        case vSickvacPeriod = "V_SICKVAC_PERIOD"
    }
}

// MARK: - VacationDetails
struct VacationDetails: Codable {
    let numOfAllDays, sickvacDayFrom, sickvacDeductPers, sickvacDayTo: String?
    let numOfDays: String?

    enum CodingKeys: String, CodingKey {
        case numOfAllDays = "NUM_OF_ALL_DAYS"
        case sickvacDayFrom = "SICKVAC_DAY_FROM"
        case sickvacDeductPers = "SICKVAC_DEDUCT_PERS"
        case sickvacDayTo = "SICKVAC_DAY_TO"
        case numOfDays = "NUM_OF_DAYS"
    }
}
