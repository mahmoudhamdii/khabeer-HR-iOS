//
//  NotifcationsDetailsViewController.swift
//  PrimeCareHR
//
//  Created by Khabber on 31/05/2022.
//

import UIKit

class NotifcationsDetailsViewController: UIViewController {
    
    @IBOutlet weak var notifcationsDEtailsTableViewList: UITableView!
    
    var userObjectL:UserLoginResponse?
    var alert_id = ""
    var alertFlag = ""
    var notifcationDetailsBigModel1:notifcationDetailsBigModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func getData() {
        showIndicator()
        let url = "\(AuthUrl.instance.GET_ALERTS_DETAILS())?BRANCH_ID=\(userObjectL?.defaultbranch ?? "")&USER_ID=\(userObjectL?.customUsername ?? "")&alert_id=\(alert_id)&alertFlag=\(alertFlag)&indexFrom=1&indexTo=30"
        print(url)
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: notifcationDetailsBigModel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! notifcationDetailsBigModel
                self.notifcationDetailsBigModel1 = model
                self.notifcationsDEtailsTableViewList.reloadData()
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
struct notifcationDetailsBigModel: Codable {
    let alertsResult: AlertsResult?

    enum CodingKeys: String, CodingKey {
        case alertsResult = "ALERTS_RESULT"
    }
}

// MARK: - AlertsResult
struct AlertsResult: Codable {
    var alertsResultRow: [AlertsResultRow]

    enum CodingKeys: String, CodingKey {
        case alertsResultRow = "ALERTS_RESULT_ROW"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        alertsResultRow = []
        if let singleAlert = try? values.decode(AlertsResultRow.self, forKey: CodingKeys.alertsResultRow) {
            alertsResultRow.append(singleAlert)
        } else if let multiVenue = try? values.decode([AlertsResultRow].self, forKey: CodingKeys.alertsResultRow) {
            alertsResultRow = multiVenue
        }
    }
}

// MARK: - AlertsResultRow
struct AlertsResultRow: Codable {
    let bodyAr, rowNum, decisionID, bodyEn: String?
    let pagesCount, decisionNameEn: String?
    let escalatedDate: String?
    let headerEn, transdate, alertURL: String?
    let decisiondate: String?
    let alertSerial: String?
    let decisionUserid: String?
    let readFlag: String?
    let escalated: String?
    let serial, lastuser, decisionNameAr, alertID: String?
    let headerAr, decision: String?
    let newTransdate: String?

    enum CodingKeys: String, CodingKey {
        case bodyAr = "BODY_AR"
        case rowNum = "ROW_NUM"
        case decisionID = "DECISION_ID"
        case bodyEn = "BODY_EN"
        case pagesCount = "PAGES_COUNT"
        case decisionNameEn = "DECISION_NAME_EN"
        case escalatedDate = "ESCALATED_DATE"
        case headerEn = "HEADER_EN"
        case transdate = "TRANSDATE"
        case alertURL = "ALERT_URL"
        case decisiondate = "DECISIONDATE"
        case alertSerial = "ALERT_SERIAL"
        case decisionUserid = "DECISION_USERID"
        case readFlag = "READ_FLAG"
        case escalated = "ESCALATED"
        case serial = "SERIAL"
        case lastuser = "LASTUSER"
        case decisionNameAr = "DECISION_NAME_AR"
        case alertID = "ALERT_ID"
        case headerAr = "HEADER_AR"
        case decision = "DECISION"
        case newTransdate = "NEW_TRANSDATE"
    }
}

