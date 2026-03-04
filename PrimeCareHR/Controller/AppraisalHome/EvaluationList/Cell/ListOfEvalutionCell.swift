//
//  ListOfEvalutionCell.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/20/21.
//

import UIKit

class ListOfEvalutionCell: UITableViewCell {

    @IBOutlet weak var to: UILabel! {
        didSet {
            to.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var from: UILabel!{
        didSet {
            from.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var rateValue: UILabel!{
        didSet {
            rateValue.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var ratedBy: UILabel!{
        didSet {
            ratedBy.setRegularFont(.s16)
        }
    }
    @IBOutlet weak var rateTypeFromHome: UILabel! {
        didSet {
            rateTypeFromHome.setBoldFont(.s16)
        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
