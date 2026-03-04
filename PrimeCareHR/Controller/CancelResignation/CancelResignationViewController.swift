//
//  CancelResignationViewController.swift
//  PrimeCareHR
//
//  Created by Khabber on 26/01/2022.
//

import UIKit
import MOLH
class CancelResignationViewController: UIViewController {
    var userObjectL:UserLoginResponse?
    
 
    var saveModel = hrfiringSaveModel1(branchID: "", empID: "", requestNo: "", firingStatus: "", notes: "", userID: "", bufferStatus: "")
    @IBOutlet weak var uitextFieldNotes: UITextField!{
        didSet {
            uitextFieldNotes.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var uilableReason: UILabel!{
        didSet {
            uilableReason.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var uilableRequestStatues: UILabel!{
        didSet {
            uilableRequestStatues.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var uilabelDisCharge: UILabel!{
        didSet {
            uilabelDisCharge.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var uilabelSeviceEndDate: UILabel!{
        didSet {
            uilabelSeviceEndDate.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var uilabelResinationDate: UILabel!{
        didSet {
            uilabelResinationDate.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var uilableResinationNumber: UILabel!{
        didSet {
            uilableResinationNumber.setSemiBoldFont(.s15)
        }
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.navigationBar.isHidden = false
        
        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
                userObjectL = loadedPerson
                saveModel.branchID = userObjectL?.defaultbranch
                saveModel.empID = userObjectL?.empid
                saveModel.userID = userObjectL?.customUsername
                saveModel.bufferStatus = "1"
                getData()
             
            }
        }

    }


    @IBAction func cancleResination(_ sender: Any) {
        
        self.showIndicator(true)
        saveModel.firingStatus = uitextFieldNotes.text ?? ""
        
        let params = ["BRANCH_ID":saveModel.branchID,"EMP_ID":saveModel.empID ?? "","REQUEST_NO":saveModel.requestNo,"FIRING_STATUS":saveModel.firingStatus,"NOTES":saveModel.notes,"USER_ID":saveModel.userID,"BUFFER_STATUS":saveModel.bufferStatus] as! [String : Any]

//
        AppConnectionsHandler.raw(url: AuthUrl.instance.resignationCancel(), params: params, headers: nil, type: vacationResponse.self)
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
    func getData() {
        self.showIndicator(true)

        let url =  "\(AuthUrl.instance.loadRESIGNATIONCANCEL())?EMP_ID=\( userObjectL?.empid ?? "")&BranchID=1"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: bigResignationModel.self) { [self] (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as? bigResignationModel
                
                
                if model?.message != nil{
                    AppPopUpHandler.instance.showAlert(messageToDisplay:model?.message ?? "")

                }
                
                
                if MOLHLanguage.isArabic(){
                    self.uilableRequestStatues.text =  model?.hrfiring?.hrfiringRow?.firingStatusAr ?? ""
                    self.uilableReason.text =  model?.hrfiring?.hrfiringRow?.reasonnameAr ?? ""
                }
                else{
                    self.uilableRequestStatues.text =  model?.hrfiring?.hrfiringRow?.firingStatusEn ?? ""
                    self.uilableReason.text =  model?.hrfiring?.hrfiringRow?.reasonnameEn ?? ""
                }
                
//                920250270
                self.uilabelDisCharge.text =  model?.hrfiring?.hrfiringRow?.physicallastdate ?? ""
                self.uilabelSeviceEndDate.text =  model?.hrfiring?.hrfiringRow?.firingexpecteddt ?? ""
                self.uilabelResinationDate.text =  model?.hrfiring?.hrfiringRow?.requestDate ?? ""
                self.uilableResinationNumber.text =  model?.hrfiring?.hrfiringRow?.equestno ?? ""
                
                saveModel.requestNo = model?.hrfiring?.hrfiringRow?.equestno ?? ""
                saveModel.firingStatus = model?.hrfiring?.hrfiringRow?.firingStatus ?? ""


                break
            case .error:
                
              

                break
            }
        }
    }

}

import Foundation

// MARK: - Welcome
struct bigResignationModel: Codable {
    let hrfiring: Hrfiring?
    let message:String?

    enum CodingKeys: String, CodingKey {
        case hrfiring = "HRFIRING"
        case message = "message"

    }
}

// MARK: - Hrfiring
struct Hrfiring: Codable {
    let hrfiringRow: HrfiringRowf?

    enum CodingKeys: String, CodingKey {
        case hrfiringRow = "HRFIRING_ROW"
    }
}

struct HrfiringRowf: Codable {
    let firingStatusEn: String?
    let empID, firingStatusAr, requestdate, reasonnameAr: String?
    let firingStatus, equestno: String?
    let physicallastdate: String??
    let firingexpecteddt, requestDate, reasonnameEn: String?

    enum CodingKeys: String, CodingKey {
        case firingStatusEn = "FIRING_STATUS_EN"
        case empID = "EMP_ID"
        case firingStatusAr = "FIRING_STATUS_AR"
        case requestdate = "REQUESTDATE"
        case reasonnameAr = "REASONNAME_AR"
        case firingStatus = "FIRING_STATUS"
        case equestno = "EQUESTNO"
        case physicallastdate = "PHYSICALLASTDATE"
        case firingexpecteddt = "FIRINGEXPECTEDDT"
        case requestDate = "REQUEST_DATE"
        case reasonnameEn = "REASONNAME_EN"
    }
}

// MARK: - Welcome
struct hrfiringSaveModel1: Codable {
    var branchID :String?
    var empID :String?
    var requestNo :String?
    var firingStatus :String?
    var notes :String?
    var  userID: String?
    var bufferStatus: String?

    enum CodingKeys: String, CodingKey {
        case branchID = "BRANCH_ID"
        case empID = "EMP_ID"
        case requestNo = "REQUEST_NO"
        case firingStatus = "FIRING_STATUS"
        case notes = "NOTES"
        case userID = "USER_ID"
        case bufferStatus = "BUFFER_STATUS"
    }
}
