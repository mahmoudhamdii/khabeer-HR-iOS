

import UIKit
import Foundation


extension NotifcationsDetailsViewController:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notifcationDetailsBigModel1?.alertsResult?.alertsResultRow.count ?? 0
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotifcationsDetailsTableViewCell") as? NotifcationsDetailsTableViewCell
        cell?.uilabelTitle.text  = self.notifcationDetailsBigModel1?.alertsResult?.alertsResultRow[indexPath.row].decisionNameEn
        cell?.uilabelSubTitle.text  = self.notifcationDetailsBigModel1?.alertsResult?.alertsResultRow[indexPath.row].bodyEn
        return cell!
    }
    

    func setupUI()  {
        notifcationsDEtailsTableViewList.register(UINib(nibName: "NotifcationsDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "NotifcationsDetailsTableViewCell")
        notifcationsDEtailsTableViewList.delegate = self
        notifcationsDEtailsTableViewList.dataSource = self
        notifcationsDEtailsTableViewList.estimatedRowHeight = 89
        notifcationsDEtailsTableViewList.rowHeight = UITableView.automaticDimension


        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                getData()
           
            }
        }
    }

    
    
    
    
}

