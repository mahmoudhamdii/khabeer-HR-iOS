//
//  ClerkCellList.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/5/21.
//

import UIKit

class ClerkCellList: UITableViewCell {

    @IBOutlet weak var clerkName: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        clerkName.setRegularFont(.s15)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
