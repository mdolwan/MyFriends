//
//  MenuViewConroller.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 30/05/2022.
//

import UIKit
import Network
import Alamofire

class MenuViewConroller: UIViewController {
    var repository : RequestService = RequestService()
    @IBOutlet weak var backGround: UIImageView!
   // let userId : String = UserDefaults.standard.string(forKey: "id")!
    let monitor = NWPathMonitor(requiredInterfaceType: .wifi)
    let queue = DispatchQueue(label: "InternetConnectionMonitor")
    let myView = UIView(frame: CGRect(x: 50, y: 50, width: UIScreen.main.bounds.size.width - 100, height: UIScreen.main.bounds.size.height - 100))
    let image = UIImageView(image: UIImage(named: "offline"))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        backGround.alpha = 0.5
        backGround.blur()
        myView.backgroundColor = .gray.withAlphaComponent(0.9)
        image.center.x = myView.center.x - 50
        image.center.y = myView.center.y - 50
        myView.layer.cornerRadius = 50
        myView.addSubview(image)
//        monitor.pathUpdateHandler = { pathUpdateHandler in
//            if pathUpdateHandler.status == .unsatisfied {
//                        print("Internet connection is on.")
//                        DispatchQueue.main.async {
//                            self.view.addSubview(self.myView)
//                        }
//                    } else {
//                        print("There's no internet connection.")
//                        DispatchQueue.main.async {
//                            self.myView.removeFromSuperview()
//                        }
//                    }
//                }
//        monitor.start(queue: queue)
        print(UserDefaults.standard.integer(forKey: "NoSchool"), "NoSchoolMenu")
    }
    
  
    @IBAction func goToSetting(_ sender: UIButton) {
        let goTodetails = storyboard?.instantiateViewController(withIdentifier: "FavoriteVC") as! FavoriteViewController

        self.navigationController?.pushViewController(goTodetails, animated: true)
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
            if let navVC = segue.destination as? UINavigationController{
            if let displayVC = navVC.viewControllers[0] as? PrimaryViewController{
                
                if segue.identifier == "P"{
                    displayVC.level = "إبتدائي"
                }else if segue.identifier == "S"{
                    displayVC.level = "إعدادي"
                }
                else if segue.identifier == "L"{
                    displayVC.level = "ثانوي"
                }
            }
        }
    }
}
