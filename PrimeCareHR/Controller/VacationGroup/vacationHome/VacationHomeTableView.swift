//
//  VacationHomeTableView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/3/21.
//

import Foundation
import UIKit
extension VacationsHomeViewController:UITableViewDelegate,UITableViewDataSource
{
    
    
    func  setupUI()  {
        
        vacationRequestList.register(UINib(nibName: "VacationReuquestCell", bundle: nil), forCellReuseIdentifier: "VacationReuquestCell")
        vacationRequestList.delegate = self
        vacationRequestList.dataSource = self
        let addButton: UIBarButtonItem = UIBarButtonItem(title: "Request Vacation", style: .done, target: self, action: #selector(addTapped))
        
        vacationRequestList.layer.cornerRadius = 12
        self.navigationItem.rightBarButtonItem = addButton
        self.navigationController?.navigationBar.isHidden = false
        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
                initlizationDates()
            }
        }

        fromDate.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dateFromCliked)))
        ToDate.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(toFromCliked)))
        
        
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return  self.vacationsModel?.vacations.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "VacationReuquestCell") as? VacationReuquestCell

        
        
        cell?.fromDate.text =  fromateDate(date:  self.vacationsModel?.vacations[indexPath.row].startVac ?? "")
            
           
        cell?.toDate.text = fromateDate(date:  self.vacationsModel?.vacations[indexPath.row].endVac ?? "")
            
        
        cell?.reasonOfVacation.text = self.vacationsModel?.vacations[indexPath.row].vacNameEn ?? ""
        
        if vacationsModel?.vacations[indexPath.row].requestStatus == "1"
        {
            cell?.requestStatues.text = "New"
        }
        else if vacationsModel?.vacations[indexPath.row].requestStatus == "2"
        {
            cell?.requestStatues.text = "Pending"

        }
        else if vacationsModel?.vacations[indexPath.row].requestStatus == "3"
        {
            cell?.requestStatues.text = "Approved"

        }
        else if vacationsModel?.vacations[indexPath.row].requestStatus == "4"
        {
            cell?.requestStatues.text = "Rejected"

        }
        else
        {
            cell?.requestStatues.text = "Posted"

        }
    
        return cell!
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
    @objc func dateFromCliked()
    {
        
        dateFromBool  = true
        dateToBool = false

        
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)

    }
    
    @objc func toFromCliked()
    {
        
        dateFromBool  = false
        dateToBool = true
        AppPopUpHandler.instance.openDataPickerPopUp(container: self)

        
    }
    
    
    func getData() {
        showIndicator(true)
      let url =  "\(AuthUrl.instance.getEmpVacations())?P_FROM_DATE=\(dateFrom)&branch_id=\( userObjectL?.defaultbranch ?? "")&EMP_ID=\(userObjectL?.empid ?? "")&P_TO_DATE=\(dateTo)"

        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: vacationModelList.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! vacationModelList

                
                self.vacationsModel = model
                
                self.vacationRequestList.reloadData()
              
                break
            case .error:
                break
            }
        }
    }

    
    
    @objc func addTapped()
    {
        self.navigationController?.pushViewController(RequestVacationChooseDateViewController(), animated: true)
    }
    
    
    func initlizationDates()  {

        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        formatter.locale =  Locale(identifier: "en_US_POSIX")

        dateFrom = formatter.string(from: Date())
        
        dateTo = formatter.string(from: Date())
        self.fromDateLabel.text = formatter.string(from: Date())
        self.toDateLabel.text = formatter.string(from: Date())

        getData()

        
    }
    
    
    func fromateDate(date:String) -> String
    {
    
        let dateFormatter = DateFormatter()
        dateFormatter.locale =  Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        let date = dateFormatter.date(from:date) ?? Date()
        
        let formatter = DateFormatter()
        formatter.locale =  Locale(identifier: "en_US_POSIX")

        formatter.dateFormat = "dd-MM-yyyy"
        dateFrom = formatter.string(from: date)
        return dateFrom
    }
    
    
}
