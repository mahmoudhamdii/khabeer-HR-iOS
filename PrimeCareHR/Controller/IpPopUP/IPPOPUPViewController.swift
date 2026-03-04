//
//  IPPOPUPViewController.swift
//  PrimeCareHR
//
//  Created by Mustafa Ahmed on 04/07/2021.
//

import UIKit
import SwiftyCodeView

class IPPOPUPViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var done: UIButton!{
        didSet {
            done.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var fourhText: UITextField!{
        didSet {
            fourhText.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var thirdText: UITextField!{
        didSet {
            thirdText.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var secondText: UITextField!{
        didSet {
            secondText.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var firstText: UITextField!{
        didSet {
            firstText.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var codeView: SwiftyCodeView!
    override func viewDidLoad() {
        super.viewDidLoad()

        firstText.delegate = self
        secondText.delegate = self
        thirdText.delegate = self
        fourhText.delegate = self
        done.isEnabled = false
        done.alpha = 0.6
        firstText.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
        secondText.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
        thirdText.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
        fourhText.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
        // Do any additional setup after loading the view.
    }
    @objc func textFieldDidChange(_ textField: UITextField) {
        if firstText.text != "" && secondText.text != "" && thirdText.text != "" && fourhText.text != ""
        {
            done.isEnabled = true
            done.alpha = 1
        }
        else
        {
            done.isEnabled = false
            done.alpha = 0.6
        }
        
    }

    @IBAction func doneCliked(_ sender: Any) {
      
        print("\(firstText.text ?? "").\(secondText.text ?? "").\(thirdText.text ?? "").\(fourhText.text ?? "")")
//        UserDefaults.standard.setIP("\(firstText.text ?? "").\(secondText.text ?? "").\(thirdText.text ?? "").\(fourhText.text ?? "")")
        
        mz_dismissFormSheetController(animated: true, completionHandler: nil)
        
    }

  
}

