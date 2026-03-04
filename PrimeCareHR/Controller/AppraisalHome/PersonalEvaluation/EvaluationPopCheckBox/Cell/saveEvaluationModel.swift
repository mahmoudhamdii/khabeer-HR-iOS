//
//  saveEvaluationModel.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/28/21.
//

import Foundation


struct optionalArray {
   var BUFFER_STATUS = 1
    var EMP_ID = 1
    var ITEMCODE = 1
    var ITEMVAL = 1
    var ITEMWEIGHT = 1
    var SERIAL = 1


}


struct EvaluationSaveResponse:Codable {
    let code :String?
    let message :String?
    enum CodingKeys: String, CodingKey {
        case code = "code"
        case message = "message"
       
    }
}
