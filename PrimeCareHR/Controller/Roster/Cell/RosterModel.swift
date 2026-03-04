//
//  RosterModel.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/3/21.
//

import Foundation

// MARK: - Welcome
struct RosterModel: Codable {
    let months: [Month]
    let roster: [Roster]

    enum CodingKeys: String, CodingKey {
        case months = "Months"
        case roster = "ROSTER"
    }
}

// MARK: - Month
struct Month: Codable {
    let daynoNameEn, daynoNameAr, dayno, attendDay: String?

    enum CodingKeys: String, CodingKey {
        case daynoNameEn = "DAYNO_NAME_EN"
        case daynoNameAr = "DAYNO_NAME_AR"
        case dayno = "DAYNO"
        case attendDay = "ATTEND_DAY"
    }
}

// MARK: - Roster
struct Roster: Codable {
    let closed: String?
    let attmethodoendesc :String?
    let attmethodcolor: String?
    let attmethodalias, dayNo, attendMethod, serial: String?

    enum CodingKeys: String, CodingKey {
        case closed = "CLOSED"
        case attmethodalias = "ATTMETHODALIAS"
        case attmethodoendesc = "ATTMETHODOENDESC"

        case attmethodcolor = "ATTMETHODCOLOR"

        case dayNo = "DAY_NO"
        case attendMethod = "ATTEND_METHOD"
        case serial = "SERIAL"
    }
}
