//
//  AppConstant.swift
//  Youmeda
//
//  Created by Mohamed on 1/9/21.
//
import Foundation

let FONT_REGULAR = "Cairo-Regular"
let FONT_SEMIBOLD = "Cairo-SemiBold"
let FONT_BOLD = "Cairo-Bold"
let FONT_BLACK = "Cairo-Black"
let OK = "OK"
let CANCEL = "CANCEL"
let ENTER_NAME = "ENTER_NAME"
let ENTER_VALID_MAIL = "ENTER_VALID_MAIL"
let ENTER_PHONE = "ENTER_PHONE"
let ENTER_PASSWORD = "ENTER_PASSWORD"
let PASSWORDS_MUST_BE_IDENTICAL = "PASSWORDS_MUST_BE_IDENTICAL";
let ENTER_BIRTHDATE = "ENTER_BIRTHDATE"
let ENTER_FULL_NAME = "ENTER_FULL_NAME"
var IN_REVIEW = "1"

enum PaymentRequestType : String {
    case Lab = "0"
    case Rad = "1"
    case Clinic = "2"
    case Pharmacy = "3"
    case Nurse = "4"
}

var backFromLogin = false
let PROFESSOR = "PROFESSOR"
let CONSULTANT = "CONSULTANT"
let LECTURER = "LECTURER"
let SPECIALIST = "SPECIALIST"
