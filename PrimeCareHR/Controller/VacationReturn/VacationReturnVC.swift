//
//  VacationReturnVC.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/31/21.
//

import UIKit
import DropDown
import MOLH
class VacationReturnVC: UIViewController {

    @IBOutlet weak var notesTextField: UITextField!{
        didSet {
            notesTextField.setLTR()
            notesTextField.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var requestDateLabel: UILabel!{
        didSet {
            requestDateLabel.setLTR()
            requestDateLabel.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var uilableDays: UILabel!{
        didSet {
            uilableDays.setLTR()
            uilableDays.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var retuenDateLabel: UILabel!{
        didSet {
            retuenDateLabel.setLTR()
            retuenDateLabel.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var LeaveStartDateLabel: UILabel!{
        didSet {
            LeaveStartDateLabel.setLTR()
            LeaveStartDateLabel.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var leaveTypeTextField: UITextField!{
        didSet {
            leaveTypeTextField.setLTR()
            leaveTypeTextField.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var LeaveEndDateLabel: UILabel!{
        didSet {
            LeaveEndDateLabel.setLTR()
            LeaveEndDateLabel.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var viewDays: UIView!
    var dropDownviewDays = DropDown()

   var  ABSENT_VAC_DECISION = ""

    
    var userObjectL:UserLoginResponse?
    var VacationReturnModelObject:VacationReturnModel?
    var requestNumber = ""

   var requestDateString = ""
    var retuenDateString = ""
    var LeaveStartDateString = ""
    var LeaveEndDateString = ""
    
    
    var requestDateBool = true
     var retuenDateBool = true
     var LeaveStartDateBool = true
     var LeaveEndDateBool = true
    
    
    var returnDate:Date?
    var vacationenddate :Date?

    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
       
        
        viewDays.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(daysCliked)))

        
    
        
        
    }
    
    @objc func  daysCliked()
    {
        dropDownviewDays.show()
        dropDownviewDays.selectionAction = { [unowned self] (index: Int, item: String) in
            
            if MOLHLanguage.isArabic(){
                self.uilableDays.text = self.VacationReturnModelObject?.ABSENT_NOTIFICATION?[index].nameAr
            }
            else{
                self.uilableDays.text = self.VacationReturnModelObject?.ABSENT_NOTIFICATION?[index].nameEn
            }
            ABSENT_VAC_DECISION = self.VacationReturnModelObject?.ABSENT_NOTIFICATION?[index].id ?? ""
            self.leaveTypeTextField.text = self.uilableDays.text
        }
    }
    @IBAction func leaveEndDateCliked(_ sender: Any) {
        requestDateBool = false
        retuenDateBool = false
        LeaveEndDateBool = true
        LeaveStartDateBool = false
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
    }
    
    @IBAction func leaveStartDateCliked(_ sender: Any) {
        
        requestDateBool = false
        retuenDateBool = false
        LeaveEndDateBool = false
        LeaveStartDateBool = true
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
    }
    @IBAction func returnDateCliked(_ sender: Any) {
        
        requestDateBool = false
        retuenDateBool = true
        LeaveEndDateBool = false
        LeaveStartDateBool = false
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
    }
    @IBAction func requestDateCliked(_ sender: Any) {
        requestDateBool = true
        retuenDateBool = false
        LeaveEndDateBool = false
        LeaveStartDateBool = false
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
    }
    
    @IBAction func saveCliked(_ sender: Any) {
        self.showIndicator(true)

        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX") // set locale to
        dateFormatter.dateFormat = "dd/MM/yyyy HH:mm:ss"
        let date = dateFormatter.date(from:(self.VacationReturnModelObject?.vacationstartdate)!)!

        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
        let myStringStart = formatter.string(from: date)
        
        let dateFormatter1 = DateFormatter()
        dateFormatter1.locale = Locale(identifier: "en_US_POSIX") // set locale to
        dateFormatter1.dateFormat = "dd/MM/yyyy HH:mm:ss"
        let date1 = dateFormatter1.date(from:(self.VacationReturnModelObject?.vacationenddate)!)!

        let formatter1 = DateFormatter()
        formatter1.dateFormat = "dd-MM-yyyy HH:mm:ss"
        let myStringEnd = formatter1.string(from: returnDate ?? Date())
        
//        {"Parms":{"ABSENT_VAC_DECISION":"3","NOTES":"notttte","BRANCH_ID":"1","BUFFER_STATUS":"1","EMP_ID":"22","RETURN_DATE_STR_FORMATED":"20-05-2022 00:00:00","USER_ID":"KHABEER","VACATION_REQUEST_NO":"13160"},"SI":{"BranchID":1,"ComputerName":"android","LanguageID":1,"UserID":"KHABEER"}}

        let SaveObject:[String : Any] = ["SI":["BranchID":1,
                                               "ComputerName":"android",
                                               "LanguageID":MOLHLanguage.isArabic() ? 1:2,
                                               "UserID":userObjectL?.customUsername ?? ""],
                                         "Parms": ["NOTES":notesTextField.text ?? "" ,
                                                   "BRANCH_ID":userObjectL?.defaultbranch ?? "" ,
                                                   "BUFFER_STATUS":"1" ,
                                                   "EMP_ID":userObjectL?.empid ?? "" ,
                                                   "VACATION_REQUEST_NO":VacationReturnModelObject?.requestNo ?? "",
                                                   "RETURN_DATE_STR_FORMATED":myStringEnd,
                                                   "USER_ID":userObjectL?.customUsername ?? "",
                                                   "ABSENT_VAC_DECISION": ABSENT_VAC_DECISION
                                                  ]
        ]
        
        let url = AuthUrl.instance.save_vacation_return()

        AppConnectionsHandler.raw(url: url, params: SaveObject , headers: GET_DEFAULT_HEADERS(), type: EvaluationSaveResponse.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            

            case .sucess:
                let model = model as! EvaluationSaveResponse
                AppPopUpHandler.instance.showAlert(messageToDisplay: model.message ?? "")
                break
            case .error:
                let model = model as! EvaluationSaveResponse

                AppPopUpHandler.instance.showAlert(messageToDisplay: model.message ?? "")
               
                break
            }
            
        }

    
    }
    
    func setupUI()  {
        self.navigationController?.navigationBar.isHidden = false
        getData()
        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                
                getData()



            }
        }
    }
    
//    http://192.168.1.62/MobileApi/api/Hr/get_vac_balance?EmpID=10&VacCode=3&BranchID=1
    func getData() {
        showIndicator(true)
      let url =  "\(AuthUrl.instance.loadVactionReturn())?emp_id=\(userObjectL?.empid ?? "")"

        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: VacationReturnModel.self) { [self] (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! VacationReturnModel
                
                
                self.VacationReturnModelObject = model
                
                self.LeaveStartDateLabel.text  = self.VacationReturnModelObject?.vacationstartdate
                self.LeaveEndDateLabel.text  = self.VacationReturnModelObject?.vacationenddate
            //    self.leaveTypeTextField.text  = self.VacationReturnModelObject?.vacenname
                self.requestNumber = self.VacationReturnModelObject?.requestNo ?? ""
                
                
                let dateFormatter = DateFormatter()
                 dateFormatter.locale = Locale(identifier: "en_US_POSIX") // set locale to reliable US_POSIX
                 dateFormatter.dateFormat = "dd/MM/yyyy HH:mm:ss"
                vacationenddate = dateFormatter.date(from:self.VacationReturnModelObject?.vacationenddate ?? "")!
                
                dropDownviewDays.anchorView = viewDays
                if MOLHLanguage.isArabic(){
                    dropDownviewDays.dataSource =  self.VacationReturnModelObject?.ABSENT_NOTIFICATION?.map{$0.nameAr} as! [String]
                }
                else{
                    dropDownviewDays.dataSource =  self.VacationReturnModelObject?.ABSENT_NOTIFICATION?.map{$0.nameEn} as! [String]
                }
               
                break
            case .error:
//                AppPopUpHandler.instance.showAlert(messageToDisplay: "There Is No Vacations")
               
                break
            }
        }
    }
    
  

}
extension VacationReturnVC: DataPickerPopupDelegate {
    
   
    func timeDidAdded(day: Int, month: Int, year: Int) {
      let  selectedDate = "\(year)/\(month)/\(day)"
        if retuenDateBool == true
        {
            retuenDateLabel.text = selectedDate
        }
        else if requestDateBool == true
        {
            requestDateLabel.text = selectedDate

        }
        else if LeaveStartDateBool == true
        {
            LeaveStartDateLabel.text = selectedDate

        }
        else if LeaveEndDateBool == true
        {
            LeaveEndDateLabel.text = selectedDate

        }
      
    }
    func returnDate(date: Date) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
        let myString = formatter.string(from: date)
        
        
   
        if retuenDateBool == true
        {
            retuenDateString = myString
         
            returnDate = date
            computeNewDate(from: returnDate ?? Date(), to: vacationenddate ?? Date())
        }
        else if requestDateBool == true
        {
            requestDateString = myString

        }
        else if LeaveStartDateBool == true
        {
            LeaveStartDateString = myString

        }
        else if LeaveEndDateBool == true
        {
            LeaveEndDateString = myString

        }
    }
    func computeNewDate(from fromDate: Date, to toDate: Date){
        let delta =  Calendar.current.dateComponents([.day], from: toDate, to: fromDate).day
        print(delta)
        
        if delta ?? 0 > 1{
            viewDays.isHidden = false
        }
        else{
            viewDays.isHidden = true

        }

    }
}
