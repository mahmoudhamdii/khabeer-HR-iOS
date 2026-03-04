//
//  UserDefaultsExtensions.swift
//  MariaTradeSwift
//
//  Created by Mohamed Elmaazy on 2/4/20.
//  Copyright © 2020 Mohamed Elmaazy. All rights reserved.
//

import Foundation

extension UserDefaults {
    
    func setFirebaseToken(_ token: String) {
        UserDefaults.standard.set(token, forKey: "pushToken")
    }
    
    func getFirebaseToken() -> String {
        return UserDefaults.standard.object(forKey: "pushToken") as? String ?? ""
    }
    
    func setInternetUser(_ user: String) {
        UserDefaults.standard.set(user, forKey: "internetUser")
    }
    
    func getInternetUser() -> String {
        return UserDefaults.standard.object(forKey: "internetUser") as? String ?? ""
    }
    
    func setInternetPassword(_ password: String) {
        UserDefaults.standard.set(password, forKey: "internetPassword")
    }
    
    func getInternetPassword() -> String {
        return UserDefaults.standard.object(forKey: "internetPassword") as? String ?? ""
    }
    
    func setUser(_ user: UserLoginResponse?) {
        UserDefaults.standard.encode(for: user, using: "SavedPerson")
    }
    
    func setPassword(_ pass: String) {
        UserDefaults.standard.set(pass, forKey: "user_password")
    }
    
    func setUserID(_ id: String) {
        UserDefaults.standard.set(id, forKey: "user_id")
    }
    
    func getUserID() -> String {
        UserDefaults.standard.string(forKey: "user_id") ?? ""
    }
    
    func getPassword() -> String {
        UserDefaults.standard.string(forKey: "user_password") ?? ""
    }
            
    func getUser() -> UserLoginResponse? {
        return UserDefaults.standard.decode(for: UserLoginResponse.self, using: "SavedPerson")
    }
    
    func decode<T : Codable>(for type : T.Type, using key : String) -> T? {
        let defaults = UserDefaults.standard
        guard let data = defaults.object(forKey: key) as? Data else {return nil}
        let decodedObject = try? PropertyListDecoder().decode(type, from: data)
        return decodedObject
    }

    func encode<T : Codable>(for type : T, using key : String) {
        let defaults = UserDefaults.standard
        let encodedData = try? PropertyListEncoder().encode(type)
        defaults.set(encodedData, forKey: key)
        defaults.synchronize()
    }
}
