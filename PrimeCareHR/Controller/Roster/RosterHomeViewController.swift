//
//  RosterHomeViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/3/21.
//

import UIKit

class RosterHomeViewController: UIViewController {

    @IBOutlet weak var thereISNoRota: UILabel!{
        didSet {
            thereISNoRota.setBoldFont(.s22)
        }
    }
    @IBOutlet weak var labelDate: UILabel!{
        didSet {
            labelDate.setRegularFont(.s15)
        }
    }
    @IBOutlet weak var dateView: UIView!
    var userObjectL:UserLoginResponse?
    var DateDay = ""
    
    
    var modelRoster :RosterModel?

    @IBOutlet weak var rosterTableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        startRoster()
        setupUI()
      
    }
    func getData() {
        showIndicator(true)

        let url =  "\(AuthUrl.instance.loadRoaster())?RosterDate_str=\(DateDay)&BranchID=\( userObjectL?.defaultbranch ?? "")&EmpID=\(userObjectL?.empid ?? "")&UserID=\(userObjectL?.name ?? "")"

        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: RosterModel.self) { (status, model, error) in
            switch status {
            case .sucess:
                let model = model as! RosterModel
              
                self.modelRoster = model
                print("self.modelRoster?.roster.count")
                print(self.modelRoster?.roster.count)
          
                
                self.rosterTableView.reloadData()
                if self.modelRoster?.roster.count  == 0
                {
                   self.thereISNoRota.isHidden = false
                }
                   else
                {
                   self.thereISNoRota.isHidden = true

                }
                self.showIndicator(false)

                break
            case .error:
                break
            }
        }
    }


    
}
extension RosterHomeViewController: DataPickerPopupDelegate {
    
    func timeDidAdded(day: Int, month: Int, year: Int) {
      let  selectedDate = "\(year)/\(month)/\(day)"
        self.labelDate.text = selectedDate
      
    }
    
    func returnDate(date: Date) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
        let myString = formatter.string(from: date)
        DateDay = myString
        getData()
    }
    
    func startRoster()  {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
        let myString = formatter.string(from: Date())
        DateDay = myString
        self.labelDate.text = DateDay
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "MM/yyyy "
        let myString1111 = formatter1.string(from: Date())
        self.labelDate.text = myString1111
    }
}
