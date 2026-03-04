//
//  ClerkListViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/5/21.
//

import UIKit

protocol fromClerkList {
    func fromClerkListFunc(clerkObject:EmployeesRow?)
}

class ClerkListViewController: UIViewController {

    @IBOutlet weak var clerkTableViewList: UITableView!
    @IBOutlet weak var textFieldSearch: UITextField!{
        didSet {
            textFieldSearch.setSemiBoldFont(.s16)
        }
    }
    @IBOutlet weak var btnSearch: UIButton!{
        didSet {
            btnSearch.setSemiBoldFont(.s16)
        }
    }
    
    var userObjectL:UserLoginResponse?
    var isLoadingStarted = true
    var patigantionFinished = true
    var fromEvalutionHome = false
    var evalutionNAme = ""
    var evalutionNAmenumber = ""
    var delegate:fromClerkList?
    var page = 1
    var indexFrom = 1
    var indexTo = 30
//    var ListOfClerkObject = ListOfClerkModel()
    var arrayEmployees = [EmployeesRow]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        initViews()
    }
    
    func initViews() {
        self.navigationController?.navigationBar.isHidden = false
        btnSearch.layer.cornerRadius = 8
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
        showIndicator()
        let url =  "\(AuthUrl.instance.PersonalController())?BRANCHID=\( userObjectL?.defaultbranch ?? "")&USER_ID=\(userObjectL?.customUsername ?? "")&INDEX_FROM=\(indexFrom)&INDEX_TO=\(indexTo)&SEARCH_TEXT=\(textFieldSearch.text ?? "")"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: ListOfClerkModel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! ListOfClerkModel
                self.arrayEmployees.append(contentsOf: (model.root?.employees!.employeesRow)!)
                if self.arrayEmployees[0].pagesCount ?? "" == String(self.arrayEmployees.count) {
                    self.patigantionFinished = false
                }
                self.clerkTableViewList.reloadData()
                break
            case .error:
                break
            }
        }
    }
    @IBAction func search(_ sender: Any) {
        page = 1
        indexFrom = 1
        indexTo = 30
        arrayEmployees.removeAll()
        clerkTableViewList.reloadData()
        getData()
    }
}
