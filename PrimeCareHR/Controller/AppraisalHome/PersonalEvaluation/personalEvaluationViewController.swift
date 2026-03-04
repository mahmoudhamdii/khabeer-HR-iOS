//
//  personalEvaluationViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/24/21.
//

import UIKit
import PopupDialog
import DropDown

class personalEvaluationViewController: UIViewController {

    @IBOutlet weak var evaluationNameLabel: UILabel! {
        didSet {
            evaluationNameLabel.setSemiBoldFont(.s16)
        }
    }
    @IBOutlet weak var evaluationTypeLabel: UILabel!{
        didSet {
            evaluationTypeLabel.setSemiBoldFont(.s16)
        }
    }
    @IBOutlet weak var evaluationName: UIView!
    @IBOutlet weak var evaluationType: UIView!
    @IBOutlet weak var transDateCliked: RoundUIView!
    
    
    @IBOutlet weak var startCliked: RoundUIView!
    @IBOutlet weak var endCliked: RoundUIView!
    

    @IBOutlet weak var transDateLabel: UILabel! {
        didSet {
            transDateLabel.setSemiBoldFont(.s16)
        }
    }
    
    @IBOutlet weak var StartDateLabel: UILabel!{
        didSet {
            StartDateLabel.setSemiBoldFont(.s16)
        }
    }
    @IBOutlet weak var endDateLabel: UILabel!{
        didSet {
            endDateLabel.setSemiBoldFont(.s16)
        }
    }

   var  evalutionNAmenumber = ""
    var allOptionsIsEvaluated = false
    var evaluationNameDrop = DropDown()
    var evaluationTypeDrop = DropDown()
    
    var evaliuationMethodCode = ""
    
    
    var transBool = false
    var startBool = false
    var endBool = false
    
    var transString = ""
    var startString = ""
    var endString = ""
    
    var evaliutorType = ""



    var previewType = ""
    
    var arrayOfOptions = [modelOfSAveOptions]()
    var userObjectL:UserLoginResponse?
    var personalEvaluationModelObject:personalEvaluationModel?
    var  get_appraisal_itemsModelObject:get_appraisal_itemsModel?
    override func viewDidLoad() {
        super.viewDidLoad()
        settuoUI()
    }
    @objc func openDatePickedPopup()
    
    
    
    {
        
        transBool = true
        startBool = false
        endBool = false
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
        
    }
    
    @objc func openDatePickedPopupstart()
    {
        transBool = false
        startBool = true
        endBool = false
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
        
    }
    @objc func openDatePickedPopupEnd()
    {
        transBool = false
        startBool = false
        endBool = true
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)
        
    }
    
    @objc func evaluationTypeFunc()
    {
        evaluationTypeDrop.show()
        evaluationTypeDrop.backgroundColor = #colorLiteral(red: 0.2412615716, green: 0.3087390363, blue: 0.6985724568, alpha: 1)
        evaluationTypeDrop.textColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        evaluationTypeDrop.animationduration = 0.5
        evaluationTypeDrop.selectionAction = { [unowned self] (index: Int, item: String) in
            self.evaluationTypeLabel.text =   self.personalEvaluationModelObject? .appraisaltype[index].nameEn
        }
 
    }
    @objc func evaluationNameFunc()
    {
        evaluationNameDrop.show()
        evaluationNameDrop.backgroundColor = #colorLiteral(red: 0.2412615716, green: 0.3087390363, blue: 0.6985724568, alpha: 1)
        evaluationNameDrop.textColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        evaluationNameDrop.animationduration = 0.5
        
        evaluationNameDrop.selectionAction = { [unowned self] (index: Int, item: String) in
            self.evaluationNameLabel.text =   self.personalEvaluationModelObject? .appraisalcodes[index].displayNameEn
            
            
            evaliuationMethodCode = self.personalEvaluationModelObject?.appraisalcodes[index].id ?? ""
      
            
            self.previewType = (self.personalEvaluationModelObject?.appraisalcodes[index].previewType!)!
            if self.personalEvaluationModelObject?.appraisalcodes[index].previewType! == "1"
            {
                getAppraisalAsnwers(AppraisalCode: self.personalEvaluationModelObject? .appraisalcodes[index].id ?? "", EvaliuationName: self.personalEvaluationModelObject? .appraisalcodes[index].displayNameEn ?? "")
            }
            else
            {
                getAppraisalAsnwersSlider(AppraisalCode: self.personalEvaluationModelObject? .appraisalcodes[index].id ?? "", EvaliuationName: self.personalEvaluationModelObject? .appraisalcodes[index].displayNameEn ?? "")
            }
            
        }
    }
 
    func getData() {
        showIndicator()
        let url =  "\(AuthUrl.instance.load_emloyee_evaulation())?BRANCH_ID=\( userObjectL?.defaultbranch ?? "")&USERID=\(userObjectL?.name ?? "")&FLAG=1&SERIAL=0&EMP_ID=0"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: personalEvaluationModel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! personalEvaluationModel
                
                self.personalEvaluationModelObject = model
                self.evaluationNameDrop.dataSource = model.appraisalcodes.map{$0.displayNameEn ?? ""}
                self.evaluationTypeLabel.text = model.appraisaltype[0].nameEn
                
                self.evaluationNameLabel.text = model.appraisalcodes[0].displayNameEn
                self.evaluationTypeDrop.dataSource = model.appraisaltype.map{$0.nameEn ?? ""}
                
                
              
                break
            case .error:
                break
            }
        }
    }
    

    func getAppraisalAsnwers(AppraisalCode:String,EvaliuationName:String) {
        showIndicator()
        let url =  "\(AuthUrl.instance.get_appraisal_items())?BranchID=\( userObjectL?.defaultbranch ?? "")&AppraisalCode=\(AppraisalCode )&employeeId=\(userObjectL?.empid ?? "")"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: get_appraisal_itemsModel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! get_appraisal_itemsModel
                self.get_appraisal_itemsModelObject = model
                let vc  = EvaluationPopupViewController(EvaluationItemList: self.get_appraisal_itemsModelObject, EvaluationName: EvaliuationName)
                vc.priViewType = self.previewType
                vc.delegate = self
                AppPopUpHandler.instance.openPopup(container: self, vc: vc)
                break
            case .error:
                break
            }
        }
    }
    
    func getAppraisalAsnwersSlider(AppraisalCode:String,EvaliuationName:String) {
        showIndicator()
        let url =  "\(AuthUrl.instance.get_appraisal_items())?BranchID=\( userObjectL?.defaultbranch ?? "")&AppraisalCode=\(AppraisalCode )&employeeId=\(userObjectL?.empid ?? "")"
      
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: get_appraisal_itemsModel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! get_appraisal_itemsModel
                self.get_appraisal_itemsModelObject = model
                let vc  = EvaluationPopupViewController(EvaluationItemList: self.get_appraisal_itemsModelObject, EvaluationName: EvaliuationName)
                vc.delegate = self
                AppPopUpHandler.instance.openPopup(container: self, vc: vc)
                break
            case .error:
                break
            }
        }
    }


    @IBAction func nextCliked(_ sender: Any) {
        guard startString != "" else {
            AppPopUpHandler.instance.showAlert(messageToDisplay: "Please Chosse Start Date")
            return
        }
        guard endString != "" else {
            AppPopUpHandler.instance.showAlert(messageToDisplay: "Please Chosse End Date")
            return
        }
        guard transString != "" else {
            AppPopUpHandler.instance.showAlert(messageToDisplay: "Please Chosse Trans Date")
            return
        }
        var arrayOfITEMVAL = [String?]()
        for (inedx,item) in arrayOfOptions.enumerated() {
            arrayOfITEMVAL.append(arrayOfOptions[inedx].ITEMVAL as? String)
        }
        let  vc = EvaluationLastViewController()
        var arrayOfSAveOptioness = [modelOfSAveOptions]()
        if let data = UserDefaults.standard.value(forKey:"SavedStringArraylist") as? Data {
            arrayOfSAveOptioness = try! PropertyListDecoder().decode(Array<modelOfSAveOptions>.self, from: data)
        }
        vc.EVALMETHODCODE = evaliuationMethodCode
        vc.evalutionNAmenumber = evalutionNAmenumber
        vc.EVALSTARTDATE_STR_FORMATED = startString
        vc.EVALENDDATE_STR_FORMATED = endString
        vc.TRANSDATE_STR_FORMATED = transString
        vc.arrayOfOptions = arrayOfSAveOptioness
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
extension personalEvaluationViewController
{

    func settuoUI()  {
        evaluationNameDrop.anchorView = evaluationName
        evaluationTypeDrop.anchorView = evaluationType
        evaluationType.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(evaluationTypeFunc)))
        transDateCliked.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openDatePickedPopup)))
        
        startCliked.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openDatePickedPopupstart)))
        endCliked.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openDatePickedPopupEnd)))
        evaluationName.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(evaluationNameFunc)))
        let defaults = UserDefaults.standard
        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                
                getData()

            }
        }
        self.navigationController?.navigationBar.isHidden = false

    }
}
extension personalEvaluationViewController: DataPickerPopupDelegate {
    
    func timeDidAdded(day: Int, month: Int, year: Int) {
      let  selectedDate = "\(year)/\(month)/\(day)"
        
        
        if transBool == true
        {
            self.transDateLabel.text = selectedDate

        }
        
        if startBool == true
        {
            self.StartDateLabel.text = selectedDate
        }
        if endBool == true
        {
            self.endDateLabel.text = selectedDate

        }
      
    }
    func returnDate(date: Date) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
        formatter.locale = Locale(identifier: "en")
        let myString = formatter.string(from: date)
     
        
        
        
        if transBool == true
        {
           transString = myString
        }
        
        if startBool == true
        {
            startString = myString

        }
        if endBool == true
        {
            endString = myString

        }

    }
}


extension personalEvaluationViewController:fromEvaliation
{
    
    func fromEvaliation(Array:[modelOfSAveOptions])  {
        let vc:EvaluationLastViewController = EvaluationLastViewController()
        
        arrayOfOptions = Array

//        vc.arrayOfDicOptions = Array
        
//        self.navigationController?.pushViewController(vc, animated: true)
//
    }
    
}

