//
//  ViewControllerExtension.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 24/07/2023.
//

import Foundation
import UIKit

extension UIViewController
{
    func  createYears()->[Int]{
        var tempArray = [Int]()
        for i in 1945...Calendar.current.component(.year, from: Date()){
            tempArray.append(i)
        }
        return tempArray
    }
    
    func setColor(_ level : String)-> UIColor{
        var color = UIColor.clear
        if level == "إبتدائي" {
            color = UIColor.red
        }else if level == "إعدادي" {
            color = UIColor.orange
        }else if level == "ثانوي"{
            color = UIColor.systemMint
        }else if level == "" {
            color = UIColor.lightGray
        }
        return color
    }
}

extension UIViewController {
    func getTime() -> Date{
        let year = (Calendar.current.component(.year, from: Date()))
        let month = (Calendar.current.component(.month, from: Date()))
        let day = (Calendar.current.component(.day, from: Date()))
        let hours = (Calendar.current.component(.hour, from: Date()))
        let minutes = (Calendar.current.component(.minute, from: Date()))
        let seconds = (Calendar.current.component(.second, from: Date()))
        
        let isoDate = "\(year)-\(month)-\(day) \(hours):\(minutes):\(seconds)"

         let dateFormatter = DateFormatter()
         //dateFormatter.locale = Locale(identifier: "fr_FR") // set locale to reliable US_POSIX
         dateFormatter.setLocalizedDateFormatFromTemplate("yyyy-MM-dd HH:mm:ss")
        //dateFormatter.locale = NSLocale.current
         dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let date = dateFormatter.date(from:isoDate)
        return date!
    }
}
