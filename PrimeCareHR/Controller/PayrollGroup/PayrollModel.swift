//
//  PayrollModel.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/30/21.
//

import Foundation

// MARK: - Welcome
struct Payrollmodel: Codable {
    let date: String
    let employee: [Employee]
    var allowences: [Allowence]
    var deduction: [Allowence]

    enum CodingKeys: String, CodingKey {
        case date = "Date"
        case employee = "Employee"
        case allowences = "Allowences"
        case deduction = "Deduction"
    }
}


struct deductionObject: Codable {
    let salValue: String?
    let compDescAr, compDescEn: String?
    let empID, salCompType, salCompCode: String?

    enum CodingKeys: String, CodingKey {
        case salValue = "SAL_VALUE"
        case compDescAr = "COMP_DESC_AR"
        case compDescEn = "COMP_DESC_EN"
        case empID = "EMP_ID"
        case salCompType = "SAL_COMP_TYPE"
        case salCompCode = "SAL_COMP_CODE"
    }
}




// MARK: - Allowence
struct Allowence: Codable {
    let compDescAr: String?
    let empID, salCompType, salValue, salCompCode: String?
    let compDescEn: String?

    enum CodingKeys: String, CodingKey {
        case compDescAr = "COMP_DESC_AR"
        case empID = "EMP_ID"
        case salCompType = "SAL_COMP_TYPE"
        case salValue = "SAL_VALUE"
        case salCompCode = "SAL_COMP_CODE"
        case compDescEn = "COMP_DESC_EN"

    }
}

// MARK: - Employee
struct Employee: Codable {
    let bankEn, contractstdate: String?
    let monthCountDays: String?
    let compDescAAr: String?
    let salValueA, countAttend, salCompCodeD: String?
    let bankNameEn: String?
    let compDescDAr: String?
    let jobcode: String?
    let statusnameAr: String?
    let jobnameEn: String?
    let currsymbolAr, empGendur: String?
    let empID: String?
    let bankNameAr: String?
    let compDescDEn: String
    let employmentGroupsNameEn: String?
    let statusEn: String?
    let nosalVacEmpid, customID: String?
    let currsymbolEn: String?
    let salCompCodeA: String?
    let empDataAr: String?
    let nosalVacPeriod: String?
    let jobdegreeNameEn: String?
    let fractionnameEn: String
    let atmAccount: String?
    let compDescAEn: String?
    let salValueNet: String?
    let marStatusEn, secNameEn: String?
    let iban2, jobnameAr: String?
    let countVaction: String?
    let expensewayListNameEn: String?
    let salValueD: String?
    let iban1: String?
    let statusnameEn: String?
    let bankAr, nationalNumber: String?
    let marStatusAr, expensewayListNameAr: String?
    let jobdegreeNameAr, employmentGroupsNameAr: String?
    let statusAr, empDataEn, secNameAr, fractionnameAr: String?

    enum CodingKeys: String, CodingKey {
        case bankEn = "BANK_EN"
        case contractstdate = "CONTRACTSTDATE"
        case monthCountDays = "MONTH_COUNT_DAYS"
        case compDescAAr = "COMP_DESC_A_AR"
        case salValueA = "SAL_VALUE_A"
        case countAttend = "COUNT_ATTEND"
        case salCompCodeD = "SAL_COMP_CODE_D"
        case bankNameEn = "BANK_NAME_EN"
        case compDescDAr = "COMP_DESC_D_AR"
        case jobcode = "JOBCODE"
        case statusnameAr = "STATUSNAME_AR"
        case jobnameEn = "JOBNAME_EN"
        case currsymbolAr = "CURRSYMBOL_AR"
        case empGendur = "EMP_GENDUR"
        case empID = "EMP_ID"
        case bankNameAr = "BANK_NAME_AR"
        case compDescDEn = "COMP_DESC_D_EN"
        case employmentGroupsNameEn = "EMPLOYMENT_GROUPS_NAME_EN"
        case statusEn = "STATUS_EN"
        case nosalVacEmpid = "NOSAL_VAC_EMPID"
        case customID = "CUSTOM_ID"
        case currsymbolEn = "CURRSYMBOL_EN"
        case salCompCodeA = "SAL_COMP_CODE_A"
        case empDataAr = "EMP_DATA_AR"
        case nosalVacPeriod = "NOSAL_VAC_PERIOD"
        case jobdegreeNameEn = "JOBDEGREE_NAME_EN"
        case fractionnameEn = "FRACTIONNAME_EN"
        case atmAccount = "ATM_ACCOUNT"
        case compDescAEn = "COMP_DESC_A_EN"
        case salValueNet = "SAL_VALUE_NET"
        case marStatusEn = "MAR_STATUS_EN"
        case secNameEn = "SEC_NAME_EN"
        case iban2 = "IBAN2"
        case jobnameAr = "JOBNAME_AR"
        case countVaction = "COUNT_VACTION"
        case expensewayListNameEn = "EXPENSEWAY_LIST_NAME_EN"
        case salValueD = "SAL_VALUE_D"
        case iban1 = "IBAN1"
        case statusnameEn = "STATUSNAME_EN"
        case bankAr = "BANK_AR"
        case nationalNumber = "NATIONAL_NUMBER"
        case marStatusAr = "MAR_STATUS_AR"
        case expensewayListNameAr = "EXPENSEWAY_LIST_NAME_AR"
        case jobdegreeNameAr = "JOBDEGREE_NAME_AR"
        case employmentGroupsNameAr = "EMPLOYMENT_GROUPS_NAME_AR"
        case statusAr = "STATUS_AR"
        case empDataEn = "EMP_DATA_EN"
        case secNameAr = "SEC_NAME_AR"
        case fractionnameAr = "FRACTIONNAME_AR"
    }
}
