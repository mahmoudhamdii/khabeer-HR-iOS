// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let welcome = try? newJSONDecoder().decode(Welcome.self, from: jsonData)

import Foundation

// MARK: - Welcome
struct evaluationsBigModel: Codable {
    let workflow: [Workflow]?
    let evaluations: Evaluations?
}

// MARK: - Evaluations
struct Evaluations: Codable {
    let hremployeeevaluationRow: [HremployeeevaluationRow]

    enum CodingKeys: String, CodingKey {
        case hremployeeevaluationRow = "HREMPLOYEEEVALUATION_ROW"
    }
}

// MARK: - HremployeeevaluationRow
struct HremployeeevaluationRow: Codable {
    let trainingEnddate, evalstatus, branchid, appraisalstatusNameEn: String?
    let evaluatorType: String?
    let badPoints: String?
    let transdate, evaltype: String?
    let advicesorwarning: String?
    let appraisaltypeID, advertiseCourseID: String?
    let goodPoints: String?
    let appraisaltypeNameAr, lastmodedate: String?
    let employeecomment, deletedFlag, trainerName: String?
    let empDataEn: String?
    let trainingName: String?
    let appraisalstatusNameAr, itemenname, empEnDataEvaluator, evaluatoridTypeNameEn: String?
    let applicantID: String?
    let nameAr: String?
    let workteamskill: String?
    let itemweight, degreeSerial, empID, evaluatorid: String?
    let userID, itemarname, appraisaltypeNameEn, evalstartdate: String?
    let empDataAr, evalmethodcode: String?
    let evaluatorcomment, wantedTarget: String?
    let evalserial, evaltotvalue, empArDataEvaluator: String?
    let remarks: String?
    let appraisalstatusID, evaluatoridTypeNameAr, evaluatoridType, evalenddate: String?
    let nameEn: String?
    let jobacheivement: String?

    enum CodingKeys: String, CodingKey {
        case trainingEnddate = "TRAINING_ENDDATE"
        case evalstatus = "EVALSTATUS"
        case branchid = "BRANCHID"
        case appraisalstatusNameEn = "APPRAISALSTATUS_NAME_EN"
        case evaluatorType = "EVALUATOR_TYPE"
        case badPoints = "BAD_POINTS"
        case transdate = "TRANSDATE"
        case evaltype = "EVALTYPE"
        case advicesorwarning = "ADVICESORWARNING"
        case appraisaltypeID = "APPRAISALTYPE_ID"
        case advertiseCourseID = "ADVERTISE_COURSE_ID"
        case goodPoints = "GOOD_POINTS"
        case appraisaltypeNameAr = "APPRAISALTYPE_NAME_AR"
        case lastmodedate = "LASTMODEDATE"
        case employeecomment = "EMPLOYEECOMMENT"
        case deletedFlag = "DELETED_FLAG"
        case trainerName = "TRAINER_NAME"
        case empDataEn = "EMP_DATA_EN"
        case trainingName = "TRAINING_NAME"
        case appraisalstatusNameAr = "APPRAISALSTATUS_NAME_AR"
        case itemenname = "ITEMENNAME"
        case empEnDataEvaluator = "EMP_EN_DATA_EVALUATOR"
        case evaluatoridTypeNameEn = "EVALUATORID_TYPE_NAME_EN"
        case applicantID = "APPLICANT_ID"
        case nameAr = "NAME_AR"
        case workteamskill = "WORKTEAMSKILL"
        case itemweight = "ITEMWEIGHT"
        case degreeSerial = "DEGREE_SERIAL"
        case empID = "EMP_ID"
        case evaluatorid = "EVALUATORID"
        case userID = "USER_ID"
        case itemarname = "ITEMARNAME"
        case appraisaltypeNameEn = "APPRAISALTYPE_NAME_EN"
        case evalstartdate = "EVALSTARTDATE"
        case empDataAr = "EMP_DATA_AR"
        case evalmethodcode = "EVALMETHODCODE"
        case evaluatorcomment = "EVALUATORCOMMENT"
        case wantedTarget = "WANTED_TARGET"
        case evalserial = "EVALSERIAL"
        case evaltotvalue = "EVALTOTVALUE"
        case empArDataEvaluator = "EMP_AR_DATA_EVALUATOR"
        case remarks = "REMARKS"
        case appraisalstatusID = "APPRAISALSTATUS_ID"
        case evaluatoridTypeNameAr = "EVALUATORID_TYPE_NAME_AR"
        case evaluatoridType = "EVALUATORID_TYPE"
        case evalenddate = "EVALENDDATE"
        case nameEn = "NAME_EN"
        case jobacheivement = "JOBACHEIVEMENT"
    }
}

// MARK: - Workflow
struct Workflow: Codable {
    let shortNameEn: String?
    let parentProcessInfoCode, daysCount, generalSetup, objectID: String?
    let id: String?
    let nameEn: String?
    let parentProcess: String?
    let processCategory: String?
    let processSort, mobileFlag: String?
    let sheetid: String?
    let processAppcode: String?
    let nameAr: String?
    let shortNameAr, picName: String?
    let processInfoCode: String?
    let color: String?
    let hasSheet, processEnabled, processMandatory, processAppcodeVal: String?

    enum CodingKeys: String, CodingKey {
        case shortNameEn = "SHORT_NAME_EN"
        case parentProcessInfoCode = "PARENT_PROCESS_INFO_CODE"
        case daysCount = "DAYS_COUNT"
        case generalSetup = "GENERAL_SETUP"
        case objectID = "OBJECT_ID"
        case id = "ID"
        case nameEn = "NAME_EN"
        case parentProcess = "PARENT_PROCESS"
        case processCategory = "PROCESS_CATEGORY"
        case processSort = "PROCESS_SORT"
        case mobileFlag = "MOBILE_FLAG"
        case sheetid = "SHEETID"
        case processAppcode = "PROCESS_APPCODE"
        case nameAr = "NAME_AR"
        case shortNameAr = "SHORT_NAME_AR"
        case picName = "PIC_NAME"
        case processInfoCode = "PROCESS_INFO_CODE"
        case color = "COLOR"
        case hasSheet = "HAS_SHEET"
        case processEnabled = "PROCESS_ENABLED"
        case processMandatory = "PROCESS_MANDATORY"
        case processAppcodeVal = "PROCESS_APPCODE_VAL"
    }
}



