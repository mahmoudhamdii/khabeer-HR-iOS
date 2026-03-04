//
//  DateExtension.swift
//  ElMqraaStudent
//
//  Created by Mohamed on 22/09/2022.
//

import Foundation
extension Date {
    
    func interval(ofComponent comp: Calendar.Component, fromDate date: Date) -> Int {
        
        let currentCalendar = Calendar.current
        
        guard let start = currentCalendar.ordinality(of: comp, in: .era, for: date) else { return 0 }
        guard let end = currentCalendar.ordinality(of: comp, in: .era, for: self) else { return 0 }
        
        return end - start
    }
    var asString: String
    {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.long
        
        dateFormatter.timeStyle = DateFormatter.Style.none
        return dateFormatter.string(from: self)
    }
    var asStringFull: String
    {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.full
        
        dateFormatter.timeStyle = DateFormatter.Style.none
        return dateFormatter.string(from: self)
    }
    var asStringDMY: String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.locale =  Locale(identifier: "en")

        dateFormatter.dateFormat = "dd/MM/yyyy"
        
        return dateFormatter.string(from: self)
    }
    var asStringDMYDashes: String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.locale =  Locale(identifier: "en")
        
        dateFormatter.dateFormat = "dd-MM-yyyy"
        
        return dateFormatter.string(from: self)
    }
    var asStringYMD: String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en")
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        return dateFormatter.string(from: self)
    }
    var asStringYMDWithTime: String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        
        return dateFormatter.string(from: self)
    }
    var asStringDMYWithTime: String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy HH:mm:ss"
        
        return dateFormatter.string(from: self)
    }
    var asStringYMDWithoutZero: String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-d"
        
        return dateFormatter.string(from: self)
    }
    func timeAgoSinceDate(numericDates:Bool) -> String {
        let calendar = Calendar.current
        let now = Date()
        let earliest = self < now ? self : now
        let latest =  self > now ? self : now
        
        let unitFlags: Set<Calendar.Component> = [.minute, .hour, .day, .weekOfMonth, .month, .year, .second]
        let components: DateComponents = calendar.dateComponents(unitFlags, from: earliest, to: latest)
        
        if let year = components.year {
            if (year >= 2) {
                return "\(year) years ago"
            } else if (year >= 1) {
                return stringToReturn(flag: numericDates, strings: ("1 year ago", "Last year"))
            }
        }
        
        if let month = components.month {
            if (month >= 2) {
                return "\(month) months ago"
            } else if (month >= 2) {
                return stringToReturn(flag: numericDates, strings: ("1 month ago", "Last month"))
            }
        }
        
        if let weekOfYear = components.weekOfYear {
            if (weekOfYear >= 2) {
                return "\(weekOfYear) months ago"
            } else if (weekOfYear >= 2) {
                return stringToReturn(flag: numericDates, strings: ("1 week ago", "Last week"))
            }
        }
        
        if let day = components.day {
            if (day >= 2) {
                return "\(day) days ago"
            } else if (day >= 2) {
                return stringToReturn(flag: numericDates, strings: ("1 day ago", "Yesterday"))
            }
        }
        
        if let hour = components.hour {
            if (hour >= 2) {
                return "\(hour) hours ago"
            } else if (hour >= 2) {
                return stringToReturn(flag: numericDates, strings: ("1 hour ago", "An hour ago"))
            }
        }
        
        if let minute = components.minute {
            if (minute >= 2) {
                return "\(minute) minutes ago"
            } else if (minute >= 2) {
                return stringToReturn(flag: numericDates, strings: ("1 minute ago", "A minute ago"))
            }
        }
        
        if let second = components.second {
            if (second >= 3) {
                return "\(second) seconds ago"
            }
        }
        
        return "Just now"
    }
    
    private func stringToReturn(flag:Bool, strings: (String, String)) -> String {
        if (flag){
            return strings.0
        } else {
            return strings.1
        }
    }
    
    var asStringWithTime: String
    {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.short
        
        dateFormatter.timeStyle = DateFormatter.Style.short
        return dateFormatter.string(from: self)
    }
    var ToTimeOnly: String
    {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.none
        let timeformat = "hh:mm a"
        dateFormatter.locale =  Locale(identifier: "en")
        dateFormatter.dateFormat = timeformat
        
        return dateFormatter.string(from: self)
    }
    
    var ToDayOnly: String
    {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.none
        let timeformat = "dd"
        dateFormatter.locale =  Locale(identifier: "en")
        dateFormatter.dateFormat = timeformat
        
        return dateFormatter.string(from: self)
    }
    var toWeekDay: String {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.none
        let timeformat = "EEEE"
        dateFormatter.locale =  Locale(identifier: "en")
        dateFormatter.dateFormat = timeformat
        return dateFormatter.string(from: self)
    }
    var ToMonthOnly: String
    {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.none
        let timeformat = "MMM"
        dateFormatter.locale =  Locale(identifier: "en")
        dateFormatter.dateFormat = timeformat
        
        return dateFormatter.string(from: self)
    }
    var withMonthName: String
    {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.none
        let timeformat = "dd MMM yy"
//        dateFormatter.locale =  Locale(identifier: "en")
        dateFormatter.dateFormat = timeformat
        
        return dateFormatter.string(from: self)
    }
    var ToDayTextOnly: String
    {
        let dateFormatter = DateFormatter()
        
        dateFormatter.dateStyle = DateFormatter.Style.none
        let timeformat = "ddd"
        dateFormatter.locale =  Locale(identifier: "en")
        dateFormatter.dateFormat = timeformat
        
        return dateFormatter.string(from: self)
    }
    
    func addDaysToCurrentDate(numofDays: Int) -> Date
    {
        let today = self
        
        return Calendar.current.date(byAdding: .day, value: numofDays, to: today)!
    }
    var YearsBetweenDates: Int
    {
        let selectedDate = self
        let today = Date()
        let cal = Calendar.current
        let components = cal.dateComponents([.year], from: selectedDate, to: today)

        return components.year!
    }
    var trimTime: Date {
        
        
        
        let cal = Calendar(identifier: Calendar.Identifier.gregorian)
        
        
        //        let components = cal.components([.Day, .Month, .Year], fromDate: self)
        return (cal as NSCalendar).date(bySettingHour: 2, minute: 0, second: 0, of: self, options: NSCalendar.Options())!
    }
    
}
