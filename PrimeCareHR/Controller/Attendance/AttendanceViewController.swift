//
//  AttendanceViewController.swift
//  PrimeCareHR
//
//  Created by Mohamed Elmaazy on 04/01/2023.
//

import UIKit
import CoreLocation

class AttendanceViewController: UIViewController {

    @IBOutlet weak var viewData: UIView!
    @IBOutlet weak var labelDate: UILabel! {
        didSet {
            let txt = LanguageManager.isArabic() ? "":""
            setLabel(txt, label: labelDate)
        }
    }
    @IBOutlet weak var viewBranches: UIView!
    @IBOutlet weak var labelbranch: UILabel!{
        didSet {
            let txt = LanguageManager.isArabic() ? "إختر الموقع":"Choose location"
            setLabel(txt, label: labelbranch)
        }
    }
    @IBOutlet weak var labelTime: UILabel!{
        didSet {
            let txt = "0.0"
            setLabel(txt, label: labelTime)
        }
    }
    @IBOutlet weak var viewattend: UIView!
    @IBOutlet weak var stackViewWorkingData: UIStackView!
    @IBOutlet weak var labelAttendanceTime: UILabel! {
        didSet {
            let txt = "0.0"
            setLabel(txt, label: labelAttendanceTime)
        }
    }
    @IBOutlet weak var labelWorkingHours: UILabel!{
        didSet {
            let txt = "0.0"
            setLabel(txt, label: labelWorkingHours)
        }
    }
    @IBOutlet weak var labelWorkingHoursText: UILabel!{
        didSet {
            let txt = LanguageManager.isArabic() ? "وقت العمل":"Working hours"
            setLabel(txt, label: labelWorkingHoursText)
        }
    }
    
    @IBOutlet weak var labelWorkingTimeText: UILabel!{
        didSet {
            let txt = LanguageManager.isArabic() ? "وقت الحضور":"Attendance time"
            setLabel(txt, label: labelWorkingTimeText)
        }
    }
    @IBOutlet weak var imageViewbackgroundAttendView: UIImageView!
    @IBOutlet weak var imageViewattend: UIImageView!
    @IBOutlet weak var labelAttend: UILabel!{
        didSet {
            let txt = LanguageManager.isArabic() ? "حضور":"Attend"
            setLabel(txt, label: labelAttend)
        }
    }
    
    let user = UserDefaults.standard.getUser()
    var arrayBranches = [BranchModel]()
    var selectedBranch: BranchModel?
    var model: AttendanceResponseModel?
    let locationManager = CLLocationManager()
    var lat: Double = 0
    var lng: Double = 0
    var attendCalled = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.navigationBar.isHidden = false
        getData()
        viewBranches.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(chooseBranch)))
        viewattend.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(attendOrLeave)))
    }
    
    func getData() {
        viewData.isHidden = true
        showIndicator(true)
        let url =  "\(AuthUrl.instance.loadAttendance())?BranchID=\(user?.defaultbranch ?? "")&EmployeeID=\(user?.empid ?? "")"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: AttendanceResponseModel.self) { [self] (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                self.model = model as? AttendanceResponseModel
                self.setData()
                break
            case .error:
                OPEN_HINT_POPUP(container: self, message: "Error in connection") {
                    self.navigationController?.popViewController(animated: true)
                }
                break
            }
        }
    }
    
    func setData() {
        guard let model else { return }
        self.viewData.isHidden = false
        self.arrayBranches = model.V_PROJCT_SITE?.V_PROJCT_SITE_ROW ?? []
        let date = model.V_SYSTEMDATE?.V_SYSTEMDATE_ROW?.SYSDATE?.ConvertToDate
        self.labelDate.text = date?.asStringFull
        self.labelTime.text = date?.ToTimeOnly
        if model.V_CHECK_TYPE?.V_CHECK_TYPE_ROW?.LOG_TYPE?.lowercased() ?? "" == "i" { // attend
            stackViewWorkingData.isHidden = true
        } else { // leave
            imageViewbackgroundAttendView.image = UIImage.init(named: "Group 8031")
            imageViewattend.image = UIImage.init(named: "Group 8028")
            labelAttend.text = "leave".localize
            labelAttendanceTime.text = model.V_CHECK_TYPE?.V_CHECK_TYPE_ROW?.CHECK_TIME?.ConvertToDate.ToTimeOnly
            
            let min = abs( "\(model.V_CHECK_TYPE?.V_CHECK_TYPE_ROW?.CHECK_DATE ?? "") \(model.V_CHECK_TYPE?.V_CHECK_TYPE_ROW?.CHECK_TIME ?? "")".ConvertToDate.interval(ofComponent: .minute, fromDate: model.V_SYSTEMDATE?.V_SYSTEMDATE_ROW?.SYSDATE?.ConvertToDate ?? Date()))
            let hours = min / 60
            let minutes = min % 60
            var hoursStr = "\(hours)"
            var minStr = "\(minutes)"
            if hours < 10 {
                hoursStr = "0\(hoursStr)"
            }
            if minutes < 10 {
                minStr = "0\(minStr)"
            }
            labelWorkingHours.text = "\(hoursStr):\(minStr)"
            selectedBranch = arrayBranches.filter({$0.getName() == model.V_CHECK_TYPE?.V_CHECK_TYPE_ROW?.getBranchName()}).first
            labelbranch.text = selectedBranch?.getName()
            viewBranches.isUserInteractionEnabled = false
        }
    }
    
    func setLabel(_ title:String,label:UILabel) {
        label.title(title)
        label.setSemiBoldFont(.s15)
    }
    
    @objc func chooseBranch() {
        OPEN_LIST_POPUP(container: self, arrayNames: arrayBranches.map({$0.getName()})) { index in
            guard let index else { return }
            self.selectedBranch = self.arrayBranches[index]
            self.labelbranch.text = self.selectedBranch?.getName()
        }
    }
    
    @objc func attendOrLeave() {
        if selectedBranch == nil {
            OPEN_HINT_POPUP(container: self, message: "chooseBranchFirst".localize)
        } else {
            attendCalled = false
            checkBranchType()
        }
    }
    
    func checkBranchType() {
        #if DEBUG
        save()
        #else
        if selectedBranch?.PLACE_REQ_LOCATION ?? "" == "1" {
            if lat == 0 {
                getLocation()
            } else {
                let userLocation = CLLocation(latitude: lat, longitude: lng)
                let branchLocation = CLLocation(latitude: Double(selectedBranch?.PLACE_LATITUDE?.trimmed ?? "0") ?? 0, longitude: Double(selectedBranch?.PLACE_LONGITUDE?.trimmed ?? "0") ?? 0)
                let distanceInMeters = userLocation.distance(from: branchLocation)
                if distanceInMeters.isLessThanOrEqualTo(400) {
                    save()
                } else {
                    OPEN_HINT_POPUP(container: self, message: "youAreAwayFromBranch".localize)
                }
            }
        } else {
            save()
        }
        #endif
    }
    
    func save() {
        locationManager.stopUpdatingLocation()
        showIndicator(true)
        let params = ["USERID": user?.empid ?? "",
                      "BRANCHID": user?.defaultbranch ?? "",
                      "CHECKTYPE": model?.V_CHECK_TYPE?.V_CHECK_TYPE_ROW?.LOG_TYPE ?? "",
                      "HAND_FINGERPRINT": "2",
                      "New_Project": "New",
                      "PROJCT_SITE": selectedBranch?.PLACE_ID ?? "",
                      "ATTEND_NOTES": "none",
                      "BUFFER_STATUS": "1"]
        AppConnectionsHandler.post(url: AuthUrl.instance.saveAttendance(), params: params, headers: GET_DEFAULT_HEADERS(), type: SucessModel.self) { [self] (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! SucessModel
                OPEN_HINT_POPUP(container: self, message: model.message ?? "") {
                    self.navigationController?.popViewController(animated: true)
                }
                break
            case .error:
                OPEN_HINT_POPUP(container: self, message: error ?? "")
                break
            }
        }
    }
}

class AttendanceResponseModel: Codable {
    
    let V_PROJCT_SITE: BranchesModel?
//    let currentTime: String?
    let V_CHECK_TYPE: CheckTypeParentModel?
    let V_SYSTEMDATE: TimeParentModel?
}

class BranchesModel: Codable {
    
    let V_PROJCT_SITE_ROW: [BranchModel]
}

class BranchModel: Codable {
    
    let PLACE_ID: String?
    let PLACE_NAME_AR: String?
    let PLACE_NAME_EN: String?
    let PLACE_REQ_LOCATION: String?
    let PLACE_LONGITUDE: String?
    let PLACE_LATITUDE: String?
    
    func getName() -> String {
        LanguageManager.isArabic() ? PLACE_NAME_AR ?? "" : PLACE_NAME_EN ?? ""
    }
}

class CheckTypeParentModel: Codable {
    
    let V_CHECK_TYPE_ROW: CheckTypeModel?
}

class CheckTypeModel: Codable {
    
    let LOG_TYPE: String?
    let CHECK_DATE: String?
    let PROJCT_SITE_AR: String?
    let PROJCT_SITE_EN: String?
    let CHECK_TIME: String?
    
    func getBranchName() -> String {
        LanguageManager.isArabic() ? PROJCT_SITE_AR ?? "" : PROJCT_SITE_EN ?? ""
    }
}

class SucessModel: Codable {
    
    let code: String?
    let message: String?
}

class TimeParentModel: Codable {
    
    let V_SYSTEMDATE_ROW: TimeModel?
}

class TimeModel: Codable {
    
    let SYSDATE: String?
}
