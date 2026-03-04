//
//  EvauationList+.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/20/21.
//

import Foundation
import UIKit

extension EvauationListVC:UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listOfEvalutionModelObject?.evaluations?.hremployeeevaluationRow.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "ListOfEvalutionCell") as? ListOfEvalutionCell
        
        
        
        cell?.rateTypeFromHome.text = evalutionNAme 
        
        cell?.ratedBy.text =  "Rate by " + (self.listOfEvalutionModelObject?.evaluations?.hremployeeevaluationRow[indexPath.row].userID)!
        cell?.rateValue.text = "Rate " + (self.listOfEvalutionModelObject?.evaluations?.hremployeeevaluationRow[indexPath.row].evaltotvalue)!
        
        
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX") // set locale to reliable US_POSIX
        
        dateFormatter.dateFormat = "dd/MM/yyyy HH:mm:ss"
        let date = dateFormatter.date(from:self.listOfEvalutionModelObject?.evaluations?.hremployeeevaluationRow[indexPath.row].evalstartdate ?? "")!

        let formatter = DateFormatter()
        formatter.dateFormat = "MM-dd-yyyy"
        let myString = formatter.string(from: date)
        
        cell?.from.text = myString
        
        
        
        let dateFormatter1 = DateFormatter()
        dateFormatter1.locale = Locale(identifier: "en_US_POSIX") // set locale to reliable US_POSIX
        
        dateFormatter1.dateFormat = "dd/MM/yyyy HH:mm:ss"
        let date1 = dateFormatter1.date(from:self.listOfEvalutionModelObject?.evaluations?.hremployeeevaluationRow[indexPath.row].evalenddate ?? "")!
        
        print(self.listOfEvalutionModelObject?.evaluations?.hremployeeevaluationRow[indexPath.row].evalenddate ?? "")

        let formatter1 = DateFormatter()
        formatter1.dateFormat = "MM-dd-yyyy"
        let myString1 = formatter1.string(from: date1)
        
        cell?.to.text = myString1
        
        
        
        return cell!
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    
    
    
    
    
}
