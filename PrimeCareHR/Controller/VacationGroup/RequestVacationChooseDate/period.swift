//
//  period.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/4/21.
//

import Foundation


//
struct vac_periodModel: Codable {
    let root: Root1?

    enum CodingKeys: String, CodingKey {
        case root = "Root"
    }
}

// MARK: - Root
struct Root1: Codable {
    let patientCounts: PatientCounts?
    let parms: Parms1?

    enum CodingKeys: String, CodingKey {
        case patientCounts = "PATIENT_COUNTS"
        case parms = "PARMS"
    }
}

// MARK: - Parms
struct Parms1: Codable {
    let parmsRow: ParmsRow1?

    enum CodingKeys: String, CodingKey {
        case parmsRow = "PARMS_ROW"
    }
}

// MARK: - ParmsRow
struct ParmsRow1: Codable {
    let netPeriod: String?

    enum CodingKeys: String, CodingKey {
        case netPeriod = "NET_PERIOD"
    }
}

// MARK: - PatientCounts
struct PatientCounts: Codable {
    let patientCountsRow: PatientCountsRow

    enum CodingKeys: String, CodingKey {
        case patientCountsRow = "PATIENT_COUNTS_ROW"
    }
}

// MARK: - PatientCountsRow
struct PatientCountsRow: Codable {
    let totalPatients, outpatientReservations, inpatientFollowup, operReservations: String?

    enum CodingKeys: String, CodingKey {
        case totalPatients = "TOTAL_PATIENTS"
        case outpatientReservations = "OUTPATIENT_RESERVATIONS"
        case inpatientFollowup = "INPATIENT_FOLLOWUP"
        case operReservations = "OPER_RESERVATIONS"
    }
}
