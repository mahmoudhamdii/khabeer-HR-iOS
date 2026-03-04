//
//  VacationReuquestCell.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/3/21.
//

import UIKit

class VacationReuquestCell: UITableViewCell {

    @IBOutlet weak var requestStatues: UILabel!
    @IBOutlet weak var toDate: UILabel!
    @IBOutlet weak var fromDate: UILabel!
    @IBOutlet weak var reasonOfVacation: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        requestStatues.setBoldFont(.s15)
        toDate.setBoldFont(.s15)
        fromDate.setBoldFont(.s15)
        reasonOfVacation.setBoldFont(.s15)

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
