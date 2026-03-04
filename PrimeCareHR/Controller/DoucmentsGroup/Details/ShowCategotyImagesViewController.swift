//
//  ShowCategotyImagesViewController.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/11/21.
//

import UIKit

class ShowCategotyImagesViewController: UIViewController {
    var arrayOfImagesub = [BLOB]()
    var arrayOfSavedImages = [String:Any]()
    var baseURL = ""
    var userObjectL:UserLoginResponse?
    var DocumentsTransaction = [[String:Any]]()
    @IBOutlet weak var viewCamera: RoundUIView!

    var si = [String:Any]()
    var _scan_parms = [String:Any]()
    var _DOCUMNET_SCAN_TRANSACTION_BLOB = [[String:Any]]()
    
    var arrayOfURLImage = [ArrayOfURLImage]()
    
    var arrayOfSelectedImage = [UIImage]()

    var ImagiesSavedObject :resonseOfSavedImages?
    var categoryId = ""

    var arrayOfsavedImagesDeleted = [BLOB]()

    

    @IBOutlet weak var collectionviewOfImages: UICollectionView!
    override func viewDidLoad() {
        super.viewDidLoad()

        print(self.categoryId)
        setupUI()
        setupPicker()

    }



}
