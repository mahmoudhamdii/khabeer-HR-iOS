//
//  ClerkList+tableView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/5/21.
//

import Foundation

import UIKit

extension ClerkListViewController :UITableViewDelegate,UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.arrayEmployees.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ClerkCellList") as! ClerkCellList
        cell.clerkName.text  = arrayEmployees[indexPath.row].displayNameEn ?? ""
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if fromEvalutionHome == true {
            let vc : EvauationListVC = EvauationListVC()
            vc.evalutionNAme = evalutionNAme
            vc.evalutionNAmenumber = arrayEmployees[indexPath.row].id ?? ""
            self.navigationController?.pushViewController(vc, animated: true)
        } else {
            delegate?.fromClerkListFunc(clerkObject: arrayEmployees[indexPath.row])
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        self.isLoadingStarted = true
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        
        if offsetY > contentHeight - scrollView.frame.height {
            
            if  patigantionFinished  && isLoadingStarted {
                isLoadingStarted = false
//                self.page += 1
//                indexFrom += 30
//                indexTo += 30
                getData()

            }
        }
    }

    func setupUI()  {
        clerkTableViewList.register(UINib(nibName: "ClerkCellList", bundle: nil), forCellReuseIdentifier: "ClerkCellList")
        clerkTableViewList.delegate = self
        clerkTableViewList.dataSource = self
        
    }
}
