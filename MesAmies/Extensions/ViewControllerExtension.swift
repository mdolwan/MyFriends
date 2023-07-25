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
}
