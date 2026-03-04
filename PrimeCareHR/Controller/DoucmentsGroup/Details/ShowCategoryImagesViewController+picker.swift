//
//  ShowCategoryImagesViewController+picker.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 4/12/21.
//

import Foundation
import UIKit
extension ShowCategotyImagesViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    
    func setupPicker()  {
        viewCamera.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(viewGallery)))
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            picker.dismiss(animated: true) {
//                form-data; name="file"; filename="magazine-unlock-01-2.3.7642-_862BFCADAB67AEE778F453671871F3E1.jpg"
//                self.arrayOfSelectedImage.append(image)
//
                
                let   arrayOfURLImageObject = ArrayOfURLImage(URL: nil, Image: image)
                self.arrayOfURLImage.append(arrayOfURLImageObject)
                
                self.collectionviewOfImages.reloadData()
              
                self.collectionviewOfImages.scrollToBottom(animated: true)
                
                
            }
            
        }
    }
    
    @objc func viewGallery() {
      
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.delegate = self
        
        self.present(picker, animated: true, completion: nil)
        
    }
}
