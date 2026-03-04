//
//  NotifcationsViewController.swift
//  PrimeCareHR
//
//  Created by Khabber on 29/05/2022.
//

import UIKit

class NotifcationsViewController: UIViewController {
    var userObjectL:UserLoginResponse?
    @IBOutlet weak var notifcationsTableViewList: UITableView!

    var modelNotifcations:BigNotifcstions?
    override func viewDidLoad() {
        super.viewDidLoad()

        self.navigationController?.navigationBar.isHidden = false
        setupUI()
     
    }

    
    func getData() {
        showIndicator()
        let url =  "\(AuthUrl.instance.AlertMangmentController())?BRANCH_ID=\( userObjectL?.defaultbranch ?? "")&USER_ID=\(userObjectL?.customUsername ?? "")"
        print(url)
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: BigNotifcstions.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! BigNotifcstions
                self.modelNotifcations = model
                
                self.notifcationsTableViewList.reloadData()

                break
            case .error:
                break
            }
        }
    }

    

}
// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let welcome = try? newJSONDecoder().decode(Welcome.self, from: jsonData)

import Foundation

// MARK: - Welcome
struct BigNotifcstions: Codable {
    let root: RootNotifcstion?

    enum CodingKeys: String, CodingKey {
        case root = "Root"
    }
}

// MARK: - Root
struct RootNotifcstion: Codable {
    let decisionList: DecisionList?
    let alertsCounts: AlertsCounts?
    let alertsStp: AlertsStp?

    enum CodingKeys: String, CodingKey {
        case decisionList = "DECISION_LIST"
        case alertsCounts = "ALERTS_COUNTS"
        case alertsStp = "ALERTS_STP"
    }
}

// MARK: - AlertsCounts
struct AlertsCounts: Codable {
    let alertsCountsRow: [AlertsCountsRow]?

    enum CodingKeys: String, CodingKey {
        case alertsCountsRow = "ALERTS_COUNTS_ROW"
    }
}

// MARK: - AlertsCountsRow
struct AlertsCountsRow: Codable {
    let maxDate, alertDescEn, alertID, alertType: String?
    let alertDescAr, countUnread, countUndescion, countAll: String?

    enum CodingKeys: String, CodingKey {
        case maxDate = "MAX_DATE"
        case alertDescEn = "ALERT_DESC_EN"
        case alertID = "ALERT_ID"
        case alertType = "ALERT_TYPE"
        case alertDescAr = "ALERT_DESC_AR"
        case countUnread = "COUNT_UNREAD"
        case countUndescion = "COUNT_UNDESCION"
        case countAll = "COUNT_ALL"
    }
}

// MARK: - AlertsStp
struct AlertsStp: Codable {
    let alertsStpRow: [Row]

    enum CodingKeys: String, CodingKey {
        case alertsStpRow = "ALERTS_STP_ROW"
    }
}



// MARK: - DecisionList
struct DecisionList: Codable {
    let decisionListRow: [Row]

    enum CodingKeys: String, CodingKey {
        case decisionListRow = "DECISION_LIST_ROW"
    }
}
