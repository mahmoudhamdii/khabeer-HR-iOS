//
//  HomeViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/23/21.
//

import UIKit
import MOLH

class HomeViewController: UIViewController {

    @IBOutlet weak var lblWelcome: UILabel! {
        didSet {
            let txt  = MOLHLanguage.isArabic() ? "اهلا، ":"Welcome, "
            lblWelcome.title(txt)
            lblWelcome.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var btnlLogout: UIButton!{
        didSet {
            let txt = MOLHLanguage.isArabic() ? "خروج":"Logout"
            btnlLogout.text(txt)
            btnlLogout.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var btnChange: UIButton!{
        didSet {
            let txt = MOLHLanguage.isArabic() ? "تغيير اللغة":"Change Language"
            btnChange.text(txt)
            btnChange.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var ClerkImage: UIImageView!
    @IBOutlet weak var labelName: UILabel!{
        didSet {
            labelName.setSemiBoldFont(.s15)
        }
    }
    @IBOutlet weak var collectionView: UICollectionView!
    
    var imageURLObjectL:imageClerk?
    var HomeCellData = [homeCellModel]()
    var userObjectL = UserDefaults.standard.getUser()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        labelName.text = userObjectL?.getEmpName()
        getData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = true
        disableBackGesture()
    }

    @IBAction func logout(_ sender: Any) {
        UserDefaults.standard.setUser(nil)
        navigationController?.popToRootViewController(animated: true)
    }
    
    @IBAction func changeLan(_ sender: Any) {
        if #available(iOS 13.0, *) {
              openSettings()
        } else {
            MOLH.setLanguageTo(MOLHLanguage.currentAppleLanguage() == "en" ? "ar" : "en")
            MOLH.reset()
        }

    }
    
    func getData() {
//        showIndicator(true)
      let url =  "\(AuthUrl.instance.get_emp_pic())?emp_id=\(userObjectL?.empid ?? "")"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: imageClerk.self) { [self] (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! imageClerk
                self.imageURLObjectL = model
                let stringWithOutImagesStore =  self.imageURLObjectL?.empPicPath?.replacingOccurrences(of: "ImagesStore", with: "")
                
//                let str = "\(sedraIPLocal().BASE_URLHome)/\(self.imageURLObjectL?.baseURL ?? "")\(stringWithOutImagesStore ?? "")"
                let str1 = "str".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
                
                print("str")
                print(str1 ?? "")
//                http://192.168.1.235/MobileApi//primecaretest/ImagesStore%5C/377054ed-60f0-44c7-1213-4fa5aa69108b/21c611c3-90f0-4b9c-8470-a340e1b52500.jpg
//                http://192.168.1.235/primecaretest/ImagesStore/377054ed-60f0-44c7-1213-4fa5aa69108b/21c611c3-90f0-4b9c-8470-a340e1b52500.jpg
               
                let url =  URL(string:str1 ?? "" )
                self.ClerkImage.kf.setImage(with:url )

                
                
                break
            case .error:
//                AppPopUpHandler.instance.showAlert(messageToDisplay: "There Is No Vacations")
               
                break
            }
        }
    }
    
    func fillarrayHomeModel(Object:homeCellModel)  {
        HomeCellData.append(Object)
    }
}

extension UIViewController {
    func openSettings() {
        openLink(UIApplication.openSettingsURLString)
    }

    func makeCall(to number: String) {
        openLink("tel://\(number)")
    }

    func openLink(_ link: String) {
        let app = UIApplication.shared
        guard let url = URL(string: link) else {
            return print(#function, "error in settings url.")
        }
        app.open(url, options: .init())
    }
}
