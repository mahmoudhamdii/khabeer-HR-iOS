//
//  StringExtension.swift
//  Safir El3rood
//
//  Created by mohamed elmaazy on 7/26/18.
//  Copyright © 2018 Internet Plus. All rights reserved.
//

import Foundation

extension String {
    
    func stringFromHtml() -> NSAttributedString? {
        let htmlData = NSString(string: self).data(using: String.Encoding.unicode.rawValue)
        
        let options = [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html]
        
        let attributedString = try! NSAttributedString(data: htmlData!, options: options, documentAttributes: nil)
        return attributedString
    }
    
    func isNumber() -> Bool {
        let numberCharacters = NSCharacterSet.decimalDigits.inverted
        return !self.isEmpty && self.rangeOfCharacter(from: numberCharacters) == nil
    }
    
    var withoutHtmlTags: String {
        return self.replacingOccurrences(of: "<[^>]+>", with: "", options:
            .regularExpression, range: nil).replacingOccurrences(of: "&[^;]+;", with:
                "", options:.regularExpression, range: nil).replacingOccurrences(of: "\r\n", with:
                    "", options:.regularExpression, range: nil)
    }
    
    func isEgyptianMobileNumber() -> Bool {
        return self.count == 11 && self.prefix(2) == "01" ? true : false
    }
    
    var localize: String {
        return NSLocalizedString(self, comment: "")
    }
    
    var trimmed: String {
           return self.trimmingCharacters(in: .whitespaces)
       }
    
    func checkFileExist() -> Bool {
        let path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)[0] as String
        let url = NSURL(fileURLWithPath: path)
        if let pathComponent = url.appendingPathComponent((self as NSString).lastPathComponent) {
            let filePath = pathComponent.path
            let fileManager = FileManager.default
            if fileManager.fileExists(atPath: filePath) {
                print("FILE AVAILABLE")
                return true
            } else {
                print("FILE NOT AVAILABLE")
                return false
            }
        } else {
            print("FILE PATH NOT AVAILABLE")
            return false
        }
    }
    
    var htmlToAttributedString: NSAttributedString? {
        guard let data = data(using: .utf8) else { return nil }
        do {
            return try NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding:String.Encoding.utf8.rawValue], documentAttributes: nil)
        } catch {
            return nil
        }
    }
    var htmlToString: String {
        return htmlToAttributedString?.string ?? ""
    }
    
    var ConvertToDate: Date {
        let dateString = self
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SS"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SZ"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm a"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "dd/MM/yyyy HH:mm:ss"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "MM/dd/yyyy"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "yyyy-MM-dd"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "dd-MM-yyyy"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "MMM d yyyy h:mm"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        
        dateFormatter.dateFormat = "HH:mm:ss"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        dateFormatter.dateFormat = "HH:mm a"
        if dateFormatter.date(from: dateString) != nil {
            return dateFormatter.date(from: dateString) ?? .init()
        }
        
        if dateString == ""
        {
            return Date()
        }
        return dateFormatter.date(from:dateString) ?? .init()
    }
}


