//
//  PayrollHomeVC.swift
//  PrimeCareHR
//
//  Created by mostafa gabry on 3/30/21.
//

import UIKit
import Charts
class PayrollHomeVC: UIViewController {

    @IBOutlet weak var netSalary: UILabel!{
        didSet {
            netSalary.setBoldFont(.s24)
        }
    }
    @IBOutlet weak var deducations: UILabel!{
        didSet {
            deducations.setBoldFont(.s24)
        }
    }
    @IBOutlet weak var allowans: UILabel!{
        didSet {
            allowans.setBoldFont(.s24)
        }
    }
    @IBOutlet weak var gridTableView: UITableView!
    @IBOutlet weak var chartOfClerk: PieChartView!
    @IBOutlet weak var date: UILabel!{
        didSet {
            date.setBoldFont(.s12)
        }
    }
    @IBOutlet weak var totalSalary: UILabel!{
        didSet {
            totalSalary.setBoldFont(.s24)
        }
    }
    @IBOutlet weak var clerkName: UILabel!{
        didSet {
            clerkName.setBoldFont(.s13)
        }
    }
    @IBOutlet weak var clerkSpeciality: UILabel!{
        didSet {
            clerkSpeciality.setBoldFont(.s13)
        }
    }
    
    var modelPayroll:Payrollmodel?
    var userObjectL:UserLoginResponse?
    var chartIntegers = [Int]()
    var chartString = [String]()
    var totalSalary1 = 0.0
    var deducationsTottal = 0.0
    var netSalaryValue = 0.0
    
    var arrayOfColorsTrueFalse = [Bool]()


    @IBOutlet weak var stackOfDeDucations: UIStackView!
    override func viewDidLoad() {
        super.viewDidLoad()

        arrayOfColorsTrueFalse.append(true)
        setupUI()
    }


     func setChart(pieChartView: PieChartView, values: [Double]) {

        var dataEntries = [ChartDataEntry]()

            let dataPoints = chartString
        
        print(chartString.count)

            for i in 0..<dataPoints.count {
                let dataEntry = PieChartDataEntry(value: values[i], label: dataPoints[i])
                dataEntries.append(dataEntry)
            }

        let pieChartDataSet = PieChartDataSet(entries: dataEntries, label: "")
            let green = UIColor(red: 47/255, green: 164/255, blue: 59/255, alpha: 1.0)
            let blue = UIColor(red: 17/255, green: 128/255, blue: 127/255, alpha: 1.0)
            pieChartDataSet.colors = [green, blue, .orange]
            let pieChartData = PieChartData(dataSet: pieChartDataSet)
            let formatter = NumberFormatter()
            formatter.numberStyle = .percent
            formatter.maximumFractionDigits = 2
            formatter.multiplier = 1.0
            formatter.percentSymbol = "%"
            pieChartData.setValueFormatter(DefaultValueFormatter(formatter: formatter))
            pieChartView.data = pieChartData
//            pieChartView.centerText = "Amount Spent"
        
           pieChartView.setExtraOffsets(left: -15, top: -15, right: -15, bottom: -15)
           pieChartView.chartDescription.text = ""
           pieChartView.usePercentValuesEnabled = true
           pieChartView.legend.horizontalAlignment = .center
           pieChartView.drawEntryLabelsEnabled = false
           pieChartView.holeRadiusPercent = 0.55
           pieChartView.highlightPerTapEnabled = false
           pieChartView.animate(yAxisDuration: 2.0, easingOption: .easeInBack)

    }

}
