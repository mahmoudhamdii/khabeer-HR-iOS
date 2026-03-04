//
//  vacationDetailsTableViewCell.swift
//  PrimeCareHR
//
//  Created by Khabber on 24/01/2022.
//

import UIKit
import MOLH

class vacationDetailsTableViewCell: UITableViewCell {

    @IBOutlet weak var uilabelDateFrom: UILabel!
    @IBOutlet weak var uilabelDateTo: UILabel!
    @IBOutlet weak var uilabelTotalDays: UILabel!
    @IBOutlet weak var uilabelDiscountDays: UILabel!
    @IBOutlet weak var uilabelprecentg: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        
        
        uilabelDateFrom.layer.borderColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

        uilabelDateFrom.layer.borderWidth = 1.0
        
        uilabelDateTo.layer.borderColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        uilabelDateTo.layer.borderWidth = 1.0
        
        uilabelTotalDays.layer.borderColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        uilabelTotalDays.layer.borderWidth = 1.0
        
        uilabelDiscountDays.layer.borderColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        uilabelDiscountDays.layer.borderWidth = 1.0
        
        uilabelprecentg.layer.borderColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        uilabelprecentg.layer.borderWidth = 1.0
        
        uilabelDateFrom.setRegularFont(.s13)
        uilabelDateTo.setRegularFont(.s13)
        uilabelTotalDays.setRegularFont(.s13)
        uilabelDiscountDays.setRegularFont(.s13)
        uilabelprecentg.setRegularFont(.s13)

    }


    func setaData(_ model:VacationDetails)
    {
        uilabelDateFrom.text = model.sickvacDayFrom?.formateDAte(dateString:model.sickvacDayFrom , formateString: "yyyy-MM-dd")
        uilabelDateTo.text = model.sickvacDayTo?.formateDAte(dateString:model.sickvacDayFrom , formateString: "yyyy-MM-dd")
        uilabelTotalDays.text = model.numOfAllDays ?? ""
        uilabelDiscountDays.text =  model.numOfDays ?? ""
        uilabelprecentg.text = model.sickvacDeductPers ?? ""
      
    }
}
extension String{
    
    
    func formateDAte(dateString:String?,formateString:String)  -> String {
        if let dateConstant = dateString
         {


            
                         let dateFormatterGet = DateFormatter()
                         dateFormatterGet.dateFormat = "dd/MM/yyyy HH:mm:ss"

                         let stringDateMily = dateFormatterGet.date(from: dateConstant )
                         if let BigDateConstan = stringDateMily
                         {
                             let formattedDate1 = dateFormatterGet.string(from: BigDateConstan)

                             dateFormatterGet.dateFormat = formateString

                             let year_month_day = dateFormatterGet.string(from: BigDateConstan)
//                            self.dayText.text = year_month_day
                            
                            
                            
                            dateFormatterGet.dateFormat = formateString
                             if MOLHLanguage.isArabic()
                             {
                                 dateFormatterGet.locale = NSLocale(localeIdentifier: "ar") as Locale

                             }
                             else
                             {
                                 dateFormatterGet.locale = NSLocale(localeIdentifier: "En") as Locale

                             }

                            let dayNumber = dateFormatterGet.string(from: BigDateConstan)


//                            self.datyNumnber.text = dayNumber
                            
                            return dayNumber
//                            dateFormatterGet.dateFormat = formateString
//
//                            let monthtext = dateFormatterGet.string(from: BigDateConstan)


//                            self.monthText.text = monthtext
                         }
                         else{

                let dateFormatterGet = DateFormatter()
                dateFormatterGet.dateFormat = "dd/MM/yyyy HH:mm:ss"
                let stringDateWithoutMily = dateFormatterGet.date(from: dateConstant)
                dateFormatterGet.dateFormat = formateString
                let formattedDate1 = dateFormatterGet.string(from: stringDateWithoutMily!)
                             
 //                            02/06/2021 13:35:32
                dateFormatterGet.dateFormat = formateString
                dateFormatterGet.dateFormat = formateString
                dateFormatterGet.dateFormat = formateString
                return formattedDate1
            }
                         
         }
        
        return ""
    }
}
