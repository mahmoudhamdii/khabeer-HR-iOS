//
//  Label.swift
//  PrimeCareHR
//
//  Created by Ibrahim on 21/11/2023.
//

import Foundation
import UIKit
import MOLH

extension UILabel {
    func  setRegularFont(_ size:FontStyle.Size) {
        font = FontStyle.shared.setRegularFont(size)
    }
    
    func  setSemiBoldFont(_ size:FontStyle.Size) {
        font = FontStyle.shared.setSemiBoldFont(size)
    }
    
    func  setBoldFont(_ size:FontStyle.Size) {
        font = FontStyle.shared.setBoldFont(size)
    }
    
    func setLanguageFont(_ size:FontStyle.Size){
        font = FontStyle.shared.setLanguageFont(size)
    }
    
    func setLTR() {
        textAlignment = MOLHLanguage.isArabic() ? .right:.left
    }
    
    func setRTL() {
        textAlignment = MOLHLanguage.isArabic() ? .left:.right
    }
    
    func setCenter() {
        textAlignment = .center
    }
    
    func underlineLbl(text: String) {
        let underlineAttribute = [NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue]
        let underlineAttributedString = NSAttributedString(string: text, attributes: underlineAttribute)
        self.attributedText = underlineAttributedString
    }
    
    func title(_ title:String) {
        text = title
    }
}

class InfoLabel:UILabel {
    override func awakeFromNib() {
        self.setRegularFont(.s16)
    }
}

class InfoBoldLabel:UILabel {
    override func awakeFromNib() {
        self.setBoldFont(.s15)
    }
}
