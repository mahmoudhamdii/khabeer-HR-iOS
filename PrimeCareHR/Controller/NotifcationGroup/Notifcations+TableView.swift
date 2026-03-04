

import UIKit
import Foundation
import MOLH


extension NotifcationsViewController:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.modelNotifcations?.root?.alertsCounts?.alertsCountsRow?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc =   NotifcationsDetailsViewController()
        vc.alert_id = modelNotifcations?.root?.alertsCounts?.alertsCountsRow?[indexPath.row].alertID ?? ""
        vc.alertFlag = modelNotifcations?.root?.alertsCounts?.alertsCountsRow?[indexPath.row].alertType ?? ""

        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotifcationsTableViewCell") as? NotifcationsTableViewCell
        cell?.uilabelNotifcations.text  = self.modelNotifcations?.root?.alertsCounts?.alertsCountsRow?[indexPath.row].alertDescAr ?? ""
        if MOLHLanguage.isArabic(){
            cell?.uilabelNotifcations.text  = self.modelNotifcations?.root?.alertsCounts?.alertsCountsRow?[indexPath.row].alertDescAr ?? ""
        }
        else{
            cell?.uilabelNotifcations.text  = self.modelNotifcations?.root?.alertsCounts?.alertsCountsRow?[indexPath.row].alertDescEn ?? ""
        }
//        cell?.uilabelStatues.text  = self.modelNotifcations?.root?.decisionList?.decisionListRow[indexPath.row].nameEn ?? ""
        return cell!
    }
    

    func setupUI()  {
        notifcationsTableViewList.register(UINib(nibName: "NotifcationsTableViewCell", bundle: nil), forCellReuseIdentifier: "NotifcationsTableViewCell")
        notifcationsTableViewList.delegate = self
        notifcationsTableViewList.dataSource = self
        notifcationsTableViewList.estimatedRowHeight = 89
        notifcationsTableViewList.rowHeight = UITableView.automaticDimension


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
