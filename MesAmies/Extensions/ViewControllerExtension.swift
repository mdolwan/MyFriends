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
        }
        return color
    }
}
