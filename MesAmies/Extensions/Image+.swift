//
//  Image+.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 03/10/2022.
//

import Foundation
import UIKit

extension UIImageView {
    
    func makeRounded(_ border : Int) {
        
        layer.borderWidth = CGFloat(border)
        //layer.masksToBounds = false
        
        layer.borderColor = UIColor.white.cgColor
        layer.cornerRadius = self.frame.size.width / 2
        clipsToBounds = true
    }
    
    func load(userId: String, _ profile: Bool) {
        var url : URL?
        if profile {   url = URL(string: "http://localhost/MyFriends/uploads/_\(userId).jpg")
        }
        else {   url = URL(string: "http://localhost/MyFriends/uploads/\(userId).jpg")}
      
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
    
    func blur() {

        let darkBlur = UIBlurEffect(style: UIBlurEffect.Style.regular)
        let blurView = UIVisualEffectView(effect: darkBlur)
        blurView.frame = self.bounds
        blurView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
       self.addSubview(blurView)
    }
}

extension UIImage {
    
    func blur(_ radius: Double) -> UIImage? {
        if let img = CIImage(image: self) {
            return UIImage(ciImage: img.applyingGaussianBlur(sigma: radius))
        }
        return nil
    }
    
    func addBlurTo() -> UIImage? {
        guard let ciImg = CIImage(image: self) else { return nil }
        let blur = CIFilter(name: "CIGaussianBlur")
        blur?.setValue(ciImg, forKey: kCIInputImageKey)
        blur?.setValue(5.0, forKey: kCIInputRadiusKey)
        if let outputImg = blur?.outputImage {
            return UIImage(ciImage: outputImg)
        }
        return nil
    }
}
class RoundButton: UIButton {
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
    }
}
