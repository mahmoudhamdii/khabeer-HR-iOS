//
//  NotifcationsTableViewCell.swift
//  PrimeCareHR
//
//  Created by Khabber on 29/05/2022.
//

import UIKit

class NotifcationsTableViewCell: UITableViewCell {
    
    @IBOutlet weak var uilabelNotifcations: UILabel!


    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        uilabelNotifcations.setBoldFont(.s18)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

       
    }
    
}
