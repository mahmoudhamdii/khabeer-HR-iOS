//
//  DoucmentViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/10/21.
//

import UIKit

class DoucmentViewController: UIViewController {
    
    @IBOutlet weak var imageCollectionView: UICollectionView!
    @IBOutlet weak var categoryCollectionView: UICollectionView!
    
    var userObjectL:UserLoginResponse?
    var arrayOfImage = [Category]()
    var arrayOfImagesub = [BLOB]()
    var selectedIndex = 0
    var CategoryBigModelObject: CategoryBigModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        let defaults = UserDefaults.standard
        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
                userObjectL = loadedPerson
                getData()
            }
        }
    }
    
    func getData() {
        showIndicator()
        let params = ["OWNER_ID":userObjectL?.empid ?? "", "OWNER_TYPE":"2"]
        AppConnectionsHandler.post(url: AuthUrl.instance.loadScan(), params: params , headers: nil, type: CategoryBigModel.self) { (status, model, error) in
            self.showIndicator(false)
            let model = model as! CategoryBigModel
            self.CategoryBigModelObject =  model
            if let arrayOfImageConstant = self.CategoryBigModelObject?.category?.filter{$0.groupID == self.CategoryBigModelObject?.group?[0].id} {
                self.arrayOfImage = arrayOfImageConstant
            }
            self.categoryCollectionView.delegate = self
            self.categoryCollectionView.dataSource = self
            self.categoryCollectionView.reloadData()
            self.imageCollectionView.delegate = self
            self.imageCollectionView.dataSource = self
            self.imageCollectionView.reloadData()
        }
    }
}
