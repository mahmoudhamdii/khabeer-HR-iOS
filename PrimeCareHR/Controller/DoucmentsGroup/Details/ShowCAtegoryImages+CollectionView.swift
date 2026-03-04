//
//  ShowCAtegoryImages+CollectionView.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/11/21.
//

import Foundation
import UIKit
import Kingfisher
import SimpleImageViewer

extension ShowCategotyImagesViewController:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout
{
    
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {

     return   arrayOfURLImage.count

    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = (collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryImageCell", for: indexPath) as? CategoryImageCell)!
        
        if arrayOfURLImage[indexPath.row].URL != nil
        {
            cell.image1.kf.setImage(with:arrayOfURLImage[indexPath.row].URL ,placeholder: UIImage(named: "picture.png"))

        }
        else
        {
            cell.image1.image = arrayOfURLImage[indexPath.row].Image

        }
      
        
        cell.clear.addTarget(self, action: #selector(deleteImage), for: .touchUpInside)
        cell.clear.tag = indexPath.row
        
//        if arrayOfImagesub[indexPath.row] .bufferStatues == "3"
//        {
//            cell.isHidden = true
//        }
//        else
//        {
//            cell.isHidden = false
//
//        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
      
            
            let screenSize = UIScreen.main.bounds
            let screenWidth = screenSize.width
            
            return CGSize(width: screenWidth * 0.4 , height:230)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let cell: CategoryImageCell = collectionView.cellForItem(at: indexPath) as! CategoryImageCell
        let configuration = ImageViewerConfiguration { config in
            config.imageView = cell.image1
        }
        let imageViewerController = ImageViewerController(configuration: configuration)
        present(imageViewerController, animated: true)
    }
    
    func setupUI(){
        collectionviewOfImages.register(UINib(nibName: "CategoryImageCell", bundle: .main), forCellWithReuseIdentifier: "CategoryImageCell")
        
        
        for (Index,item) in self.arrayOfImagesub.enumerated()
        {
            
//            let str = "http://\(UserDefaults.standard.getIP())/\(baseURL)\(item.blobPath ?? "")"
            let str1 = "str".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
            
            let url =  URL(string:str1 ?? "" )
            let ArrayOfURLImageObject = ArrayOfURLImage(URL: url, Image: nil, BolbObject: item)
            
            arrayOfURLImage.append(ArrayOfURLImageObject)
            
        }
        
        collectionviewOfImages.delegate = self
        collectionviewOfImages.dataSource = self
        collectionviewOfImages.reloadData()
        
        self.navigationController?.navigationBar.isHidden = false
        
        
        let addButton: UIBarButtonItem = UIBarButtonItem(title: "Save", style: .done, target: self, action: #selector(save))
        self.navigationItem.rightBarButtonItem = addButton
        self.navigationController?.navigationBar.isHidden = false
        let defaults = UserDefaults.standard

        if let savedPerson = defaults.object(forKey: "SavedPerson") as? Data {
            let decoder = JSONDecoder()
            if let loadedPerson = try? decoder.decode(UserLoginResponse.self, from: savedPerson) {
               
                userObjectL = loadedPerson
            }
        }

      

      

    }
    @objc func save()
    {
        showIndicator()
        DocumentsTransaction.removeAll()
        _DOCUMNET_SCAN_TRANSACTION_BLOB.removeAll()
        
        
        
        //                self.arrayOfSelectedImage.append(image)

        for i in arrayOfURLImage.enumerated()
        {
            if i.element.Image != nil
            {
                self.arrayOfSelectedImage.append(i.element.Image!)
            }
        }
        
        
        AppConnectionsHandler.upload(url:  AuthUrl.instance.Deal(), params: nil, headers: nil, images: self.arrayOfSelectedImage, imageRequestKey: "filename", type: resonseOfSavedImages.self){ (status, model, error) in
            self.showIndicator(false)
            switch status {
         
            case .sucess:
                let model = model as! resonseOfSavedImages
                self.ImagiesSavedObject = model
                
                for i in self.ImagiesSavedObject!.imageNames.enumerated()
                {
                    self.DocumentsTransaction.append(["CAT_ID":self.categoryId,"BUFFER_STATUS":"1","OWNER_ID":self.userObjectL?.empid ?? "","OWNER_TYPE":"2","SERIAL":-1 ])
                    
                    self._DOCUMNET_SCAN_TRANSACTION_BLOB.append(["BLOB_PATH":i.element ,"BLOB_TYPE":"1","BUFFER_STATUS":1 ,"SCANNING_FILING_METHOD":2, "SERIAL":-1,"USER_ENTER":self.userObjectL?.empid ?? ""])
                    
                }
                
                
                
                self.si = ["BranchID":self.userObjectL?.defaultbranch ?? "" ,"ComputerName":"IOS","LanguageID":"1","UserID":self.userObjectL?.customUsername ?? ""]
                
                self._scan_parms = ["BranchID":self.userObjectL?.defaultbranch ?? "","OWNER_TYPE":"2","REF_CODE":"10","USER_ID":self.userObjectL?.empid ?? ""]

                
                for (_,item) in self.arrayOfsavedImagesDeleted.enumerated()
                {
                    
                    self.DocumentsTransaction.append(["BUFFER_STATUS":"2","CAT_ID":self.categoryId  ,"OWNER_ID":self.userObjectL?.empid ?? "","OWNER_TYPE":"2","SERIAL":item.serial ?? ""])
                    self._DOCUMNET_SCAN_TRANSACTION_BLOB.append(["BLOB_TYPE":item.blobType ,"BUFFER_STATUS":"3","SCANNING_FILING_METHOD":item.scanningFilingMethod ,"SERIAL":item.serial ?? "", "SERIAL_BLOB":item.serialBlob ?? "","USER_ENTER":self.userObjectL?.empid ?? ""])
                    
                }
                
                for (_,item) in self.arrayOfURLImage.enumerated() {
                  
                    if item.URL != nil
                    {
                        
                        self.DocumentsTransaction.append(["BUFFER_STATUS":"2","CAT_ID":self.categoryId,"OWNER_ID":self.userObjectL?.empid ?? "","OWNER_TYPE":"2","SERIAL":item.BolbObject?.serial ?? "" ])
                        
                        self._DOCUMNET_SCAN_TRANSACTION_BLOB.append(["BLOB_TYPE":item.BolbObject?.blobType ?? "" ,"BUFFER_STATUS":"1","SCANNING_FILING_METHOD":item.BolbObject?.scanningFilingMethod ?? "","SERIAL":item.BolbObject?.serial ?? "", "SERIAL_BLOB":item.BolbObject?.serialBlob ?? "","USER_ENTER":self.userObjectL?.empid ?? ""])
                    }
                }
                
                
                
                let params = ["si":self.si,"DocumentsTransaction":self.DocumentsTransaction,"_DOCUMNET_SCAN_TRANSACTION_BLOB":self._DOCUMNET_SCAN_TRANSACTION_BLOB,"_scan_parms":self._scan_parms] as [String : Any]
                
                self.showIndicator(true)
                
                print(params)

                AppConnectionsHandler.raw(url: AuthUrl.instance.save_document(), params: params, headers: nil, type: EvaluationSaveResponse.self)
                { (status, model, error) in
                    self.showIndicator(false)
                    
                    let model = model as! EvaluationSaveResponse

                    AppPopUpHandler.instance.showAlert(messageToDisplay:model.message ?? "")
                    
                }
                break
            case .error:
                AppPopUpHandler.instance.showAlert(messageToDisplay: "There is An Error")
                
                break
            }
            
        }

       
       
    }
    
    @objc func deleteImage(sender:UIButton){
        
//        arrayOfImagesub.remove(at: sender.tag)
        
        
        if arrayOfURLImage[sender.tag].Image != nil
        {
        
        }
        else
        {
            
            arrayOfsavedImagesDeleted.append(arrayOfURLImage[sender.tag].BolbObject!)
            
        }
        arrayOfURLImage.remove(at: sender.tag)

        
        collectionviewOfImages.reloadData()
       
    }
    
    
}
