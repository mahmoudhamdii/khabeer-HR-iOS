//
//  Balance.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/4/21.
//

import Foundation
import Foundation

// MARK: - Welcome
struct balanceModel: Codable {
    let totalBalance, resetBalance, takenBalance: String?

    enum CodingKeys: String, CodingKey {
        case totalBalance = "TotalBalance"
        case resetBalance = "ResetBalance"
        case takenBalance = "TakenBalance"
    }
}

