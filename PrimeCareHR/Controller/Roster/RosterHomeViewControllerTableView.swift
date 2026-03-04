//
//  RosterHomeViewControllerTableView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/3/21.
//

import Foundation
import UIKit
extension RosterHomeViewController:UITableViewDelegate,UITableViewDataSource
{
    
  
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  self.modelRoster?.roster.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RosterCell") as? RosterCell
        
        cell?.agazaLAbel.text = self.modelRoster?.roster[indexPath.row].attmethodoendesc ?? ""
        cell?.dateLabel.text = self.modelRoster?.months[indexPath.row].daynoNameEn ?? ""
        cell?.offLabel.text = self.modelRoster?.roster[indexPath.row].attmethodalias ?? ""

        cell?.backgroundColor = UIColor.fromHex(hex: self.modelRoster?.roster[indexPath.row].attmethodcolor ?? "")
        

//
//        let hexColors = ["6909A1", "7552D1", "59B0DC", "62E3CC"]
//
//        let gradientColors = hexColors.map{ UIColor(hexString:$0).cgColor }ui
        #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)

        return cell!

    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
    func setupUI()  {
        rosterTableView.register(UINib(nibName: "RosterCell", bundle: nil), forCellReuseIdentifier: "RosterCell")
        rosterTableView.delegate = self
        rosterTableView.dataSource = self
        dateView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dateCliked)))

        self.navigationController?.navigationBar.isHidden = false

        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                getData()
           
            }
        }
    }
    
    @objc func dateCliked()
    {
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)


    }
}

