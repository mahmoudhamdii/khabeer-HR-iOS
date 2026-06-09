//
//  LoginVC.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/23/21.
//

import UIKit
import NVActivityIndicatorView
import MOLH

class LoginVC: UIViewController {
    
    @IBOutlet weak var lblSign: UILabel!{
        didSet {
            let txt = "signin".localize
            lblSign.title(txt)
            lblSign.setBoldFont(.s18)
        }
    }
    @IBOutlet weak var lblFrom: UILabel! {
        didSet {
            let txt = "loginFrom".localize
            lblFrom.title(txt)
            lblFrom.setBoldFont(.s18)
        }
    }
    @IBOutlet weak var password: UITextField! {
        didSet {
            let place = "password".localize
            password.placeHolder(place)
            password.setLTR()
            password.setBoldFont(.s18)
        }
    }
    @IBOutlet weak var userText: UITextField!{
        didSet {
            let place = "username".localize
            userText.placeHolder(place)
            userText.setLTR()
            userText.setBoldFont(.s18)
        }
    }
    @IBOutlet weak var signUpView: RoundUIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        userText.text = UserDefaults.standard.getUserID()
        password.text = UserDefaults.standard.getPassword()
        #if DEBUG
//        userText.text = "Khabeer"
//        password.text = "920250270"
        userText.text = "475"
        password.text = "123456"
        #endif
    }
    
    override func viewWillAppear(_ animated: Bool) {
        setupUI()
    }
    
    func setupUI()  {
        signUpView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openFireWall)))
        self.navigationController?.navigationBar.isHidden = true
    }

    @objc func login(_ param:[String:Any]) {
        showIndicator(true)
        AppConnectionsHandler.post(url: AuthUrl.instance.getLogin(), params: param, headers: nil, type: UserLoginResponse.self) {(status, model, error) in
            self.showIndicator(false)
            switch status {
            case.sucess:
                let model = model as? UserLoginResponse
                if model?.Success == "1" {
                    UserDefaults.standard.setUser(model)
                    self.navigationController?.pushViewController(HomeViewController(), animated: true)
                } else {
                    OPEN_HINT_POPUP(container: self, message: model?.getName() ?? "")
                }
                UserDefaults.standard.setUserID(self.userText.text ?? "")
                UserDefaults.standard.setPassword(self.password.text ?? "")
                break
            case .error:
                OPEN_HINT_POPUP(container: self, message: error ?? "")
                break
            }
        }

    }
    
  @objc func openFireWall() {
        guard let email = userText.text, let password1 = password.text,
          !email.isEmpty, !password1.isEmpty else {
            OPEN_HINT_POPUP(container: self, message: "emptyField".localize)
            return
        }
      showIndicator(true)
      var id = UIDevice.current.identifierForVendor?.uuidString ?? ""
      #if DEBUG
      id = "EAAE238C-373B-46F9-815D-0BC73F2389B3"
      #else
      id = UIDevice.current.identifierForVendor?.uuidString ?? ""
      #endif
      let params = ["USER_ID": userText.text ?? "", "USERPASSWORD": password.text ?? "","USER_MOBILE_UNIQUE_KEY":id]
        login(params)
        
    }
    
    @IBAction func showPassword(_ sender: Any) {
        password.isSecureTextEntry = !password.isSecureTextEntry
    }
    
}

struct UserLoginResponse: Codable {
    let empArName, modifyPatBloodGroup, empEmailAddress, defaultlanguage: String?
    let empid, scanTechID, restrictedLink, customUsername: String?
    let cashier, defaultgroup, masterBranch, scanningFilingMethod: String?
    let oracledate, mainScreenView, multibranch, unlimeteduser: String?
    let hospEnName, hasBranchesOrGroups, defaultbranch, hospArName: String?
    let doctorJobType, officerIntegration, exportReportsAuthority, defaultpage: String?
    
    let Success:String?
    let name, officerHospitalCode, dispenceOnClosedOperation, empEnName: String?
    let scanningStoragePath: String?
    let NAME_EN:String?
    let NAME_AR:String?

    func getName() -> String {
        LanguageManager.isArabic() ? NAME_AR ?? "" : NAME_EN ?? ""
    }
    func getEmpName() -> String {
        LanguageManager.isArabic() ? empArName ?? "" : empEnName ?? ""
    }
    
    enum CodingKeys: String, CodingKey {
        case empArName = "EMP_AR_NAME"
        case Success = "Success"
        case modifyPatBloodGroup = "MODIFY_PAT_BLOOD_GROUP"
        case empEmailAddress = "EMP_EMAIL_ADDRESS"
        case defaultlanguage = "DEFAULTLANGUAGE"
        case empid = "EMPID"
        case scanTechID = "SCAN_TECH_ID"
        case restrictedLink = "RESTRICTED_LINK"
        case customUsername = "CUSTOM_USERNAME"
        case cashier = "CASHIER"
        case defaultgroup = "DEFAULTGROUP"
        case masterBranch = "MASTER_BRANCH"
        case scanningFilingMethod = "SCANNING_FILING_METHOD"
        case oracledate = "ORACLEDATE"
        case mainScreenView = "MAIN_SCREEN_VIEW"
        case multibranch = "MULTIBRANCH"
        case unlimeteduser = "UNLIMETEDUSER"
        case hospEnName = "HOSP_EN_NAME"
        case hasBranchesOrGroups = "HAS_BRANCHES_OR_GROUPS"
        case defaultbranch = "DEFAULTBRANCH"
        case hospArName = "HOSP_AR_NAME"
        case doctorJobType = "DOCTOR_JOB_TYPE"
        case officerIntegration = "OFFICER_INTEGRATION"
        case exportReportsAuthority = "EXPORT_REPORTS_AUTHORITY"
        case defaultpage = "DEFAULTPAGE"
        case name = "NAME"
        case officerHospitalCode = "OFFICER_HOSPITAL_CODE"
        case dispenceOnClosedOperation = "DISPENCE_ON_CLOSED_OPERATION"
        case empEnName = "EMP_EN_NAME"
        case scanningStoragePath = "SCANNING_STORAGE_PATH"
        case NAME_EN = "NAME_EN"
        case NAME_AR = "NAME_AR"
    }
}


import Foundation

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let welcome = try? newJSONDecoder().decode(Welcome.self, from: jsonData)

import Foundation

// MARK: - Welcome
struct bigModelVacations: Codable {
    let root: RootVacations

    enum CodingKeys: String, CodingKey {
        case root = "Root"
    }
}

// MARK: - Root
struct RootVacations: Codable {
    let empContacts: EmpContactsVacations?
    let sickBalance: SickBalance?
    let transdate: Transdate?
    let sickvacationDetail, hrsickvacrequest: String?

    enum CodingKeys: String, CodingKey {
        case empContacts = "EMP_CONTACTS"
        case sickBalance = "SICK_BALANCE"
        case transdate = "TRANSDATE"
        case sickvacationDetail = "SICKVACATION_DETAIL"
        case hrsickvacrequest = "HRSICKVACREQUEST"
    }
}

// MARK: - EmpContacts
struct EmpContactsVacations: Codable {
    let empContactsRow: EmpContactsRowVacations?

    enum CodingKeys: String, CodingKey {
        case empContactsRow = "EMP_CONTACTS_ROW"
    }
}

// MARK: - EmpContactsRow
struct EmpContactsRowVacations: Codable {
    let emplymentDate: String?
    let customID, degreenameAr, divisionNameEn, empID: String?
    let degreenameEn, employeeTelephone, sectionNameEn: String?
    let employeeAddress: String?
    let jobnameAr, jobnameEn: String?
    let sickvacToDate: String?
    let divisionNameAr, empDataEn, empDataAr, sectionNameAr: String?
    let sectioncode, divisioncode, contractstdate: String?
    let sickvacFromDate: String?
    let firstHiringDate: String?

    enum CodingKeys: String, CodingKey {
        case emplymentDate = "EMPLYMENT_DATE"
        case customID = "CUSTOM_ID"
        case degreenameAr = "DEGREENAME_AR"
        case divisionNameEn = "DIVISION_NAME_EN"
        case empID = "EMP_ID"
        case degreenameEn = "DEGREENAME_EN"
        case employeeTelephone = "EMPLOYEE_TELEPHONE"
        case sectionNameEn = "SECTION_NAME_EN"
        case employeeAddress = "EMPLOYEE_ADDRESS"
        case jobnameAr = "JOBNAME_AR"
        case jobnameEn = "JOBNAME_EN"
        case sickvacToDate = "SICKVAC_TO_DATE"
        case divisionNameAr = "DIVISION_NAME_AR"
        case empDataEn = "EMP_DATA_EN"
        case empDataAr = "EMP_DATA_AR"
        case sectionNameAr = "SECTION_NAME_AR"
        case sectioncode = "SECTIONCODE"
        case divisioncode = "DIVISIONCODE"
        case contractstdate = "CONTRACTSTDATE"
        case sickvacFromDate = "SICKVAC_FROM_DATE"
        case firstHiringDate = "FIRST_HIRING_DATE"
    }
}

// MARK: - SickBalance
struct SickBalance: Codable {
    let sickBalanceRow: SickBalanceRow?

    enum CodingKeys: String, CodingKey {
        case sickBalanceRow = "SICK_BALANCE_ROW"
    }
}

// MARK: - SickBalanceRow
struct SickBalanceRow: Codable {
    let pTotalNoSickVacs, pRemain, noOfTakenDays: String?

    enum CodingKeys: String, CodingKey {
        case pTotalNoSickVacs = "P_TOTAL_NO_SICK_VACS"
        case pRemain = "P_REMAIN"
        case noOfTakenDays = "NO_OF_TAKEN_DAYS"
    }
}

// MARK: - Transdate
struct Transdate: Codable {
    let transdateRow: TransdateRow?

    enum CodingKeys: String, CodingKey {
        case transdateRow = "TRANSDATE_ROW"
    }
}

// MARK: - TransdateRow
struct TransdateRow: Codable {
    let sysdate: String?
    

    enum CodingKeys: String, CodingKey {
        case sysdate = "SYSDATE"
    }
}


