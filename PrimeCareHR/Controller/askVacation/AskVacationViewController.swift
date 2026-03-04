//
//  AskVacationViewController.swift
//  PrimeCareHR
//
//  Created by Khabber on 24/01/2022.
//

import UIKit
import FSCalendar

class AskVacationViewController: UIViewController {

    @IBOutlet weak var nextView: RoundUIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewConstaintHeight: NSLayoutConstraint!
    @IBOutlet weak var vacationPeriod: UILabel!{
        didSet {
            vacationPeriod.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var uilableRestBalance: UILabel!{
        didSet {
            uilableRestBalance.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var ْuilabelTotalBalance: UILabel!{
        didSet {
            ْuilabelTotalBalance.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var ْuilabelTakenBalance: UILabel!{
        didSet {
            ْuilabelTakenBalance.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var calenderView: FSCalendar!

    
    var userObjectL:UserLoginResponse?
    var  detailsList  = [VacationDetails]()
    var saveModel = saveVacationBigModel(hrsickvacrequest: Hrsickvacrequest(branchid: "", requestdate: "", empID: "", vacationstartdate: "", vacbalance: "", userid: "", requestStatus: ""), hrsickvacrequestDt: HrsickvacrequestDt(sickvacDayFrom: "", sickvacDeductPers: ""))
    let dispatchGroup = DispatchGroup()
    
    private var firstDate: Date?
    // last date in the range
    private var lastDate: Date?
    private var datesRange: [Date]?

    var indexFrom = 1
    var indexTo = 30
    var  vacationPeriodValue = ""
    
    var dateFrom = ""
    var dateTo = ""
    
    var dateFromFormated = ""
    var dateToormated = ""
    var cal =  Calendar(identifier: .iso8601)

    override func viewDidLoad() {
        super.viewDidLoad()
        calenderView.delegate = self
        calenderView.dataSource = self
        calenderView.allowsMultipleSelection = true
        calenderView.layer.cornerRadius = 20
        initTableView()
        
        self.navigationController?.navigationBar.isHidden = false

//
        nextView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(save)))
        let defaults = UserDefaults.standard
        let today = Date()
        let nextFiveDays = Calendar.current.date(byAdding: .day, value: 5, to: today)!

        let myRange = datesRange(from: today, to: nextFiveDays)
        print(myRange)
        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
                userObjectL = loadedPerson
                saveModel.hrsickvacrequest?.branchid =  "1"
                saveModel.hrsickvacrequest?.empID =  userObjectL?.empid
                saveModel.hrsickvacrequest?.userid =  "KHABEER"
                saveModel.hrsickvacrequest?.bufferStatus = "1"
                saveModel.hrsickvacrequest?.requestStatus = "1"
                saveModel.hrsickvacrequest?.requestNo = "1"
                showIndicator()
                getData()
                dispatchGroup.notify(queue: .main) {
                    self.showIndicator(false)
                  }
            }
        }
    }
    
    func getData() {

        dispatchGroup.enter()
        let url =  "\(AuthUrl.instance.loadSickLeaveVacation())?EmpID=\( userObjectL?.empid ?? "")&USER_ID=\(userObjectL?.customUsername ?? "")&INDEX_FROM=\(indexFrom)&INDEX_TO=\(indexTo)&BranchID=1&REQUEST_NO=0&serial=0"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: bigModelVacations.self) { [self] (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as? bigModelVacations
                
                ْuilabelTotalBalance.text = model?.root.sickBalance?.sickBalanceRow?.pTotalNoSickVacs ?? ""
                ْuilabelTakenBalance.text = model?.root.sickBalance?.sickBalanceRow?.noOfTakenDays ?? ""
                break
            case .error:
                break
            }
        }
    }
    func getVacancies() {
      let url =  "\(AuthUrl.instance.sickLeaveVaclPeriod())?BranchID=\( userObjectL?.defaultbranch ?? "")&EMP_ID=\(userObjectL?.empid ?? "")&REQUEST_NO=0&USER_ID=KHABEER&DATE_FROM_Str=\(dateFrom)&DATE_TO_Str=\(dateTo)"

        self.showIndicator()

        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: VacationDetailsPeriodBigModel.self) { [self] (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! VacationDetailsPeriodBigModel

                detailsList = []
                detailsList = model.vacationDetails!
                
                self.tableViewConstaintHeight.constant = CGFloat(detailsList.count * 50) + CGFloat(50)
                
                vacationPeriod.text = model.vacPeriod?.vSickvacPeriod
                uilableRestBalance.text = model.vacPeriod?.vRemain
                saveModel.hrsickvacrequest?.availableCredit = model.vacPeriod?.vRemain
                saveModel.hrsickvacrequest?.vacationperiod = model.vacPeriod?.vSickvacPeriod
                saveModel.hrsickvacrequest?.balanceTillNow = model.vacPeriod?.vSickvacPeriod
                saveModel.hrsickvacrequestDt?.numOfDays = model.vacationDetails?[0].numOfDays
                saveModel.hrsickvacrequestDt?.sickvacDeductPers = model.vacationDetails?[0].sickvacDeductPers
                saveModel.hrsickvacrequestDt?.numOfAllDays = model.vacationDetails?[0].numOfAllDays
                
                self.tableView.delegate = self
                self.tableView.dataSource = self
                self.tableView.separatorStyle = .none
                self.tableView.reloadData()
                break
            case .error:
                break
            }
        }
    }
    
    @objc func save()
    {
        
        if dateTo == "" || dateFrom == ""
        {
            AppPopUpHandler.instance.showAlert(messageToDisplay: "Please Choose Date From And Date To")

        }
        else
        {
            showIndicator(true)
            let params = ["HRSICKVACREQUEST":["BRANCHID":saveModel.hrsickvacrequest?.branchid ?? "","REQUEST_NO":"0","REQUESTDATE":saveModel.hrsickvacrequest?.requestdate,"REQUESTDATE_STR_FORMATED":saveModel.hrsickvacrequest?.requestdateStrFormated ?? "","EMP_ID":saveModel.hrsickvacrequest?.empID,"VACATIONSTARTDATE":saveModel.hrsickvacrequest?.vacationstartdate,"VACATIONSTARTDATE_STR_FORMATED":saveModel.hrsickvacrequest?.vacationstartdateStrFormated,"VACATIONENDDATE":saveModel.hrsickvacrequest?.vacationenddate,"VACATIONENDDATE_STR_FORMATED":saveModel.hrsickvacrequest?.vacationenddateStrFormated,"VACBALANCE":saveModel.hrsickvacrequest?.vacbalance ,"VACATIONPERIOD":saveModel.hrsickvacrequest?.vacationperiod,"BALANCE_TILL_NOW":saveModel.hrsickvacrequest?.balanceTillNow,"AVAILABLE_CREDIT":saveModel.hrsickvacrequest?.availableCredit ,"USERID":saveModel.hrsickvacrequest?.userid,"REQUEST_STATUS":saveModel.hrsickvacrequest?.requestStatus,"BUFFER_STATUS":saveModel.hrsickvacrequest?.bufferStatus], "HRSICKVACREQUEST_DT":["SICKVAC_DAY_FROM":saveModel.hrsickvacrequestDt?.sickvacDayFrom,"SICKVAC_DAY_FROM_STR_FORMATED":saveModel.hrsickvacrequestDt?.sickvacDayFromStrFormated,"SICKVAC_DAY_TO":saveModel.hrsickvacrequestDt?.sickvacDayTo,"SICKVAC_DAY_TO_STR_FORMATED":saveModel.hrsickvacrequestDt?.sickvacDayToStrFormated,"SICKVAC_DEDUCT_PERS":saveModel.hrsickvacrequestDt?.sickvacDeductPers,"NUM_OF_DAYS":saveModel.hrsickvacrequestDt?.numOfDays,"NUM_OF_ALL_DAYS":saveModel.hrsickvacrequestDt?.numOfAllDays]] as! [String : Any]


            AppConnectionsHandler.raw(url: AuthUrl.instance.saveSickLeaveVacation(), params: params, headers: nil, type: vacationResponse.self)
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
        
     
          
    }
   

}

extension AskVacationViewController:FSCalendarDelegate,FSCalendarDataSource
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
            let dateFromString = formatter.string(from: (datesRange?.first)!)
            let dateToString = formatter.string(from:  (datesRange?.last)!)
            dateFrom = dateFromString
            dateTo = dateToString
            
            
            
            let formatter1 = DateFormatter()
                formatter1.dateFormat = "dd/MM/yyyy HH:mm:ss"
            let dateFromStringformated = formatter1.string(from: (datesRange?.first)!)
            let dateToStringormated = formatter1.string(from:  (datesRange?.last)!)
            dateFromFormated = dateFromStringformated
            dateToormated = dateToStringormated
            
            saveModel.hrsickvacrequest?.vacationenddate = dateToormated
            saveModel.hrsickvacrequest?.vacationstartdate = dateFromFormated
            saveModel.hrsickvacrequest?.vacationenddateStrFormated =  dateTo
            saveModel.hrsickvacrequest?.vacationstartdateStrFormated = dateFrom
            saveModel.hrsickvacrequestDt?.sickvacDayTo = dateToormated
            saveModel.hrsickvacrequestDt?.sickvacDayFrom = dateFromFormated
            saveModel.hrsickvacrequestDt?.sickvacDayToStrFormated =  dateTo
            saveModel.hrsickvacrequestDt?.sickvacDayFromStrFormated = dateFrom
            
            saveModel.hrsickvacrequest?.requestdate = "29/01/2022 15:46:59"
            saveModel.hrsickvacrequest?.requestdateStrFormated = "29-01-2022 15:46:59"

//
            vacationPeriodValue = String(cal.numberOfDaysBetween( (datesRange?.first)!, and:  (datesRange?.last)!) + 1)
            
            print( String(cal.numberOfDaysBetween( (datesRange?.first)!, and:  (datesRange?.last)!)))
            getVacancies()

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
}
// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let welcome = try? newJSONDecoder().decode(Welcome.self, from: jsonData)

import Foundation

// MARK: - Welcome
struct saveVacationBigModel {
    var hrsickvacrequest: Hrsickvacrequest?
    var hrsickvacrequestDt: HrsickvacrequestDt?

}

// MARK: - Hrsickvacrequest
struct Hrsickvacrequest {
    var branchid, requestNo: String?
    var requestdate, requestdateStrFormated: String?
    var empID: String?
    var vacationstartdate, vacationstartdateStrFormated, vacationenddate, vacationenddateStrFormated: String?
    var vacbalance, vacationperiod, balanceTillNow, availableCredit: String?
    var userid: String?
    var requestStatus, bufferStatus: String?

}

// MARK: - HrsickvacrequestDt
struct HrsickvacrequestDt {
    var sickvacDayFrom, sickvacDayFromStrFormated, sickvacDayTo, sickvacDayToStrFormated: String?
    var sickvacDeductPers, numOfDays, numOfAllDays: String?
}
