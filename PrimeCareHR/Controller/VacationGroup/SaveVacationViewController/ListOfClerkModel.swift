//
//  ListOfClerkModel.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/5/21.
//

import Foundation
import Foundation

// MARK: - Welcome
struct ListOfClerkModel: Codable {
    var root: ClerkRoot?

    enum CodingKeys: String, CodingKey {
        case root = "Root"
    }
    
    init() {
        root = ClerkRoot()
    }
}

// MARK: - Root
struct ClerkRoot: Codable {
    var employees: Employees?

    enum CodingKeys: String, CodingKey {
        case employees = "EMPLOYEES"
    }
    
    init() {
        employees = Employees()
    }
}

// MARK: - Employees
struct Employees: Codable {
    var employeesRow: [EmployeesRow]

    enum CodingKeys: String, CodingKey {
        case employeesRow = "EMPLOYEES_ROW"
    }
    
    init() {
        employeesRow = [EmployeesRow]()
    }
}

// MARK: - EmployeesRow
struct EmployeesRow: Codable {
    let id: String?
    let rowNum, otherFilter: String?
    let unitID: String?
    let displayNameEn, displayNameAr, nameAr: String?
    let securityLevel: String?
    let pagesCount, customID: String?
    let unitArName: String?
    let filterColumn: String?
    let unitEnName: String?
    let nameEn: String?

    enum CodingKeys: String, CodingKey {
        case id = "ID"
        case rowNum = "ROW_NUM"
        case otherFilter = "OTHER_FILTER"
        case unitID = "UNIT_ID"
        case displayNameEn = "DISPLAY_NAME_EN"
        case displayNameAr = "DISPLAY_NAME_AR"
        case nameAr = "NAME_AR"
        case securityLevel = "SECURITY_LEVEL"
        case pagesCount = "PAGES_COUNT"
        case customID = "CUSTOM_ID"
        case unitArName = "UNIT_AR_NAME"
        case filterColumn = "FILTER_COLUMN"
        case unitEnName = "UNIT_EN_NAME"
        case nameEn = "NAME_EN"
    }
}
