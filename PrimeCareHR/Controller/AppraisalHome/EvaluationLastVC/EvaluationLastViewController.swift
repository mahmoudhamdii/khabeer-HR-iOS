//
//  EvaluationLastViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/27/21.
//

import UIKit

class EvaluationLastViewController: UIViewController {

    var arrayOfDicOptions = [[String:Any]]()
    var arrayOfOptions = [modelOfSAveOptions]()
    var evalutionNAmenumber = ""
    var savedObject = [String:Any]()
    var userObjectL:UserLoginResponse?
    var EVALMETHODCODE = ""
    var EVALSTARTDATE_STR_FORMATED = ""
    var EVALENDDATE_STR_FORMATED  = ""
    var TRANSDATE_STR_FORMATED  = ""
    let url = AuthUrl.instance.save_apprisal()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let defaults = UserDefaults.standard
        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
                userObjectL = loadedPerson
                for item in arrayOfOptions {
                    let g = ["BUFFER_STATUS": "1", "EMP_ID": userObjectL?.empid ?? "" , "ITEMCODE": item.ITEMCODE, "ITEMVAL": "3", "ITEMWEIGHT": item.ITEMWEIGHT ?? "", "SERIAL": item.SERIAL ?? ""]
                    self.arrayOfDicOptions.append(g)
                }
            }
        }
        let userDefaults = UserDefaults.standard
        // Read/Get Value
        let AppraisalViewControllermyString = userDefaults.string(forKey: "AppraisalViewController")
        let SaveObject = ["SI": ["BranchID": 1,
                                 "ComputerName": "android",
                                 "LanguageID": 1,
                                 "UserID": userObjectL?.customUsername ?? ""],
                          "SaveDetail": arrayOfDicOptions,
                          "SaveMaster": ["ADVERTISE_COURSE_ID": "0",
                                         "ADVICESORWARNING": "",
                                         "BAD_POINTS": "",
                                         "BRANCHID": userObjectL?.defaultbranch ?? "",
                                         "BUFFER_STATUS": "1",
                                         "EMP_ID": evalutionNAmenumber,
                                         "EMPLOYEECOMMENT": "",
                                         "EVALENDDATE": EVALENDDATE_STR_FORMATED,
                                         "EVALENDDATE_STR_FORMATED": EVALENDDATE_STR_FORMATED,
                                         "EVALMETHODCODE": EVALMETHODCODE,
                                         "EVALSTARTDATE": EVALSTARTDATE_STR_FORMATED,
                                         "EVALSTARTDATE_STR_FORMATED": EVALSTARTDATE_STR_FORMATED,
                                         "EVALSTATUS": "1",
                                         "EVALTYPE": "1",
                                         "EVALUATORCOMMENT": "",
                                         "EVALUATORID": userObjectL?.empid ?? "",
                                         "EVALUATORID_TYPE": 1,
                                         "EVALUATOR_TYPE": "1",
                                         "GOOD_POINTS": "",
                                         "JOBACHEIVEMENT": "",
                                         "TRAINING_ENDDATE_STR_FORMATED": "04-01-2021 00:00:00",
                                         "TRANSDATE_STR_FORMATED": TRANSDATE_STR_FORMATED,
                                         "USER_ID": userObjectL?.name ?? "",
                                         "WORKTEAMSKILL":""]] as [String : Any]
        savedObject = SaveObject
    }

    @IBAction func bookCliked(_ sender: Any) {
        AppConnectionsHandler.raw(url: url, params: savedObject , headers: GET_DEFAULT_HEADERS(), type: EvaluationSaveResponse.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as? EvaluationSaveResponse
                AppPopUpHandler.instance.showAlert(messageToDisplay: model?.message ?? "")
                if model?.code ?? "" == "1" {
                    if let nav = self.navigationController {
                        var index =  0
                        for (i, vc) in nav.viewControllers.enumerated() {
                            if vc is HomeViewController {
                                index = i
                            }
                        }
                        nav.popToViewController(nav.viewControllers[index], animated: true)
                    }
                }
                break
            case .error:
                let model = model as? EvaluationSaveResponse
                AppPopUpHandler.instance.showAlert(messageToDisplay: model?.message ?? "")
                break
            }
        }
    }
}
