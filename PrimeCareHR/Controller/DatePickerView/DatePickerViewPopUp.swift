//
//  AddTimePopupViewController.swift
//  KiddowzNursery
//
//  Created by Mohamed Elmaazy on 4/12/20.
//  Copyright © 2020 Mohamed Hossam Khedr. All rights reserved.
//

import UIKit

@objc protocol DataPickerPopupDelegate {
    func timeDidAdded(day: Int, month: Int, year: Int)
    
    @objc optional func returnDate(date:Date)

}

class DatePickerViewPopUp: UIViewController {

    @IBOutlet weak var picker: UIDatePicker!
    @IBOutlet weak var btnAdd: UIButton!{
        didSet {
            btnAdd.setSemiBoldFont(.s18)
        }
    }
    
    var delegate: DataPickerPopupDelegate?
    
    static var operation = false
    
    static var fromRedisteration = false

    
    override func viewDidLoad() {
        super.viewDidLoad()
//        picker.backgroundColor = .clear
        picker.datePickerMode = .date
        picker.setDate(Date(), animated: true)
        if #available(iOS 14.0, *) {
            picker.preferredDatePickerStyle = .wheels
        } else {
            // Fallback on earlier versions
        }
        btnAdd.layer.cornerRadius = getRatio(11)
        btnAdd.titleLabel?.font = btnAdd.titleLabel?.font.withSize(20)
//        btnAdd.setTitle(OK.localize, for: .normal)
        
        
        if DatePickerViewPopUp.fromRedisteration == true
        {
            picker.maximumDate = Date()
        }
        else
        {
            if DatePickerViewPopUp.operation ==  true
            {
//                picker.minimumDate = Date()
                picker.maximumDate = Date()

            }
            else
            {

            }
            
        }
      
   

    }

    @IBAction func add(_ sender: Any) {
        let date = picker.date
        let components = Calendar.current.dateComponents([.day, .month, .year], from: date)
        let day = components.day!
        let month = components.month!
        let year = components.year!
        delegate?.timeDidAdded(day: day, month: month, year: year)
        delegate?.returnDate?(date: date)
        dismiss(animated: true, completion: nil)
    }
}


