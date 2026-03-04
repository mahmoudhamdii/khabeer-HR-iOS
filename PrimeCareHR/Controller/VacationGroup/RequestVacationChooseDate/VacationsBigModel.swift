//
//  VacationsBigModel.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/4/21.
//

import Foundation

// MARK: - Welcome
struct VacationsBigModel: Codable {
    let root: Root

    enum CodingKeys: String, CodingKey {
        case root = "Root"
    }
}

// MARK: - Root
struct Root: Codable {
    let moriningEveningLis: MoriningEveningLis?
    let hrvacationrequest: String?
    let hrattendancetype: Hrattendancetype?
    let parms: Parms?
    let yeasNoList: YeasNoList?
    let empSickvac: EmpSickvac?
    let empContacts: EmpContacts?
//    let hrofecialvacations: Hrofecialvacations?
    let vSalaryWayToPay: VSalaryWayToPay?
    let V_LEAVE_LOCATATION: VLEAVE_LOCATATION?

    let sarfiat: Sarfiat?
    let vEmpPrvvac: VEmpPrvvac?
    let periodTypeList: PeriodTypeList?

    enum CodingKeys: String, CodingKey {
        case moriningEveningLis = "MORINING_EVENING_LIS"
        case hrvacationrequest = "HRVACATIONREQUEST"
        case hrattendancetype = "HRATTENDANCETYPE"
        case parms = "PARMS"
        case yeasNoList = "YEAS_NO_LIST"
        case empSickvac = "EMP_SICKVAC"
        case empContacts = "EMP_CONTACTS"
//        case hrofecialvacations = "HROFECIALVACATIONS"
        case vSalaryWayToPay = "V_SALARY_WAY_TO_PAY"
        case sarfiat = "SARFIAT"
        case vEmpPrvvac = "V_EMP_PRVVAC"
        case periodTypeList = "PERIOD_TYPE_LIST"
        case V_LEAVE_LOCATATION = "V_LEAVE_LOCATATION"

    }
}

// MARK: - EmpContacts
struct EmpContacts: Codable {
    let empContactsRow: EmpContactsRow

    enum CodingKeys: String, CodingKey {
        case empContactsRow = "EMP_CONTACTS_ROW"
    }
}

// MARK: - EmpContactsRow
struct EmpContactsRow: Codable {
    let employeeTelephone, empDataEn, sickvacFromDate, jobnameAr: String?
    let jobnameEn, employeeAddress: String?
    let emplymentDate: String?
    let sickvacToDate, degreenameEn, customID, firstHiringDate: String?
    let contractstdate, degreenameAr, empDataAr: String?

    enum CodingKeys: String, CodingKey {
        case employeeTelephone = "EMPLOYEE_TELEPHONE"
        case empDataEn = "EMP_DATA_EN"
        case sickvacFromDate = "SICKVAC_FROM_DATE"
        case jobnameAr = "JOBNAME_AR"
        case jobnameEn = "JOBNAME_EN"
        case employeeAddress = "EMPLOYEE_ADDRESS"
        case emplymentDate = "EMPLYMENT_DATE"
        case sickvacToDate = "SICKVAC_TO_DATE"
        case degreenameEn = "DEGREENAME_EN"
        case customID = "CUSTOM_ID"
        case firstHiringDate = "FIRST_HIRING_DATE"
        case contractstdate = "CONTRACTSTDATE"
        case degreenameAr = "DEGREENAME_AR"
        case empDataAr = "EMP_DATA_AR"
    }
}

// MARK: - EmpSickvac
struct EmpSickvac: Codable {
    let empSickvacRow: EmpSickvacRow

    enum CodingKeys: String, CodingKey {
        case empSickvacRow = "EMP_SICKVAC_ROW"
    }
}

// MARK: - EmpSickvacRow
struct EmpSickvacRow: Codable {
    let sickVacCount: String

    enum CodingKeys: String, CodingKey {
        case sickVacCount = "SICK_VAC_COUNT"
    }
}

// MARK: - Hrattendancetype
struct Hrattendancetype: Codable {
    let hrattendancetypeRow: [HrattendancetypeRow]

    enum CodingKeys: String, CodingKey {
        case hrattendancetypeRow = "HRATTENDANCETYPE_ROW"
    }
}

// MARK: - HrattendancetypeRow
struct HrattendancetypeRow: Codable {
    let id: String
    let deductionPercent: String?
    let displayNameAr, nameAr, hasBalance, hasBalance1: String?
    let nameEn, filterColumn, displayNameEn: String?
    let PAY_IN_ADVANCE_OPT :String?

    enum CodingKeys: String, CodingKey {
        case id = "ID"
        case deductionPercent = "DEDUCTION_PERCENT"
        case displayNameAr = "DISPLAY_NAME_AR"
        case nameAr = "NAME_AR"
        case hasBalance = "HAS_BALANCE"
        case hasBalance1 = "HAS_BALANCE1"
        case nameEn = "NAME_EN"
        case filterColumn = "FILTER_COLUMN"
        case displayNameEn = "DISPLAY_NAME_EN"
        case PAY_IN_ADVANCE_OPT = "PAY_IN_ADVANCE_OPT"

        
        
    }
}

// MARK: - Hrofecialvacations
struct Hrofecialvacations: Codable {
    let hrofecialvacationsRow: HrofecialvacationsRow?

    enum CodingKeys: String, CodingKey {
        case hrofecialvacationsRow = "HROFECIALVACATIONS_ROW"
    }
}

// MARK: - HrofecialvacationsRow
struct HrofecialvacationsRow: Codable {
    let id, vacstartdate, nameEn, nameAr: String?
    let vocenddate: String?

    enum CodingKeys: String, CodingKey {
        case id = "ID"
        case vacstartdate = "VACSTARTDATE"
        case nameEn = "NAME_EN"
        case nameAr = "NAME_AR"
        case vocenddate = "VOCENDDATE"
    }
}

// MARK: - MoriningEveningLis
struct MoriningEveningLis: Codable {
    let moriningEveningLisRow: [Row]

    enum CodingKeys: String, CodingKey {
        case moriningEveningLisRow = "MORINING_EVENING_LIS_ROW"
    }
}

// MARK: - Row
struct Row: Codable {
    let id, nameAr, nameEn: String?

    enum CodingKeys: String, CodingKey {
        case id = "ID"
        case nameAr = "NAME_AR"
        case nameEn = "NAME_EN"
    }
}

// MARK: - Parms
struct Parms: Codable {
    let parmsRow: ParmsRow

    enum CodingKeys: String, CodingKey {
        case parmsRow = "PARMS_ROW"
    }
}

// MARK: - ParmsRow
struct ParmsRow: Codable {
    let reqHafDayVac, sysdate, defaultPayroll: String?

    enum CodingKeys: String, CodingKey {
        case reqHafDayVac = "REQ_HAF_DAY_VAC"
        case sysdate = "SYSDATE"
        case defaultPayroll = "DEFAULT_PAYROLL"
    }
}

// MARK: - PeriodTypeList
struct PeriodTypeList: Codable {
    let periodTypeListRow: [Row]

    enum CodingKeys: String, CodingKey {
        case periodTypeListRow = "PERIOD_TYPE_LIST_ROW"
    }
}

// MARK: - Sarfiat
struct Sarfiat: Codable {
    let sarfiatRow: [SarfiatRow]

    enum CodingKeys: String, CodingKey {
        case sarfiatRow = "SARFIAT_ROW"
    }
}

// MARK: - SarfiatRow
struct SarfiatRow: Codable {
    let nameAr, displayNameAr, nameEn, displayNameEn: String
    let filterColumn, id: String

    enum CodingKeys: String, CodingKey {
        case nameAr = "NAME_AR"
        case displayNameAr = "DISPLAY_NAME_AR"
        case nameEn = "NAME_EN"
        case displayNameEn = "DISPLAY_NAME_EN"
        case filterColumn = "FILTER_COLUMN"
        case id = "ID"
    }
}

// MARK: - VEmpPrvvac



struct VEmpPrvvac: Codable {
    let vEmpPrvvacRow: VEmpPrvvacRow

    enum CodingKeys: String, CodingKey {
        case vEmpPrvvacRow = "V_EMP_PRVVAC_ROW"
    }
}

// MARK: - VEmpPrvvacRow
struct VEmpPrvvacRow: Codable {
    let vTotalYearsBalance, vPrevYearBalance: String

    enum CodingKeys: String, CodingKey {
        case vTotalYearsBalance = "V_TOTAL_YEARS_BALANCE"
        case vPrevYearBalance = "V_PREV_YEAR_BALANCE"
    }
}

// MARK: - VSalaryWayToPay
struct VSalaryWayToPay: Codable {
    let vSalaryWayToPayRow: [Row]

    enum CodingKeys: String, CodingKey {
        case vSalaryWayToPayRow = "V_SALARY_WAY_TO_PAY_ROW"
    }
}

struct VLEAVE_LOCATATION: Codable {
    let V_LEAVE_LOCATATION_ROW: [Row]

    enum CodingKeys: String, CodingKey {
        case V_LEAVE_LOCATATION_ROW = "V_LEAVE_LOCATATION_ROW"
    }
}



// MARK: - YeasNoList
struct YeasNoList: Codable {
    let yeasNoListRow: [Row]

    enum CodingKeys: String, CodingKey {
        case yeasNoListRow = "YEAS_NO_LIST_ROW"
    }
}
