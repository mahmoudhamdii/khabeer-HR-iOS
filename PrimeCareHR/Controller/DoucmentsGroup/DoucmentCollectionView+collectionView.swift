//
//  DoucmentCollectionView+collectionView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/10/21.
//

import Foundation
import UIKit

extension DoucmentViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func setupUI() {
        categoryCollectionView.register(UINib(nibName: "CategoryCollectionView", bundle: .main), forCellWithReuseIdentifier: "CategoryCollectionView")
        imageCollectionView.register(UINib(nibName: "imageCollectionView", bundle: .main), forCellWithReuseIdentifier: "imageCollectionView")
        self.navigationController?.navigationBar.isHidden = false
        
        imageCollectionView.delegate = self
        imageCollectionView.dataSource = self
        
        categoryCollectionView.delegate = self
        categoryCollectionView.dataSource = self
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == categoryCollectionView {
            return self.CategoryBigModelObject?.group?.count ?? 0
        } else {
            return self.arrayOfImage.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == categoryCollectionView {
            return CGSize(width: (self.CategoryBigModelObject?.group?[indexPath.row].nameEn.size(withAttributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 17.5)]).width)! + 5 , height: collectionView.frame.height)
        } else {
            let screenSize = UIScreen.main.bounds
            let screenWidth = screenSize.width
            return CGSize(width: screenWidth * 0.4, height:180)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == imageCollectionView {
            let cell = (collectionView.dequeueReusableCell(withReuseIdentifier: "imageCollectionView", for: indexPath) as? imageCollectionView)!
            cell.name.text = arrayOfImage[indexPath.row].nameEn
            cell.count.text = arrayOfImage[indexPath.row].countCategories ?? "0"
            return cell
        } else {
            let cell = (collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryCollectionView", for: indexPath) as? CategoryCollectionView)!
            cell.categoryName.text = self.CategoryBigModelObject?.group?[indexPath.row].nameEn ?? ""
            if selectedIndex == indexPath.row {
                cell.categoryNameView.isHidden = false
                cell.categoryName.alpha = 1
            } else {
                cell.categoryNameView.isHidden = true
                cell.categoryName.alpha = 0.7
            }
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == categoryCollectionView {
        selectedIndex = indexPath.row
        categoryCollectionView.reloadData()
            self.arrayOfImage =   (self.CategoryBigModelObject?.category?.filter{$0.groupID == self.CategoryBigModelObject?.group?[indexPath.row].id})!
            imageCollectionView.reloadData()
        } else if collectionView == imageCollectionView {
            self.arrayOfImagesub = (self.CategoryBigModelObject?.blob?.filter{$0.catID == arrayOfImage[indexPath.row].id}) ?? []
            let vc = ShowCategotyImagesViewController()
            vc.arrayOfImagesub = self.arrayOfImagesub
            vc.baseURL = self.CategoryBigModelObject?.baseURL ?? ""
            vc.categoryId =  arrayOfImage[indexPath.row].id ?? ""
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}
