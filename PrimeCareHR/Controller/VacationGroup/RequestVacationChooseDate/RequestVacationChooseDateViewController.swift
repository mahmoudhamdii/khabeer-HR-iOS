//
//  RequestVacationChooseDateViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/3/21.
//

import UIKit
import FSCalendar
import DropDown
import MOLH
class RequestVacationChooseDateViewController: UIViewController {
    // first date in the range
    private var firstDate: Date?
    // last date in the range
    private var lastDate: Date?
    private var datesRange: [Date]?
    var userObjectL:UserLoginResponse?
    var VacationsBigModelObject:VacationsBigModel?
    var vac_periodModelObject:vac_periodModel?
    var balanceObject:balanceModel?
    var dropDown = DropDown()
    var  vacationPeriodValue = ""
    var dateFrom = ""
    var dateTo = ""
    var vacationCode = ""
    var PAY_IN_ADVANCE_OPT = "1"
    var periodObject : vac_periodModel?

    @IBOutlet weak var operations: UILabel!{
        didSet{
            operations.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var inpatinet: UILabel!{
        didSet{
            inpatinet.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var outPatinet: UILabel!{
        didSet{
            outPatinet.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var vacationPeriod: UILabel!{
        didSet{
            vacationPeriod.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var resetbalance: UILabel!{
        didSet{
            resetbalance.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var takenLbalance: UILabel!{
        didSet{
            takenLbalance.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var totalBalance: UILabel!{
        didSet{
            totalBalance.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var emerencyLabel: UILabel!{
        didSet{
            emerencyLabel.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var emerenceyView: RoundUIView!
    @IBOutlet weak var calenderView: FSCalendar!
    @IBOutlet weak var chooseVacation: RoundUIView!
    var cal =  Calendar(identifier: .iso8601)
    @IBOutlet weak var nextView: RoundUIView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    @objc func  emerencyCliked()
    {
        dropDown.show()
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            if MOLHLanguage.isArabic(){
                emerencyLabel.text = VacationsBigModelObject?.root.hrattendancetype?.hrattendancetypeRow[index].nameAr
            }
            else{
                emerencyLabel.text = VacationsBigModelObject?.root.hrattendancetype?.hrattendancetypeRow[index].nameEn

            }
            
            vacationCode = VacationsBigModelObject?.root.hrattendancetype?.hrattendancetypeRow[index].id ?? ""
            
            
            PAY_IN_ADVANCE_OPT = VacationsBigModelObject?.root.hrattendancetype?.hrattendancetypeRow[index].PAY_IN_ADVANCE_OPT ?? "1"
            if dateTo == "" || dateFrom == ""
            {
                AppPopUpHandler.instance.showAlert(messageToDisplay: MOLHLanguage.isArabic() ? "من فضلك اختار التواريخ اولا" : "Please Chosse Dates First")

            }
            else
            {
                getGreenCycle()
                getGreenCycleSecondApi()

            }
        
        }
        
        
    }
   


}

extension RequestVacationChooseDateViewController:FSCalendarDelegate,FSCalendarDataSource
{
    
    func calendar(_ calendar: FSCalendar, didSelect date: Date, at monthPosition: FSCalendarMonthPosition) {
        // nothing selected:
        if firstDate == nil {
            firstDate = date
            datesRange = [firstDate!]
            return
        }

        // only first date is selected:
        if firstDate != nil && lastDate == nil {
            // handle the case of if the last date is less than the first date:
            if date <= firstDate! {
                calendar.deselect(firstDate!)
                firstDate = date
                datesRange = [firstDate!]

                print("datesRange contains23: \(datesRange!)")

                return
            }

            let range = datesRange(from: firstDate!, to: date)

            lastDate = range.last

            for d in range {
                calendar.select(d)
            }
            datesRange = range
            let formatter = DateFormatter()
                formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
            
            formatter.locale =  Locale(identifier: "en_US_POSIX")

            let dateFromString = formatter.string(from: (datesRange?.first)!)
            let dateToString = formatter.string(from:  (datesRange?.last)!)

            dateFrom = dateFromString
            
            dateTo = dateToString
//            vacationPeriod.text =    String(cal.numberOfDaysBetween( (datesRange?.first)!, and:  (datesRange?.last)!) + 1)
            
//            vacationPeriodValue = String(cal.numberOfDaysBetween( (datesRange?.first)!, and:  (datesRange?.last)!) + 1)
            
            print( String(cal.numberOfDaysBetween( (datesRange?.first)!, and:  (datesRange?.last)!)))
            getGreenCycleSecondApi()
            return
        }

        if firstDate != nil && lastDate != nil {
            for d in calendar.selectedDates {
                calendar.deselect(d)
            }

            lastDate = nil
            firstDate = nil

            datesRange = []

            print("datesRange contains21: \(datesRange!)")
        }
    }

    func calendar(_ calendar: FSCalendar, didDeselect date: Date, at monthPosition: FSCalendarMonthPosition) {
        if firstDate != nil && lastDate != nil {
            for d in calendar.selectedDates {
                calendar.deselect(d)
            }
            lastDate = nil
            firstDate = nil
            datesRange = []
            print("datesRange contains: \(datesRange!)")
        }
    }

    func datesRange(from: Date, to: Date) -> [Date] {
        if from > to { return [Date]() }
        var tempDate = from
        var array = [tempDate]

        while tempDate < to {
            tempDate = Calendar.current.date(byAdding: .day, value: 1, to: tempDate)!
            array.append(tempDate)
        }

        return array
    }
    func setupUI()  {
        
        nextView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openSave)))
        emerenceyView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(emerencyCliked)))
        calenderView.delegate = self
        calenderView.dataSource = self
        
        calenderView.allowsMultipleSelection = true
        calenderView.layer.cornerRadius = 20

        let today = Date()
        let nextFiveDays = Calendar.current.date(byAdding: .day, value: 5, to: today)!

        let myRange = datesRange(from: today, to: nextFiveDays)
        
        dropDown.anchorView = emerenceyView
        
        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                 getData()
                
                
            }
        }


    }
    
    
    
    func getData() {
        showIndicator(true)
      let url =  "\(AuthUrl.instance.loadVacancies())?AlertSerial=0&branch_id=\( userObjectL?.defaultbranch ?? "")&EmpID=\(userObjectL?.empid ?? "")&REQUEST_NO=0"

        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: VacationsBigModel.self) { [self] (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! VacationsBigModel

                self.VacationsBigModelObject = model
                vacationCode = self.VacationsBigModelObject?.root.hrattendancetype?.hrattendancetypeRow[0].id ?? ""
                
                var arrayOfVacationNAmeAr = [String]()
                if  MOLHLanguage.isArabic(){
                    arrayOfVacationNAmeAr =  self.VacationsBigModelObject?.root.hrattendancetype?.hrattendancetypeRow.map{$0.nameAr} as! [String]

                }
                else{
                    arrayOfVacationNAmeAr =  self.VacationsBigModelObject?.root.hrattendancetype?.hrattendancetypeRow.map{$0.nameEn} as! [String]
                }
                
//                vacationPeriod.text =
                self.emerencyLabel.text = arrayOfVacationNAmeAr[0]
                self.vacationCode = self.VacationsBigModelObject?.root.hrattendancetype?.hrattendancetypeRow[0].id ?? ""
                self.dropDown.dataSource = arrayOfVacationNAmeAr
              
                break
            case .error:
                break
            }
        }
    }
//    {"BRANCH_ID":"1","DATE_FROM_Str":"27-04-2021 00:00:00","DATE_TO_Str":"28-04-2021 00:00:00","EMP_ID":"10","SERIAL":3,"TYPE":"1"}
    
    func getGreenCycle() {
        showIndicator(true)
      let url =  "\(AuthUrl.instance.get_vac_balance())?BranchID=\( userObjectL?.defaultbranch ?? "")&EmpID=\(userObjectL?.empid ?? "")&VacCode=\(vacationCode)"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: balanceModel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! balanceModel
                self.balanceObject  = model 
                self.totalBalance.text = model.totalBalance
                self.resetbalance.text = model.resetBalance
                self.takenLbalance.text = model.takenBalance
                break
            case .error:
                break
            }
        }
    }
    
    func getGreenCycleSecondApi() {
        showIndicator(true)
        print("dateFrom")

        print(dateFrom)
        print("dateTo")

        print(dateTo)
        let params = ["BRANCH_ID":userObjectL?.defaultbranch ?? "", "DATE_FROM_Str":dateFrom,"DATE_TO_Str":dateTo,"EMP_ID":userObjectL?.empid ?? "","SERIAL":vacationCode,"VacCode":vacationCode] as! [String : Any]
        
      

        AppConnectionsHandler.raw(url: AuthUrl.instance.get_vac_period(), params: params , headers: nil, type: vac_periodModel.self)
        { (status, model, error) in
            self.showIndicator(false)

            
            let model  = model as! vac_periodModel
            
            self.vac_periodModelObject = model
//
            self.vacationPeriod.text =   model.root?.parms?.parmsRow?.netPeriod
            
            self.periodObject = model
            
            self.outPatinet.text = model.root?.patientCounts?.patientCountsRow.outpatientReservations
            
            self.inpatinet.text = model.root?.patientCounts?.patientCountsRow.inpatientFollowup
            self.operations.text =   model.root?.patientCounts?.patientCountsRow.operReservations
            
        }

    }
    
    @objc func openSave()
    {
        
        let vc:SaveVacationViewController = SaveVacationViewController()
        
        vc.EMP_ID = userObjectL?.empid ?? ""
        vc.VACATIONSTARTDATE_STR_FORMATED = dateFrom
        vc.VACATIONENDDATE_STR_FORMATED = dateTo
        vc.VACTYPECODE = PAY_IN_ADVANCE_OPT
        vc.VACTYPECODEForSave = vacationCode
        vc.VACATIONPERIOD =     vac_periodModelObject?.root?.parms?.parmsRow?.netPeriod ?? "0"
        vc.VacationsBigModelObject = self.VacationsBigModelObject
        vc.balanceModl = balanceObject
        vc.SARFID = VacationsBigModelObject?.root.sarfiat?.sarfiatRow[0].id ?? ""
        
        if dateTo == "" || dateFrom == ""
        {
            AppPopUpHandler.instance.showAlert(messageToDisplay: "Please Choose Date From And Date To")

        }
        else
        {
            self.navigationController?.pushViewController(vc, animated: true)

        }

    }
    
    
    
}
