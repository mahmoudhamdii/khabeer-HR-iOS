//
//  PayrollTableView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/30/21.
//

import Foundation
import UIKit
extension PayrollHomeVC:UITableViewDelegate,UITableViewDataSource
{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.modelPayroll?.allowences.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "gridCell") as? gridCell
        
        cell?.configureCell(allow: (self.modelPayroll?.allowences[indexPath.row])!, Index: indexPath.row)
        
        cell?.bndLabel.text = self.modelPayroll?.allowences[indexPath.row].compDescEn
        
        if indexPath.row == 0
        {
            cell?.numberLabel.text = "n"

            cell?.valueLabel.text = self.modelPayroll?.allowences[indexPath.row].salCompCode
        }
        else
        {
            if let constant = self.modelPayroll?.allowences[indexPath.row].salValue
            {
                cell?.valueLabel.text = constant + " KD"
            }
     
            cell?.numberLabel.text = String(indexPath.row )

        }
        if indexPath.row == 0
        {
            cell?.valueLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            cell?.bndLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            cell?.numberLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            
            cell?.valueLabel.backgroundColor = #colorLiteral(red: 0.2814413905, green: 0.7897315025, blue: 0.8321794868, alpha: 1)
            cell?.numberLabel.backgroundColor = #colorLiteral(red: 0.2814413905, green: 0.7897315025, blue: 0.8321794868, alpha: 1)
            cell?.bndLabel.backgroundColor = #colorLiteral(red: 0.2814413905, green: 0.7897315025, blue: 0.8321794868, alpha: 1)
            cell?.deducationView.isHidden = true

        }
        else
        {
            if arrayOfColorsTrueFalse[indexPath.row ] == true
            {
                cell?.valueLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
                cell?.bndLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
                cell?.numberLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
                
                cell?.valueLabel.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
                cell?.numberLabel.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
                cell?.bndLabel.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
                cell?.deducationView.isHidden = true
            }
            else
            {
                cell?.valueLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
                cell?.bndLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
                cell?.numberLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
                
                cell?.valueLabel.backgroundColor = #colorLiteral(red: 0.9744964242, green: 0.8631254435, blue: 0.8473500609, alpha: 1)
                cell?.numberLabel.backgroundColor = #colorLiteral(red: 0.9744964242, green: 0.8631254435, blue: 0.8473500609, alpha: 1)
                cell?.bndLabel.backgroundColor = #colorLiteral(red: 0.9744964242, green: 0.8631254435, blue: 0.8473500609, alpha: 1)
                cell?.deducationView.isHidden = false

            }
            
        }
        
        
     
        return cell!
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    
    func setupUI()  {
        gridTableView.register(UINib(nibName: "gridCell", bundle: nil), forCellReuseIdentifier: "gridCell")
        gridTableView.layer.cornerRadius = 25
        gridTableView.delegate = self
        gridTableView.dataSource = self
        
        self.chartString.append("Allow")
        self.chartString.append("Deducation")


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
    
    
    func getData() {
        showIndicator()
        let url =  "\(AuthUrl.instance.load_payroll())?BRANCH_ID=\( userObjectL?.defaultbranch ?? "")&USER_ID=\(userObjectL?.customUsername ?? "")&P_EMPID=\(userObjectL?.empid ?? "")"
        AppConnectionsHandler.get(url: url, headers: GET_DEFAULT_HEADERS(), type: Payrollmodel.self) { (status, model, error) in
            self.showIndicator(false)
            switch status {
            case .sucess:
                let model = model as! Payrollmodel
                self.modelPayroll = model
                
                for iio in self.modelPayroll!.allowences.enumerated()
                {
                    self.arrayOfColorsTrueFalse.append(true)
                   
                    self.chartIntegers.append(Int(iio.element.salValue ?? "" ) ?? 0)
                    
                    
                    self.totalSalary1 += Double(iio.element.salValue ?? "")!

                }
                for iio in self.modelPayroll!.deduction.enumerated()
                {
                    self.arrayOfColorsTrueFalse.append(false)

                    self.deducationsTottal += Double(iio.element.salValue ?? "")!
                    self.modelPayroll?.allowences.append(iio.element)

                }
                
                let firstItemAllowenc =  Allowence(compDescAr: "Clause", empID: "", salCompType: "Clause", salValue: "100", salCompCode: "value", compDescEn: "Clause")
              
                self.allowans.text =   String(format:"%.3f",self.totalSalary1) + " KD"
                self.deducations.text =   String(format:"%.2f",self.deducationsTottal) + " KD"
                
                self.netSalary.text = String(format:"%.3f",self.totalSalary1 - self.deducationsTottal) + " KD"

                self.netSalaryValue = self.totalSalary1 - self.deducationsTottal
                self.modelPayroll?.allowences.insert(firstItemAllowenc, at: 0)
                                
             
                self.setChart(pieChartView: self.chartOfClerk, values: [self.netSalaryValue/self.totalSalary1,self.deducationsTottal/self.totalSalary1])
                
                self.clerkName.text = self.userObjectL?.empEnName
                self.clerkSpeciality.text = self.modelPayroll?.employee.first?.jobnameEn
                
                self.totalSalary.text = String(format:"%.3f",self.totalSalary1 - self.deducationsTottal) + " KD"
                
                self.date.text = self.modelPayroll?.date ?? ""

                self.gridTableView.reloadData()

                break
            case .error:
                break
            }
        }
    }

    
}
