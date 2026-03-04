//
//  HomeViewCell.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/23/21.
//

import UIKit
import MOLH

struct homeCellModel {
    var imageString = ""
    var labelString = ""
    var labelStringAr = ""

    var colorBackGround :UIColor?
    var Labelcolor  = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
    var type: HomeCellType = .Notifcations

}

class HomeViewCell: UICollectionViewCell {

    @IBOutlet weak var Label: UILabel!
    @IBOutlet weak var icon: UIImageView!
    @IBOutlet weak var innerView: RoundUIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            
            self?.innerView.roundCorners(LanguageManager.isArabic() ? .topRight : .topLeft, radius: 20)
            self?.innerView.roundCorners(LanguageManager.isArabic() ? .bottomLeft : .bottomRight, radius: 20)
            
        }
        
//        innerView.roundCorners(corners: [.topLeft,.bottomRight], radius: 20)
        
    }
    func configureCell(cellObject:homeCellModel)  {
        if MOLHLanguage.isArabic()
        {
            Label.text = cellObject.labelStringAr
        }
        else
        {
            Label.text = cellObject.labelString
        }
        Label.textColor = cellObject.Labelcolor
        icon.image = UIImage(named: cellObject.imageString)
        innerView.backgroundColor = cellObject.colorBackGround
        Label.setSemiBoldFont(.s15)
        Label.adjustsFontSizeToFitWidth = true
    }

}
