//
//  NotifcationsDetailsTableViewCell.swift
//  PrimeCareHR
//
//  Created by Khabber on 31/05/2022.
//

import UIKit

class NotifcationsDetailsTableViewCell: UITableViewCell {

    @IBOutlet weak var uilabelTitle: UILabel!
    @IBOutlet weak var uilabelSubTitle: UILabel!


    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        uilabelTitle.setRegularFont(.s16)
        uilabelSubTitle.setRegularFont(.s16)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
