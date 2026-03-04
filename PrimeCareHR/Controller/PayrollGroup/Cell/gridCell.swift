//
//  gridCell.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/30/21.
//

import UIKit

class gridCell: UITableViewCell {

    @IBOutlet weak var deducationView: UIView!
    @IBOutlet weak var valueLabel: UILabel!
    @IBOutlet weak var bndLabel: UILabel!
    @IBOutlet weak var numberLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        valueLabel.layer.borderWidth = 2
        bndLabel.layer.borderWidth = 2
        numberLabel.layer.borderWidth = 2
        valueLabel.setRegularFont(.s15)
        bndLabel.setRegularFont(.s15)
        numberLabel.setRegularFont(.s15)
    }
    
    func configureCell(allow:Allowence,Index:Int)  {
        if Index == 0
        {
            valueLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            bndLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            numberLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            
            valueLabel.backgroundColor = #colorLiteral(red: 0.2814413905, green: 0.7897315025, blue: 0.8321794868, alpha: 1)
            numberLabel.backgroundColor = #colorLiteral(red: 0.2814413905, green: 0.7897315025, blue: 0.8321794868, alpha: 1)
            bndLabel.backgroundColor = #colorLiteral(red: 0.2814413905, green: 0.7897315025, blue: 0.8321794868, alpha: 1)

            
        }
        
        else
        {
           if Index % 2 == 1
           {
            valueLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            bndLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            numberLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            
            valueLabel.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            numberLabel.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            bndLabel.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
           }
            else
           {
            valueLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            bndLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            numberLabel.layer.borderColor = #colorLiteral(red: 0.6584200263, green: 0.960093081, blue: 0.9951707721, alpha: 1)
            
            valueLabel.backgroundColor = #colorLiteral(red: 0.9744964242, green: 0.8631254435, blue: 0.8473500609, alpha: 1)
            numberLabel.backgroundColor = #colorLiteral(red: 0.9744964242, green: 0.8631254435, blue: 0.8473500609, alpha: 1)
            bndLabel.backgroundColor = #colorLiteral(red: 0.9744964242, green: 0.8631254435, blue: 0.8473500609, alpha: 1)
           }
            
        }
    }
    

   
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
