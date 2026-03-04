//
//  DatePickerPopupViewController.swift
//  ElMqraaStudent
//
//  Created by Mohamed on 14/08/2022.
//

import UIKit

typealias DatePickerPopupClosure = (Int, Int, Int, Date) -> Void

func OPEN_DATE_PICKER_POPUP(container: UIViewController, date: Date? = nil, minDate: Date? = nil, maxDate: Date? = nil, closure: @escaping DatePickerPopupClosure) {
    let vc = DatePickerPopupViewController(date: date, minDate: minDate, maxDate: maxDate)
    vc.closure = { (day, month, year, date) in
        vc.dismiss(animated: false) {
            closure(day, month, year, date)
        }
    }
    vc.modalPresentationStyle = .overFullScreen
    container.present(vc, animated: false)
}

class DatePickerPopupViewController: UIViewController {

    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var viewBackground: UIView!
    
    var closure: DatePickerPopupClosure?
    var date: Date?
    var minDate: Date?
    var maxDate: Date?
    
    init(date: Date?, minDate: Date? = nil, maxDate: Date? = nil) {
        super.init(nibName: "DatePickerPopupViewController", bundle: nil)
        self.date = date
        self.minDate = minDate
        self.maxDate = maxDate
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .fromHex(hex: "000000", alpha: 0.25)
        self.view.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(closePopup)))
        viewBackground.addGestureRecognizer(UITapGestureRecognizer(target: self, action: nil))
        
        datePicker.date = date ?? Date()
        datePicker.locale = Locale.init(identifier: "en")
        datePicker.minimumDate = minDate
        datePicker.maximumDate = maxDate
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewBackground.popIn()
    }
    
    @objc func closePopup() {
        viewBackground.popOut()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            guard let self = self else { return }
            self.dismiss(animated: false, completion: nil)
        }
    }

    @IBAction func ok(_ sender: Any) {
        let date = datePicker.date
        let components = Calendar.current.dateComponents([.day, .month, .year], from: date)
        let day = components.day!
        let month = components.month!
        let year = components.year!
        viewBackground.popOut()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            guard let self = self else { return }
            self.closure?(day, month, year, date)
        }
    }
}
