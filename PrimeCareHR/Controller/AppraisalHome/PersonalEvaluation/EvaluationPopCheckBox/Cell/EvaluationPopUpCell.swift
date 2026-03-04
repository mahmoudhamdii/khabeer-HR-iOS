//
//  EvaluationPopUpCell.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/24/21.
//

import UIKit

protocol POPupCellDelegation {
    func namePOPupCellDelegationfunc(id: String, index: Int)
}
class EvaluationPopUpCell: UICollectionViewCell ,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
  
    @IBOutlet weak var slider: UISlider!
    @IBOutlet weak var header: UILabel!
    @IBOutlet weak var sub: UILabel!
    @IBOutlet weak var indexPathnumberOfQu: UILabel!
    @IBOutlet weak var collectionview: UICollectionView!
    
    var selectedIndex = 0
    var arrayOfOptions1 :ItemDisplayDetails?
    var priviewType = ""
    var delagete:POPupCellDelegation?
    var arrayOfAllQutsions  = [apprisalQu]()
    var indexOfCell = 0
    var arrayOfDicToEdit = [modelOfSAveOptions]()

    override func awakeFromNib() {
        super.awakeFromNib()
        collectionview.register(UINib(nibName: "EvaliationOptionCell", bundle: .main), forCellWithReuseIdentifier: "EvaliationOptionCell")
        collectionview.delegate = self
        collectionview.dataSource = self
        collectionview.reloadData()
    }
    
    @IBAction func sliderValueChanged(_ sender: UISlider) {
        arrayOfDicToEdit[indexOfCell].ITEMVAL = String(sender.value)
        delagete?.namePOPupCellDelegationfunc(id: String(sender.value), index: indexOfCell)
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayOfOptions1?.itemDisplayDetailsRow.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = (collectionView.dequeueReusableCell(withReuseIdentifier: "EvaliationOptionCell", for: indexPath) as? EvaliationOptionCell)!
        cell.optionLabel.text = arrayOfOptions1?.itemDisplayDetailsRow[indexPath.row].nameEn ?? ""
        if selectedIndex == indexPath.row {
            cell.innerView.backgroundColor = #colorLiteral(red: 0.9372549057, green: 0.3490196168, blue: 0.1921568662, alpha: 1)
        } else {
            cell.innerView.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        delagete?.namePOPupCellDelegationfunc(id: arrayOfOptions1?.itemDisplayDetailsRow[indexPath.row].id ?? "", index: indexOfCell)
        selectedIndex = indexPath.row
//        arrayOfDicToEdit[indexOfCell].ITEMVAL = arrayOfOptions1?.itemDisplayDetailsRow[indexPath.row].id ?? ""
        collectionview.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       return CGSize(width: 120, height: 30)
   }
    
    func configCell(arrayOfOptions: ItemDisplayDetails?, arrayOfOptions12: [modelOfSAveOptions], IndexOfBigCell: Int, arrayOfAllQutsions: [apprisalQu]) {
        indexOfCell = IndexOfBigCell
        arrayOfDicToEdit = arrayOfOptions12
        arrayOfOptions1 = arrayOfOptions
        self.arrayOfAllQutsions = arrayOfAllQutsions
        if  priviewType == "1" {
            collectionview.isHidden = false
            slider.isHidden = true
        } else {
            collectionview.isHidden = true
            slider.isHidden = false
        }
    }
}
