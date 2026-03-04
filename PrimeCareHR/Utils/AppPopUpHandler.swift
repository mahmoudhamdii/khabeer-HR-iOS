//
//  AppPopUpHandler.swift
//  Rateb
//
//  Created by Ebrahim on 6/3/18.
//  Copyright © 2018 Ebrahim. All rights reserved.
//

import Foundation
import PopupDialog
import MZFormSheetController
 import SCLAlertView


class AppPopUpHandler {
    
    static let instance = AppPopUpHandler()
    private init () {}
    
    func initListPopup(container: UIViewController, arrayNames: [String], title: String, type: String) {
//        let vc = ListPopupViewController(arrayNames: arrayNames, header: title, type: type)
//        vc.listPopupDelegate = container as? ListPopupDelegate
//        let formSheet = MZFormSheetController.init(viewController: vc)
//        formSheet.shouldDismissOnBackgroundViewTap = true
//        formSheet.transitionStyle = .slideFromBottom
//        formSheet.cornerRadius = 20
//        formSheet.portraitTopInset = UIScreen.main.bounds.height * 0.5
//        formSheet.presentedFormSheetSize = CGSize.init(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height * 0.5)
//        formSheet.present(animated: true, completionHandler: nil)
    }
    
    func initHintPopUp(container: UIViewController, message: String, type: String = "", dismiss: Bool = false) {
//        let vc = HintPopupViewController(message: message, type: type)
//        vc.delegate = container as? HintPopupDelegate
//        let popup = PopupDialog(viewController: vc, buttonAlignment: .horizontal, transitionStyle: .zoomIn, preferredWidth: 300, tapGestureDismissal: dismiss)
//        container.present(popup, animated: true, completion: nil)
    }
    
    func initOptionPopUp(container: UIViewController, message:String, type: String = "", extraData: String = "") {
//        let vc = OptionPopupViewController.init(message: message, type: type, extraData: extraData)
//        vc.delegate = container as? OptionPopupDelegate
//        let popup = PopupDialog(viewController: vc, buttonAlignment: .horizontal, transitionStyle: .zoomIn, preferredWidth: 300, tapGestureDismissal: true, panGestureDismissal: true)
//        container.present(popup, animated: true, completion: nil)
    }
    
    func openPopup(container: UIViewController, vc: UIViewController) {
        let popup = PopupDialog(viewController: vc, buttonAlignment: .horizontal, transitionStyle: .zoomIn, preferredWidth: 300, tapGestureDismissal: true, panGestureDismissal: true)
        container.present(popup, animated: true, completion: nil)
    }
    
    func openVCPop(_ vc: UIViewController, height: CGFloat) {
        let formSheet = MZFormSheetController.init(viewController: vc)
        formSheet.shouldDismissOnBackgroundViewTap = true
        formSheet.transitionStyle = .slideFromBottom
        formSheet.presentedFormSheetSize = CGSize.init(width: UIScreen.main.bounds.width * 0.9, height: height)
        formSheet.shouldCenterVertically = true
        formSheet.present(animated: true, completionHandler: nil)
    }

    
    func openDataPickerPopUp(container: UIViewController) {
        let vc = DatePickerViewPopUp()
        vc.delegate = container as? DataPickerPopupDelegate
        let popup = PopupDialog(viewController: vc, buttonAlignment: .horizontal, transitionStyle: .zoomIn, preferredWidth: 300, tapGestureDismissal: true)
        container.present(popup, animated: true, completion: nil)
    }
    
     func showAlert(_ viewController : UIViewController? = nil,messageToDisplay : String ) -> Void
    {
        
        
       
        SCLAlertView().showTitle("Note", subTitle: messageToDisplay, style: .info, closeButtonTitle:  "Ok", timeout: nil, colorStyle: 0x3788B0, colorTextButton: 0xFFFFFF, circleIconImage: nil, animationStyle: .topToBottom)
        
        //        let alertController = UIAlertController(title: "", message: messageToDisplay, preferredStyle: .alert)
        //
        //        let defaultAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        //        alertController.addAction(defaultAction)
        //        viewController.present(alertController, animated: true, completion: nil)
    }

}
