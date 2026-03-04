//
//  HomeViewControllerCollectionView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/23/21.
//

import Foundation
import UIKit
import Kingfisher
import MOLH

enum HomeCellType {
    case attendance
    case appraisal
    case douments
    case Payroll
    case vacations
    case Roster
    case Resignation
    case vacation_Return
    case ask_Vacation
    case cancelResignation
    case Notifcations
}

extension HomeViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func setupUI()  {
        collectionView.register(UINib(nibName: "HomeViewCell", bundle: .main), forCellWithReuseIdentifier: "HomeViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.reloadData()
        
        let attendance = homeCellModel(imageString: "Group 8020", labelString: "Attendance", labelStringAr: "حضور وانصراف",colorBackGround: #colorLiteral(red: 0, green: 0.9768045545, blue: 0, alpha: 0.4610101609) ,Labelcolor: .green, type: .attendance)
        fillarrayHomeModel(Object: attendance)
        let appraisal = homeCellModel(imageString: "apprisal_icon.png", labelString: "Appraisal", labelStringAr: "التقييمات",colorBackGround: #colorLiteral(red: 1, green: 0.9016067386, blue: 0.9429680705, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.6336098313, green: 0.1515250504, blue: 0.385507077, alpha: 1), type: .appraisal)
        fillarrayHomeModel(Object: appraisal)
        let douments = homeCellModel(imageString: "documents_icon.png", labelString: "Douments", labelStringAr: "ملفات الموظف" ,colorBackGround: #colorLiteral(red: 0.9148104787, green: 0.9330197573, blue: 0.9765308499, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.2432352304, green: 0.1869860888, blue: 0.6398251653, alpha: 1), type: .douments)
        fillarrayHomeModel(Object: douments)

        let Payroll = homeCellModel(imageString: "salary_icon.png", labelString: "Payroll",  labelStringAr: "المرتب" ,colorBackGround: #colorLiteral(red: 0.8882189989, green: 0.9014863372, blue: 0.9450870156, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.1704985797, green: 0.21259287, blue: 0.3595806658, alpha: 1), type: .Payroll)
        fillarrayHomeModel(Object: Payroll)
        
        let vacations = homeCellModel(imageString: "vacation_icon.png", labelString: "Vacations", labelStringAr: "الاجازات" , colorBackGround: #colorLiteral(red: 0.9977807403, green: 0.9609257579, blue: 0.8949937224, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.8513699174, green: 0.6233352423, blue: 0.2528520823, alpha: 1), type: .vacations)
        fillarrayHomeModel(Object: vacations)
        
//        let Loan = homeCellModel(imageString: "loan_icon.png", labelString: "Loan", colorBackGround: #colorLiteral(red: 0.8889258504, green: 1, blue: 0.9457271695, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.1876185536, green: 0.599888742, blue: 0.3902104795, alpha: 1))
//        fillarrayHomeModel(Object: Loan)
        let Roster = homeCellModel(imageString: "loan_icon.png", labelString: "Roster",  labelStringAr: "الجدول الزمني" ,colorBackGround: #colorLiteral(red: 0.8889258504, green: 1, blue: 0.9457271695, alpha: 1)  ,Labelcolor:#colorLiteral(red: 0.1876185536, green: 0.599888742, blue: 0.3902104795, alpha: 1), type: .Roster)
        fillarrayHomeModel(Object: Roster)
        
        let Resignation = homeCellModel(imageString: "resign.png", labelString: "Resignation", labelStringAr: "استقالة" , colorBackGround: #colorLiteral(red: 0.9848790765, green: 0.9105497003, blue: 0.9426065087, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.6336098313, green: 0.1515250504, blue: 0.385507077, alpha: 1), type: .Resignation)
        fillarrayHomeModel(Object: Resignation)
        
        let vacation_Return = homeCellModel(imageString: "loan_icon.png", labelString: "Leave Resumption", labelStringAr: "عودة من اجازة" , colorBackGround: #colorLiteral(red: 0.9417963028, green: 0.9401215911, blue: 0.9883791804, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.1896049678, green: 0.1284123361, blue: 0.6859537959, alpha: 1), type: .vacation_Return)
        fillarrayHomeModel(Object: vacation_Return)
        
        let ask_Vacation = homeCellModel(imageString: "vacation_icon.png", labelString: "sick Leave ", labelStringAr: "اجارة مرضية" , colorBackGround: #colorLiteral(red: 0.9977807403, green: 0.9609257579, blue: 0.8949937224, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.8513699174, green: 0.6233352423, blue: 0.2528520823, alpha: 1), type: .ask_Vacation)
        fillarrayHomeModel(Object: ask_Vacation)
        
        let cancelResignation = homeCellModel(imageString: "resign.png", labelString: "Withdrawal Resignation", labelStringAr: "سحب استقالة" , colorBackGround: #colorLiteral(red: 0.3411764801, green: 0.6235294342, blue: 0.1686274558, alpha: 1) ,Labelcolor:#colorLiteral(red: 0.6336098313, green: 0.1515250504, blue: 0.385507077, alpha: 1), type: .cancelResignation)
        fillarrayHomeModel(Object: cancelResignation)
        
        let Notifcations = homeCellModel(imageString: "resign.png", labelString: "Notifcations", labelStringAr: "الاشعارات" , colorBackGround: #colorLiteral(red: 0.9848790765, green: 0.9105497003, blue: 0.9426065087, alpha: 1)  ,Labelcolor:#colorLiteral(red: 0.6336098313, green: 0.1515250504, blue: 0.385507077, alpha: 1), type: .Notifcations)
        fillarrayHomeModel(Object: Notifcations)
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return HomeCellData.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeViewCell", for: indexPath) as? HomeViewCell
        cell?.configureCell(cellObject:HomeCellData[indexPath.row])
        return cell!
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = ((collectionView.frame.width - 20 ) / 2) // 15 because of paddings
        let hight = width * 0.9
     
        return CGSize(width: width, height: hight)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = HomeCellData[indexPath.row]
        switch model.type {
        case .attendance:
            navigationController?.pushViewController(AttendanceViewController(), animated: true)
            break
        case .appraisal:
            self.navigationController?.pushViewController(AppraisalViewController(), animated: true)
            break
        case .douments:
            self.navigationController?.pushViewController(DoucmentViewController(), animated: true)
            break
        case .Payroll:
            self.navigationController?.pushViewController(PayrollHomeVC(), animated: true)
            break
        case .vacations:
            self.navigationController?.pushViewController(VacationsHomeViewController(), animated: true)
            break
        case .Roster:
            self.navigationController?.pushViewController(RosterHomeViewController(), animated: true)
            break
        case .Resignation:
            self.navigationController?.pushViewController(ResinationHomeVC(), animated: true)
            break
        case .vacation_Return:
            self.navigationController?.pushViewController(VacationReturnVC(), animated: true)
            break
        case .ask_Vacation:
            self.navigationController?.pushViewController(AskVacationViewController(), animated: true)
            break
        case .cancelResignation:
            self.navigationController?.pushViewController(CancelResignationViewController(), animated: true)
            break
        case .Notifcations:
            self.navigationController?.pushViewController(NotifcationsViewController(), animated: true)
            break
        }
    }
}
