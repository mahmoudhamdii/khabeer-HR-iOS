//
//  EvaluationPopCollectionView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/24/21.
//

import Foundation
import UIKit
import MOLH

extension EvaluationPopupViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func setupUI()  {
        collectionView.register(UINib(nibName: "EvaluationPopUpCell", bundle: .main), forCellWithReuseIdentifier: "EvaluationPopUpCell")
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return  arrayOfapprisalQu.count
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        var visibleRect = CGRect()
        visibleRect.origin = collectionView.contentOffset
        visibleRect.size = collectionView.bounds.size
        let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
        guard let indexPath = collectionView.indexPathForItem(at: visiblePoint) else { return }
        currentNumOfAnswer.text = String(indexPath.row + 1)
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "EvaluationPopUpCell", for: indexPath) as? EvaluationPopUpCell
        currentNumOfAnswer.text =  String(indexPath.row + 1)
        TotalNumOfAnswer.text = "\(arrayOfapprisalQu.count)"
        cell?.priviewType = self.priViewType
        cell?.configCell(arrayOfOptions:  arrayOfapprisalQu[indexPath.row].quetions?.itemDisplayDetails, arrayOfOptions12: arrayOfDic, IndexOfBigCell: indexPath.row, arrayOfAllQutsions: arrayOfapprisalQu)
        cell?.indexPathnumberOfQu.text = "\(indexPath.row + 1)" + "/" + "\(arrayOfapprisalQu.count )"
        cell?.delagete = self
        if MOLHLanguage.isArabic() == true {
            cell?.header.text = arrayOfapprisalQu[indexPath.row].subItemAr
            cell?.sub.text = arrayOfapprisalQu[indexPath.row].subqItemAr
        } else {
            cell?.header.text = arrayOfapprisalQu[indexPath.row].subIqtemEN
            cell?.sub.text = arrayOfapprisalQu[indexPath.row].subIqtemEN
        }
        return cell!
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = ((collectionView.frame.width ) ) // 15
        return CGSize(width: width, height: collectionView.frame.height)
    }
}

extension EvaluationPopupViewController: POPupCellDelegation {
    
    func namePOPupCellDelegationfunc(id: String, index: Int) {
        arrayOfDic[index].ITEMVAL = id
        if index == arrayOfDic.count - 1 {
            dismiss(animated: true)
            delegate?.fromEvaliation(Array: arrayOfDic)
        }
    }
}
