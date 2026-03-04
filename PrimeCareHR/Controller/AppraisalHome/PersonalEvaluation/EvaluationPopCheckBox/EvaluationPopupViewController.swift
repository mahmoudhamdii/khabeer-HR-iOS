//
//  EvaluationPopupViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/24/21.
//

import UIKit

struct modelOfSAveOptions : Codable {
    
    var BUFFER_STATUS  = 1
    var ITEMCODE = ""
    var EMP_ID = ""
    var ITEMVAL:String?
    var ITEMWEIGHT:String?
    var SERIAL:String?


    
}


protocol fromEvaliation {
    func fromEvaliation(Array:[modelOfSAveOptions])
}

struct apprisalQuSub {
    var nameEN = ""
    var nameAr = ""

}
struct apprisalQu {
    var subItemAr = ""
    var subItemEN = ""
    var subqItemAr = ""
    var subIqtemEN = ""
    var  quetions :Item?
//    var subQurtions  : apprisalQuSub?
}

class EvaluationPopupViewController: UIViewController {

    @IBOutlet weak var testNameLabel: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var evaliuationName: UILabel!
    @IBOutlet weak var constraintHeightCollectionView: NSLayoutConstraint!
    @IBOutlet weak var currentNumOfAnswer: UILabel!
    @IBOutlet weak var TotalNumOfAnswer: UILabel!

    var userObjectL:UserLoginResponse?
    var priViewType = ""
    var delegate:fromEvaliation?
    var arrayOfapprisalQu = [apprisalQu]()
    var arrayOfDic = [modelOfSAveOptions]()
    var ev = ""
    var get_appraisal_itemsModelObjetc :get_appraisal_itemsModel?
    
    init(EvaluationItemList: get_appraisal_itemsModel?,EvaluationName:String) {
            self.get_appraisal_itemsModelObjetc = EvaluationItemList
        ev = EvaluationName
        super.init(nibName: "EvaluationPopupViewController", bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        testNameLabel.text = ev
        let defaults = UserDefaults.standard
        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
                userObjectL = loadedPerson
            }
        }
        confiugreToNewOject()
    }
    
    func confiugreToNewOject()  {
        for item in get_appraisal_itemsModelObjetc!.items {
             let constanthritemvallistDetails = item.hritemvallistDetails.hritemvallistDetailsRow
                for itemSub in constanthritemvallistDetails {
                    let newApprisalObject = apprisalQu(subItemAr: item.subitemarname ?? "", subItemEN: item.subitemenname ?? "", subqItemAr: itemSub.subitemarname ?? "", subIqtemEN: itemSub.subitemenname ?? "", quetions: itemSub)
                    arrayOfapprisalQu.append(newApprisalObject)
                    let model = modelOfSAveOptions(BUFFER_STATUS: 1, ITEMCODE: itemSub.itemcode ?? "", EMP_ID: userObjectL?.empid ?? "", ITEMVAL: itemSub.itemDisplayDetails?.itemDisplayDetailsRow.first?.id ?? "", ITEMWEIGHT: itemSub.itemweight, SERIAL: itemSub.serial)
                    arrayOfDic.append(model)
                }
        }
        UserDefaults.standard.set(try? PropertyListEncoder().encode(arrayOfDic), forKey:"SavedStringArraylist")
        var arrHeight = [CGFloat]()
        for item in arrayOfapprisalQu {
            arrHeight.append(ceil(CGFloat((item.quetions?.hritemvallistDetails.hritemvallistDetailsRow.first?.itemDisplayDetails?.itemDisplayDetailsRow.count ?? 0) / 2)) * 30)
        }
        let height = arrHeight.max()
        constraintHeightCollectionView.constant = 300
        collectionView.reloadData()

    }
    
    @IBAction func next(_ sender: Any) {
        scrollToNextCell()
    }
    
    
    @IBAction func previous(_ sender: Any) {
        scrollToPreviousCell()
    }
    
    func scrollToNextCell(){
        let visibleItems: NSArray = self.collectionView.indexPathsForVisibleItems as NSArray
        let currentItem: IndexPath = visibleItems.object(at: 0) as! IndexPath
        let nextItem: IndexPath = IndexPath(item: currentItem.item + 1, section: 0)
        // This part here
        if nextItem.row < arrayOfapprisalQu.count {
            self.collectionView.scrollToItem(at: nextItem, at: .left, animated: true)
        } else {
            dismiss(animated: true)
        }
    }
    
    func scrollToPreviousCell(){
        let visibleItems: NSArray = self.collectionView.indexPathsForVisibleItems as NSArray
        let currentItem: IndexPath = visibleItems.object(at: 0) as! IndexPath
        let nextItem: IndexPath = IndexPath(item: currentItem.item - 1, section: 0)
        if nextItem.row >= 0 {
            self.collectionView.scrollToItem(at: nextItem, at: .left, animated: true)
        }
    }
}
