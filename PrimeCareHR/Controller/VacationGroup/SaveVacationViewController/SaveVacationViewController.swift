//
//  SaveVacationViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/5/21.
//

import UIKit
import DropDown
import MOLH
class SaveVacationViewController: UIViewController {

    @IBOutlet weak var clerkName: UILabel!{
        didSet {
            clerkName.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var uilabelPayment: UILabel!{
        didSet {
            uilabelPayment.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var uilabelLocation: UILabel!{
        didSet {
            uilabelLocation.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var chooseClerkView: UIView!
    @IBOutlet weak var uiviewPayment: UIView!
    @IBOutlet weak var uiviewLocations: UIView!

    var dropDownPayment = DropDown()
    var dropDownLocations = DropDown()
    var mSALARYWAYTOPAY = ""

    var locationKey = ""

    


    
    var userObjectL:UserLoginResponse?
   var alertnativeEm:EmployeesRow?

    var EMP_ID = ""
    var VACATIONENDDATE_STR_FORMATED = ""
    var VACATIONSTARTDATE_STR_FORMATED = ""
    var VACTYPECODE = ""
    var VACTYPECODEForSave = ""
    var balanceModl:balanceModel?
    var VACATIONPERIOD = ""
    var SARFID = ""
    var VacationsBigModelObject:VacationsBigModel?

    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        chooseClerkView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(ChooseClerk)))
        setupUI()
        
        uiviewPayment.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(paymentCliked)))

        uiviewLocations.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(locationsCliked)))
        print("VACATIONPERIOD")

        print(VACATIONPERIOD)
        print("VACTYPECODE")

        print(VACTYPECODE)
        
        if Int(VACATIONPERIOD)! >= 7 && Int(VACTYPECODE)! == 1{
            uiviewPayment.isHidden = false
            }
        else{
            uiviewPayment.isHidden = true

        }
        dropDownPayment.anchorView = uiviewPayment
        dropDownLocations.anchorView = uiviewLocations

        if MOLHLanguage.isArabic()
        {
            dropDownPayment.dataSource = self.VacationsBigModelObject?.root.vSalaryWayToPay?.vSalaryWayToPayRow.map{$0.nameAr} as! [String]
            
            dropDownLocations.dataSource = self.VacationsBigModelObject?.root.V_LEAVE_LOCATATION?.V_LEAVE_LOCATATION_ROW.map{$0.nameAr} as! [String]
        }
        else
        {
            dropDownPayment.dataSource = self.VacationsBigModelObject?.root.vSalaryWayToPay?.vSalaryWayToPayRow.map{$0.nameEn} as! [String]
            dropDownLocations.dataSource = self.VacationsBigModelObject?.root.V_LEAVE_LOCATATION?.V_LEAVE_LOCATATION_ROW.map{$0.nameEn} as! [String]
        }


        
    }
    @objc func  locationsCliked()
    {
        dropDownLocations.show()
        dropDownLocations.selectionAction = { [unowned self] (index: Int, item: String) in
            
            if MOLHLanguage.isArabic(){
                
                self.uilabelLocation.text =
                self.VacationsBigModelObject?.root.V_LEAVE_LOCATATION?.V_LEAVE_LOCATATION_ROW[index].nameAr

            }
            else{
                self.uilabelLocation.text =
                self.VacationsBigModelObject?.root.V_LEAVE_LOCATATION?.V_LEAVE_LOCATATION_ROW[index].nameEn
            }
         

            locationKey  =                 self.VacationsBigModelObject?.root.V_LEAVE_LOCATATION?.V_LEAVE_LOCATATION_ROW[index].id ?? ""


        }
        
        
    }
    
    @objc func  paymentCliked()
    {
        dropDownPayment.show()
        dropDownPayment.selectionAction = { [unowned self] (index: Int, item: String) in
            
            if MOLHLanguage.isArabic(){
                self.uilabelPayment.text = self.VacationsBigModelObject?.root.vSalaryWayToPay?.vSalaryWayToPayRow[index].nameAr
            }
            else{
            self.uilabelPayment.text = self.VacationsBigModelObject?.root.vSalaryWayToPay?.vSalaryWayToPayRow[index].nameEn
            }
         

            mSALARYWAYTOPAY  =  self.VacationsBigModelObject?.root.vSalaryWayToPay?.vSalaryWayToPayRow[index].id ?? ""

        }
        
        
    }
   

   @objc func ChooseClerk() {
        let vc = ClerkListViewController()
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
   }
    

    @IBAction func save(_ sender: Any) {
       print(VACTYPECODEForSave)
        print("VACTYPECODEForSave")
        print(locationKey)
         print("locationKey")
        print(mSALARYWAYTOPAY)
         print("mSALARYWAYTOPAY")

        showIndicator(true)
        let params:[String : Any] = ["SI":["BranchID":userObjectL?.defaultbranch ?? "",
                            "ComputerName":"IOS",
                            "LanguageID":MOLHLanguage.isArabic() ? 1:2,
                            "UserID":userObjectL?.customUsername ?? ""],
                      "Parms":["ALTERNATE_EMP":alertnativeEm?.id ?? "" ,
                               "BUFFER_STATUS":"1",
                               "EMP_ID":userObjectL?.empid ?? "",
                               "MORNING_EVENING":"0",
                               "PERIOD_TYPE":"1",
                               "REQSTATUS":"1",
                               "SARFID":SARFID,
                               "VACATIONENDDATE_STR_FORMATED":VACATIONENDDATE_STR_FORMATED ,
                               "VACATIONPERIOD":VACATIONPERIOD,
                               "VACATIONSTARTDATE_STR_FORMATED":VACATIONSTARTDATE_STR_FORMATED,
                               "VACTYPECODE":VACTYPECODEForSave,
                               "SALARY_WAY_TO_PAY":mSALARYWAYTOPAY,
                               "LEAVE_LOCATATION":locationKey,
                               "AVAILABLE_CREDIT":balanceModl?.totalBalance ?? "",
                               "BALANCE_TILL_NOW":balanceModl?.takenBalance ?? "",
                               "VACBALANCE": balanceModl?.resetBalance ?? ""
                              ]
                    ]


        AppConnectionsHandler.raw(url: AuthUrl.instance.save_vac(), params: params, headers: nil, type: vacationResponse.self)
        { (status, model, error) in
            self.showIndicator(false)

            
            let model  = model as! vacationResponse
            
            
            AppPopUpHandler.instance.showAlert(messageToDisplay: model.message ?? "")

//
            
//            self.periodObject = model
//
//            self.outPatinet.text = model.root?.patientCounts?.patientCountsRow.outpatientReservations
//
//            self.inpatinet.text = model.root?.patientCounts?.patientCountsRow.inpatientFollowup
//            self.operations.text =   model.root?.patientCounts?.patientCountsRow.operReservations
//
//            self.vacationPeriod.text =  model.root?.patientCounts?.patientCountsRow.operReservations
        }
        
        
    }
    
    func setupUI()  {
        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                
                
            }
        }
    }
}

extension SaveVacationViewController:fromClerkList
{
    func fromClerkListFunc(clerkObject:EmployeesRow?)
    {
        clerkName.text = clerkObject?.nameEn
        alertnativeEm = clerkObject
      
    }
}

struct vacationResponse: Codable {
    let code: String?
    let message: String?
}
