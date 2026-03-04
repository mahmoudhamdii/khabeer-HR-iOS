//
//  imageCollectionView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/10/21.
//

import UIKit

class imageCollectionView: UICollectionViewCell {

    @IBOutlet weak var count: UILabel!
    @IBOutlet weak var name: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        count.setBoldFont(.s12)
        name.setBoldFont(.s18)
    }

}
