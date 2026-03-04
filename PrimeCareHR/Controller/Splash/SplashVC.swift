//
//  ViewController.swift
//  PrimeCareHR
//
//  Created by mohamed elmaazy on 3/23/21.
//
//197.50.215.42:210

import UIKit

class SplashVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var textFieldUser: UITextField!
    @IBOutlet weak var textFieldPassword: UITextField!
    @IBOutlet weak var viewLogin: RoundUIView!
    
    var apiCalled = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewLogin.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(checkLogin)))
        textFieldUser.text = UserDefaults.standard.getInternetUser()
        textFieldPassword.text = UserDefaults.standard.getInternetPassword()
        #if DEBUG
        textFieldUser.text = "mohamed.maazi"
        textFieldPassword.text = "P@$$w0rd"
        #endif
        UserDefaults.standard.removeObject(forKey: "SavedPerson")
    }
    
    override func viewWillAppear(_ animated: Bool) {
//        let internetUser = UserDefaults.standard.getInternetUser()
//        let internetPassword = UserDefaults.standard.getInternetPassword()
//        if internetUser != "" && internetUser != "" {
            scrollView.isHidden = true
//            login(user: internetUser, password: internetPassword
//        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            if UserDefaults.standard.getUser() != nil {
                self.navigationController?.pushViewController(HomeViewController(), animated: true)
            } else {
                self.navigationController?.pushViewController(LoginVC(), animated: true)
            }
        }
    }
    
    @objc func checkLogin() {
        if textFieldUser.text == "" {
            OPEN_HINT_POPUP(container: self, message: "Please enter the internet user")
        } else if textFieldPassword.text == "" {
            OPEN_HINT_POPUP(container: self, message: "Please enter the internet password")
        } else {
            showIndicator()
            login(user: textFieldUser.text!, password: textFieldPassword.text!)
        }
    }
    
    func login(user: String, password: String) {
//        showIndicator()
        let parameters = "username1=\(user)&username=\(user.toBase64())&password1=\(password)&password=\(password.toBase64())&actionType=umlogin&userIpMac=.&language=0"
        let postData =  parameters.data(using: .utf8)

        var request = URLRequest(url: URL(string: "Https://197.50.197.110:8887")!,timeoutInterval: Double.infinity)
        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        request.httpMethod = "POST"
        request.httpBody = postData
        print("Https://197.50.197.110:8887")
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                self.showIndicator(false)
            }
            guard let data = data else {
                print(String(describing: error))
                DispatchQueue.main.async {
                    self.scrollView.isHidden = false
                    OPEN_HINT_POPUP(container: self, message: error?.localizedDescription ?? "Error in connection")
                    print("http://197.50.197.110:8887: Data is null")
                }
                return
            }
            if let html = String(data: data, encoding: .ascii) {
                let firstArr = html.components(separatedBy: "<title>")
                let secondArr = firstArr.last?.components(separatedBy: "</title>")
                let result = secondArr?.first
                if result ?? "" == "" {
                    DispatchQueue.main.async {
                        self.scrollView.isHidden = false
                        OPEN_HINT_POPUP(container: self, message: "Error in parsing")
                        print("http://197.50.197.110:8887: Fail in parsing")
                    }
                } else {
                    switch result ?? "" {
                    case "User is online":
                        print("http://197.50.197.110:8887: Sucess")
                        UserDefaults.standard.setInternetUser(user)
                        UserDefaults.standard.setInternetPassword(password)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                            self.navigationController?.navigationBar.isHidden = true
                            if UserDefaults.standard.getUser() != nil {
                                self.navigationController?.pushViewController(HomeViewController(), animated: true)
                            } else {
                                self.navigationController?.pushViewController(LoginVC(), animated: true)
                            }
                         }
                        break
                    default:
                        DispatchQueue.main.async {
                            print("http://197.50.197.110:8887: Fail in default")
                            if self.apiCalled {
                                self.scrollView.isHidden = false
                                OPEN_HINT_POPUP(container: self, message: "Login faild")
                            } else {
                                self.apiCalled = true
                                self.login(user: user, password: password)
                            }
                        }
                        break
                    }
                }
            } else {
                DispatchQueue.main.async {
                    self.scrollView.isHidden = false
                    OPEN_HINT_POPUP(container: self, message: "Error in parsing")
                    print("http://197.50.197.110:8887: Fail in html parsing")
                }
            }
        }

        task.resume()
    }
}

extension String {

    func fromBase64() -> String? {
        guard let data = Data(base64Encoded: self) else {
            return nil
        }

        return String(data: data, encoding: .utf8)
    }

    func toBase64() -> String {
        return Data(self.utf8).base64EncodedString()
    }

}
