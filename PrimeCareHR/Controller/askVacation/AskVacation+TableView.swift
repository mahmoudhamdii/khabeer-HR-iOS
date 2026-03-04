//
//  AskVacation+TableView.swift
//  PrimeCareHR
//
//  Created by Khabber on 24/01/2022.
//

import Foundation
import UIKit
extension AskVacationViewController:UITableViewDelegate ,UITableViewDataSource
{
    
    func initTableView()
    {
        tableView.register(UINib(nibName: "vacationDetailsTableViewCell", bundle: nil), forCellReuseIdentifier: "vacationDetailsTableViewCell")
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.detailsList.count + 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "vacationDetailsTableViewCell") as? vacationDetailsTableViewCell
        
        
        if indexPath.row != 0
        {
            cell?.setaData(self.detailsList[indexPath.row - 1])

        }
        else
        {
            cell?.uilabelDateFrom.text =  "From Date"
            cell?.uilabelDateTo.text = " To Date"
            cell?.uilabelTotalDays.text = "Total Days"
            cell?.uilabelDiscountDays.text = "Discount"
            cell?.uilabelprecentg.text = "(%)"
        }

        return cell!
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    
    
}
