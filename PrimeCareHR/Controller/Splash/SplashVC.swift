//
//  ViewController.swift
//  PrimeCareHR
//
//  Created by mohamed elmaazy on 3/23/21.
//
//197.50.215.42:210
//
//  SplashVC.swift
//  PrimeCareHR
//

import UIKit

class SplashVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var textFieldUser: UITextField!
    @IBOutlet weak var textFieldPassword: UITextField!
    @IBOutlet weak var viewLogin: RoundUIView!

    var apiCalled = false

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        checkForForceUpdate()
    }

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
        super.viewWillAppear(animated)
        scrollView.isHidden = true
    }

    // MARK: - Force Update Logic

    private func checkForForceUpdate() {

        guard let bundleId = Bundle.main.bundleIdentifier else { return }

        let urlString = "https://itunes.apple.com/lookup?bundleId=\(bundleId)"
        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in

            if let error = error {
                print("Update Check Error:", error.localizedDescription)
            }

            guard let data = data else {
                print("No data from Apple API")
                return
            }

            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let results = json["results"] as? [[String: Any]],
               let storeVersion = results.first?["version"] as? String,
               let trackUrl = results.first?["trackViewUrl"] as? String {

                let currentVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "0"
                let currentBuild = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "0"

                print("Current Version:", currentVersion)
                print("Current Build:", currentBuild)
                print("Store Version:", storeVersion)

                let needUpdate = currentVersion.compare(storeVersion, options: .numeric) == .orderedAscending

                DispatchQueue.main.async {

                    if needUpdate {
                        print("⚠️ Update Required")
                        self.showForceUpdatePopup(trackUrl: trackUrl)
                    } else {
                        print("✅ App is up to date")
                        self.proceedToApp()
                    }

                }
            }

        }.resume()
    }

    private func showForceUpdate(trackUrl: String) {

        // نخفي كل عناصر الـ login
        self.scrollView.isHidden = true
        self.viewLogin.isHidden = true
        self.textFieldUser.isHidden = true
        self.textFieldPassword.isHidden = true

        // رسالة تحديث
        let label = UILabel()
        let message = LanguageManager.isArabic() ? "يرجى تحديث التطبيق لمتابعة الاستخدام":"You Must Update App"
        label.text = message
        label.textAlignment = .center
        label.numberOfLines = 0
        label.frame = CGRect(x: 20, y: self.view.center.y - 50, width: self.view.frame.width - 40, height: 100)
        view.addSubview(label)

        // زر Update
        let update = LanguageManager.isArabic() ? "تحديث التطبيق":"Update The App"
        let button = UIButton(type: .system)
        button.setTitle("تحديث التطبيق", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 18)
        button.frame = CGRect(x: 50, y: self.view.center.y + 70, width: view.frame.width - 100, height: 50)
        button.addTarget(self, action: #selector(openAppStore(_:)), for: .touchUpInside)
        view.addSubview(button)

        // تخزين رابط التطبيق في button
        button.accessibilityHint = trackUrl
    }

    @objc private func openAppStore(_ sender: UIButton) {
        if let urlStr = sender.accessibilityHint,
           let url = URL(string: urlStr.replacingOccurrences(of: "https://", with: "itms-apps://")) {
            UIApplication.shared.open(url)
        }
    }

    private func proceedToApp() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            if UserDefaults.standard.getUser() != nil {
                self.navigationController?.pushViewController(HomeViewController(), animated: true)
            } else {
                self.navigationController?.pushViewController(LoginVC(), animated: true)
            }
        }
    }

    // MARK: - Login Logic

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
        let parameters = "username1=\(user)&username=\(user.toBase64())&password1=\(password)&password=\(password.toBase64())&actionType=umlogin&userIpMac=.&language=0"
        let postData = parameters.data(using: .utf8)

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
                    }
                } else {
                    switch result ?? "" {
                    case "User is online":
                        print("Login Success")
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
                    default:
                        DispatchQueue.main.async {
                            if self.apiCalled {
                                self.scrollView.isHidden = false
                                OPEN_HINT_POPUP(container: self, message: "Login failed")
                            } else {
                                self.apiCalled = true
                                self.login(user: user, password: password)
                            }
                        }
                    }
                }
            } else {
                DispatchQueue.main.async {
                    self.scrollView.isHidden = false
                    OPEN_HINT_POPUP(container: self, message: "Error in parsing")
                }
            }
        }
        task.resume()
    }
}

extension String {
    func fromBase64() -> String? {
        guard let data = Data(base64Encoded: self) else { return nil }
        return String(data: data, encoding: .utf8)
    }
    func toBase64() -> String {
        return Data(self.utf8).base64EncodedString()
    }
}
extension SplashVC {

    func showForceUpdatePopup(trackUrl: String) {

        let message = LanguageManager.isArabic() ? "يرجى تحديث التطبيق لمتابعة الاستخدام":"You Must Update App"
        OPEN_HINT_POPUP(container: self,
                        message: message,
                        dismiss: false) {

            // App Store 
            let urlStr = trackUrl.replacingOccurrences(of: "https://", with: "itms-apps://")
            if let url = URL(string: urlStr) {
                UIApplication.shared.open(url)
            }

        }
    }
}
