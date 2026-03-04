//
//  AppraisalViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/24/21.
//

import UIKit

class AppraisalViewController: UIViewController {

    @IBOutlet weak var lblCollege: UILabel! {
        didSet {
            let text = LanguageManager.isArabic() ? "تقييم زميل":"COLLEAGUE EVALUATION"
            setLabels(text, label: lblCollege)
        }
    }
    @IBOutlet weak var lblDirect: UILabel! {
        didSet {
            let text = LanguageManager.isArabic() ? "تقييم رئيس مباشر":"DIRECT HEAD EVALUATION "
            setLabels(text, label: lblDirect)
        }
    }
    @IBOutlet weak var lblPeersonal: UILabel! {
        didSet {
            let text = LanguageManager.isArabic() ? "تقييم شخصي ":"PERSONAL EVALUATION"
            setLabels(text, label: lblPeersonal)
        }
    }
    @IBOutlet weak var PERSONALEVALUATION: RoundUIView!
    @IBOutlet weak var DirectHeadEvaluation: RoundUIView!
    @IBOutlet weak var ColleagueEvaluation: RoundUIView!
    var userObjectL:UserLoginResponse?


    override func viewDidLoad() {
        super.viewDidLoad()
        let defaults = UserDefaults.standard
        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
                userObjectL = loadedPerson
                getData()
            }
        }
        
        setupUI()
        // Do any additional setup after loading the view.
    }
    
    
    
    @objc func   openPERSONALEVALUATION()
    {
        
        let vc : EvauationListVC = EvauationListVC()
        vc.evalutionNAme = "PERSONAL EVALUATION"
        vc.evalutionNAmenumber = "1"
        let userDefaults = UserDefaults.standard

        // Write/Set Value
        userDefaults.set("1", forKey: "AppraisalViewController")

        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    
    @objc func   ColleagueEvaluationfunc()
    {
        
        let vc : ClerkListViewController = ClerkListViewController()
        vc.evalutionNAme = "COLLEAGUE EVALUATION"
        vc.evalutionNAmenumber = "3"
        let userDefaults = UserDefaults.standard
        vc.fromEvalutionHome = true

        userDefaults.set("3", forKey: "AppraisalViewController")
        

        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @objc func   Directfunc()
    {
        
        let vc : ClerkListViewController = ClerkListViewController()
        vc.evalutionNAme = "DIRECT HEAD EVALUATION"
        vc.evalutionNAmenumber = "2"
        
        vc.fromEvalutionHome = true
        let userDefaults = UserDefaults.standard

        // Write/Set Value
        userDefaults.set("2", forKey: "AppraisalViewController")

        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func setLabels(_ text:String,label:UILabel) {
        label.setCenter()
        label.setBoldFont(.s18)
        label.title(text)
    }

}


extension AppraisalViewController
{
    
    
    func setupUI()  {
        
        PERSONALEVALUATION.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openPERSONALEVALUATION)))
        ColleagueEvaluation.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(ColleagueEvaluationfunc)))
        DirectHeadEvaluation.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(Directfunc)))
        
        self.navigationController?.navigationBar.isHidden = false
//        DirectHeadEvaluation.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openHome)))
//        ColleagueEvaluation.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openHome)))
        
        getData()
    }
    func getData() {

//
//
//
        
        //http://192.168.1.21/MobileApi/api/WorkFlowController/workflow?BRANCH_ID=111KHABEER&PROCESS_ID=&OBJECT_ID=4019&USER_ID=
        
//
//        http://192.168.1.21/MobileApi/api/WorkFlowController/workflow?BRANCH_ID=1&PROCESS_ID=&OBJECT_ID=4019&USER_ID=KHABEER
        
        //http://192.168.1.17/MobileApi/api/WorkFlowController/workflow?BRANCH_ID=1&USER_ID=khabeer&PROCESS_ID=83009&OBJECT_ID=4019
        showIndicator()
        let url =  "\(AuthUrl.instance.workflow())?BRANCH_ID=\( userObjectL?.masterBranch ?? "")&PROCESS_ID=83009&OBJECT_ID=4019&USER_ID=\(userObjectL?.name ?? "")"

        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: WorkFlowModel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! WorkFlowModel
                
                let arrayOfNameEN =   model.root.map{$0.nameEn}
                
                
              
                let filteredColleagues = arrayOfNameEN.filter { $0!.contains("Colleagues") }

                let filteredManager = arrayOfNameEN.filter { $0!.contains("Manager") }
                let filteredPersonal = arrayOfNameEN.filter { $0!.contains("Personal") }
                
                
                if filteredColleagues.count > 0
                {
                    self.ColleagueEvaluation.isHidden = false

                }
                else
                {
                    
                    self.ColleagueEvaluation.isHidden = true

                    
                }
                if filteredManager.count > 0
                {
                    self.DirectHeadEvaluation.isHidden = false

                }
                else
                {
                    
                    self.DirectHeadEvaluation.isHidden = true

                    
                }

                
                if filteredPersonal.count > 0
                {
                    self.PERSONALEVALUATION.isHidden = false

                }
                else
                {
                    
                    self.PERSONALEVALUATION.isHidden = true

                    
                }

                break
            case .error:
                break
            }
        }
    }



}
