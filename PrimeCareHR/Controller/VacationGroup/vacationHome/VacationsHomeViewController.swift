//
//  VacationsHomeViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/3/21.
//

import UIKit

class VacationsHomeViewController: UIViewController {

    @IBOutlet weak var toDateLabel: UILabel!{
        didSet{
            toDateLabel.setRegularFont(.s15)
        }
    }
    @IBOutlet weak var fromDateLabel: UILabel!{
        didSet{
            fromDateLabel.setRegularFont(.s15)
        }
    }
    @IBOutlet weak var vacationRequestList: UITableView!
    @IBOutlet weak var ToDate: UIView!
    @IBOutlet weak var fromDate: UIView!
    var userObjectL:UserLoginResponse?
    
    var vacationsModel:vacationModelList?
    
    var dateFrom = ""
    var dateTo = ""
    var dateFromBool = false
    var dateToBool = false

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        self.title = ""
    }
}

extension VacationsHomeViewController: DataPickerPopupDelegate {
    
    func timeDidAdded(day: Int, month: Int, year: Int) {
      let  selectedDate = "\(year)/\(month)/\(day)"
        
        if dateFromBool == true
        {
            self.fromDateLabel.text = selectedDate

        }
        if dateToBool == true
        {
            self.toDateLabel.text = selectedDate

        }
      
    }
    
    func returnDate(date: Date) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        let myString = formatter.string(from: date)
        
        
        if dateFromBool == true
        {
            dateFrom = myString

        }
        if dateToBool == true
        {
            dateTo = myString

        }
        getData()

    }
    
  
}
