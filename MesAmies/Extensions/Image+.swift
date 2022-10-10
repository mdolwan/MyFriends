//
//  Image+.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 03/10/2022.
//

import Foundation
import UIKit

extension UIImageView {
    
    func makeRounded() {
        
        //layer.borderWidth = 1
        //layer.masksToBounds = false
        layer.borderColor = UIColor.black.cgColor
        layer.cornerRadius = self.frame.size.height / 2
        clipsToBounds = true
    }
    
    func load(userId: String) {
        let url = URL(string: "http://localhost/MyFriends/uploads/\(userId).jpg")
            DispatchQueue.global().async { [weak self] in
                if let data = try? Data(contentsOf: url!) {
                    if let image = UIImage(data: data) {
                        DispatchQueue.main.async {
                            self?.image = image
                        }
                    }
                }
                else {
                    DispatchQueue.main.async {
                        self?.image = UIImage(named: "7047744")
                    }
                    
                }
            }
        }
    
}
