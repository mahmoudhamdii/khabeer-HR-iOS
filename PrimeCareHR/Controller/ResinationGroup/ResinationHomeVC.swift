//
//  ResinationHomeVC.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/31/21.
//

import UIKit

class ResinationHomeVC: UIViewController {

    @IBOutlet weak var reasonTextField: UITextField!{
        didSet {
            reasonTextField.setRegularFont(.s15)
        }
    }
    @IBOutlet weak var serviceEndTrans: UILabel!{
        didSet {
            serviceEndTrans.setRegularFont(.s15)
        }
    }
    @IBOutlet weak var requestDateTrans: UILabel!{
        didSet {
            requestDateTrans.setRegularFont(.s15)
        }
    }
    @IBOutlet weak var serviceEndDate: RoundUIView!
    @IBOutlet weak var requestDate: RoundUIView!
    var savedObject = [String:Any]()
    var userObjectL:UserLoginResponse?
    var requestDateTransBool = true
    
    var REQUESTDATE_STR_FORMATED = ""
    var FIRINGEXPECTEDDT_STR_FORMATED = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        
       
        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                
            

            }
        }
        
//        {"Parms":{"BRANCHID":"1","BUFFER_STATUS":"1","EMP_ID":"10","FIRINGEXPECTEDDT_STR_FORMATED":"31-03-2021 00:00:00","FIRINGREASON":"1","FIRING_STATUS":"3","NOTES":"","REQUESTDATE_STR_FORMATED":"31-03-2021 00:00:00","USER_ID":"KHABEER"},"SI":{"BranchID":1,"ComputerName":"android","LanguageID":1,"UserID":"KHABEER"}}
       

        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        setupUI()
    }

    @IBAction func serviceEndDteCliked(_ sender: Any) {
        
        requestDateTransBool = false

        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
        
    }
    @IBAction func transDateCliked(_ sender: Any) {
        
        requestDateTransBool = true
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
        
    }
    
    @IBAction func bookCliked(_ sender: Any) {
        let url = AuthUrl.instance.save_resignal()

        showIndicator(true)
        AppConnectionsHandler.raw(url: url, params: savedObject , headers: GET_DEFAULT_HEADERS(), type: EvaluationSaveResponse.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            

            case .sucess:
                
                
                let model = model as! EvaluationSaveResponse


                AppPopUpHandler.instance.showAlert(messageToDisplay: model.message ?? "")
               
                break
            case .error:
//                let model = model as! EvaluationSaveResponse

                AppPopUpHandler.instance.showAlert(messageToDisplay: "There is An Error")
               
                break
            }}
    }

    
  
    func setupUI()  {
        
   
        self.navigationController?.navigationBar.isHidden = false
    }

}

extension ResinationHomeVC: DataPickerPopupDelegate {
    
    func timeDidAdded(day: Int, month: Int, year: Int) {
      let  selectedDate = "\(year)/\(month)/\(day)"
      
        if requestDateTransBool == true
        {
            requestDateTrans.text = selectedDate
        }
        else
        {
            serviceEndTrans.text = selectedDate

        }
    }
    func returnDate(date: Date) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
        let myString = formatter.string(from: date)
        
        
        if requestDateTransBool == true
        {
            REQUESTDATE_STR_FORMATED = myString
        }
        else
        {
            
            FIRINGEXPECTEDDT_STR_FORMATED = myString

        }
        
        let SaveObject = ["SI":["BranchID":userObjectL?.defaultbranch ?? "","ComputerName":"android","LanguageID":1,"UserID":userObjectL?.customUsername ?? ""],"Parms":["BRANCHID":userObjectL?.defaultbranch ?? "", "EMP_ID":userObjectL?.empid ?? "","BUFFER_STATUS":"1","FIRINGEXPECTEDDT_STR_FORMATED":FIRINGEXPECTEDDT_STR_FORMATED,"FIRINGREASON":"1","FIRING_STATUS":"3","NOTES":reasonTextField.text ?? "","REQUESTDATE_STR_FORMATED":REQUESTDATE_STR_FORMATED,"USER_ID":userObjectL?.name ?? ""]] as [String : Any]
        
        
        savedObject = SaveObject
        
    }
}

struct optionalArray {
   var BUFFER_STATUS = 1
    var EMP_ID = 1
    var ITEMCODE = 1
    var ITEMVAL = 1
    var ITEMWEIGHT = 1
    var SERIAL = 1


}


struct EvaluationSaveResponse:Codable {
    let code :String?
    let message :String?
    enum CodingKeys: String, CodingKey {
        case code = "code"
        case message = "message"
       
    }
}
