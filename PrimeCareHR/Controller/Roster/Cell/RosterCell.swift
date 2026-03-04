//
//  RosterCell.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/3/21.
//

import UIKit

class RosterCell: UITableViewCell {
    
    
    @IBOutlet weak var agazaLAbel: UILabel!
    @IBOutlet weak var offLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        dateLabel.setRegularFont(.s15)
        offLabel.setRegularFont(.s15)
        agazaLAbel.setRegularFont(.s15)

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
