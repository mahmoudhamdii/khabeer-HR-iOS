
import Foundation

class AuthUrl {
    
    static let instance = AuthUrl()
    private init () {}
    
  //  #if debug
  //  private let baseUrl = "http://41.32.245.59:210/MobileApiEmployess/api/"
   // private let LabRad_IMAGE_BASE_URL = "http://40.127.194.127:55/"
  //  #else
 //   private let baseUrl = "http://41.32.245.59:210/MobileApiEmployess/api/"  // old server
//    private let baseUrl = "http://197.44.77.68:210/MobileApiEmployess/api/"  // new serveer
    private let baseUrl = "http://41.33.82.156:210/MobileApiEmployess/api/"  // new serveer
    private let LabRad_IMAGE_BASE_URL = "http://40.127.194.127:55/"
   // #endif
    
//    public   let saveVacationUrl = "\(baseUrl)PersonalController/"
    public  func getLogin() -> String {
        return "\(baseUrl)Hr/Authenticate"
    }
    public  func loadRESIGNATIONCANCEL() -> String {
        return "\(baseUrl)Hr/loadRESIGNATIONCANCEL"
    }
    public  func loadSickLeaveVacation() -> String {
        return "\(baseUrl)Hr/loadSickLeaveVacation"
    }
    public  func load_emloyee_evaulation() -> String {
        return "\(baseUrl)Hr/load_emloyee_evaulation"
    }
    public  func get_appraisal_items() -> String {
        return "\(baseUrl)Hr/get_appraisal_items"
    }
    public  func save_apprisal() -> String {
        return "\(baseUrl)Hr/save_apprisal"
    }
    public   func load_payroll() -> String {
        return "\(baseUrl)Hr/load_payroll"
    }
    public  func save_resignal() -> String {
        return "\(baseUrl)Hr/save_resignal"
    }
    public  func loadRoaster() -> String {
        return "\(baseUrl)Hr/loadRoaster"
    }
    public  func getEmpVacations() -> String {
        return "\(baseUrl)Hr/getEmpVacations"
    }
    public  func loadVacancies() -> String {
        return "\(baseUrl)Hr/loadVacancies"
    }
    public  func sickLeaveVaclPeriod() -> String {
        return "\(baseUrl)Hr/sickLeaveVaclPeriod"
    }
    
    
    public   func get_vac_balance() -> String {
        return "\(baseUrl)Hr/get_vac_balance"
    }
    public  func get_vac_period() -> String {
        return "\(baseUrl)Hr/get_vac_period"
    }
    public  func PersonalController() -> String {
        return "\(baseUrl)GetEmployees_online"
    }
    
    public  func AlertMangmentController() -> String {
        return "\(baseUrl)AlertMangmentController/GET_ALERTS_COUNTS"
    }
    
    public  func GET_ALERTS_DETAILS() -> String {
        return "\(baseUrl)AlertMangmentController/GET_ALERTS_DETAILS"
    }

    public  func save_vac() -> String {
        return "\(baseUrl)Hr/save_vac"
    }
    public func loadScan() -> String {
        return "\(baseUrl)Hr/loadScan"
    }
    
    public  func saveSickLeaveVacation() -> String {
        return "\(baseUrl)Hr/saveSickLeaveVacation"
    }
    public  func resignationCancel() -> String {
        return "\(baseUrl)Hr/resignationCancel"
    }
    
    
    public  func save_document() -> String {
        return "\(baseUrl)Hr/save_document"
    }
    public  func Deal() -> String {
        return "\(baseUrl)/Deal"
    }
    public  func get_rating_history() -> String {
        return "\(baseUrl)Hr/get_rating_history"
    }
    public func loadVactionReturn() -> String {
        return "\(baseUrl)Hr/loadVactionReturn"
    }
    
    public   func save_vacation_return() -> String {
        return "\(baseUrl)Hr/save_vacation_return"
    }
    
    public   func get_emp_pic() -> String {
        return "\(baseUrl)Hr/get_emp_pic"
    }
    
  public  func workflow() -> String {
        return "\(baseUrl)WorkFlowController/workflow"
    }
    
    
    func loadAttendance() -> String {
        "\(baseUrl)Hr/loadAttendance"
    }
    func saveAttendance() -> String {
        "\(baseUrl)Hr/saveAttendance"
    }
    
}
