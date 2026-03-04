//
//  UIButtonExtensio.swift
//  nasTrends
//
//  Created by Mohamed Elmaazy on 1/23/19.
//  Copyright © 2019 Mohamed Elmaazy. All rights reserved.
//

import Foundation
import UIKit
import  MOLH

extension UIButton {
    
    func setFont(name: String, size: CGFloat) {
        self.titleLabel?.font = UIFont(name: name.localize, size: size)!
    }
    
    func setUnderLine() {
        let text = self.titleLabel?.text ?? ""
        let attributedString = NSAttributedString(string: text, attributes:[NSAttributedString.Key.underlineStyle: 1.0 ])
        self.setAttributedTitle(attributedString, for: .normal)
    }
}

extension UIButton {
    func  setRegularFont(_ size:FontStyle.Size) {
        titleLabel?.font = FontStyle.shared.setRegularFont(size)
    }
    
    func  setSemiBoldFont(_ size:FontStyle.Size) {
        titleLabel?.font = FontStyle.shared.setSemiBoldFont(size)
    }
    
    func  setBoldFont(_ size:FontStyle.Size) {
        titleLabel?.font = FontStyle.shared.setBoldFont(size)
    }
    
    func setLanguageFont(_ size:FontStyle.Size){
        titleLabel?.font = FontStyle.shared.setBoldFont(size)
    }
   
    func text(_ title:String) {
        setTitle(title, for: .normal)
    }
    
    func icon(_ icon:UIImage?) {
        setImage(icon, for: .normal)
    }
    
}
