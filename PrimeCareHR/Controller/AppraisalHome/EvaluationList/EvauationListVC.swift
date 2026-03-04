//
//  EvauationListVC.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/20/21.
//

import UIKit

class EvauationListVC: UIViewController {

    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var gotoEvalutionVC: RoundUIView!
    var userObjectL:UserLoginResponse?
    
    var evalutionNAme = ""
    var evalutionNAmenumber = ""
    var empID = ""

    
    var listOfEvalutionModelObject :evaluationsBigModel?

    override func viewDidLoad() {
        super.viewDidLoad()
        gotoEvalutionVC.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(goToEvalutionHome)))
        
        
        tableview.register(UINib(nibName: "ListOfEvalutionCell", bundle: nil), forCellReuseIdentifier: "ListOfEvalutionCell")
        tableview.delegate = self
        tableview.dataSource = self
        // Do any additional setup after loading the view.
        let defaults = UserDefaults.standard
        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                
                getData()

            }
        }

    }

    
    @objc func goToEvalutionHome()
    {
        let vc = personalEvaluationViewController()
        vc.evalutionNAmenumber  = self.evalutionNAmenumber
        self.navigationController?.pushViewController(vc, animated: true)
    }

//    http://192.168.1.33/MobileApi/api/Hr/get_rating_history?USER_ID=SULTAN&EMP_ID=8&TYPE=1&BRANCH_ID=1&EVALTORID_TYPE=1&PROCESS_ID=83017&OBJECT_ID=4019
    func getData() {
        showIndicator()
        let url =  "\(AuthUrl.instance.get_rating_history())?BRANCH_ID=\( userObjectL?.defaultbranch ?? "")&USER_ID=\(userObjectL?.customUsername ?? "")&TYPE=\(evalutionNAmenumber)&EVALTORID_TYPE=1&EMP_ID=\(evalutionNAmenumber)&PROCESS_ID=83017&OBJECT_ID=4019"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: evaluationsBigModel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! evaluationsBigModel
                
                self.listOfEvalutionModelObject = model
                
                
                
                let arrayOfNameEN =   self.listOfEvalutionModelObject?.workflow?.map{$0.nameEn}
                
                
              
                let filteredAdd = arrayOfNameEN?.filter { $0!.contains("Add") }

                if filteredAdd!.count > 0
                {
                    self.gotoEvalutionVC.isHidden = false
                }
                else
                {
                    self.gotoEvalutionVC.isHidden = true

                }
                
                
                
                self.tableview.reloadData()

                break
            case .error:
                break
            }
        }
    }
    

}
