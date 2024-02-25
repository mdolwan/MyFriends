//
//  SettingViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 09/05/2022.
//
import UIKit
import Alamofire

class SettingViewController: UIViewController{
    
    @IBOutlet weak var sideMenuBtn: UIBarButtonItem!
    let userId : String = UserDefaults.standard.string(forKey: "id")!
    var repository : RequestService = RequestService()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        UINavigationBar.appearance().backgroundColor = UIColor.white
        // Menu Button Tint Color
        navigationController?.navigationBar.tintColor = .white
        sideMenuBtn.target = revealViewController()
        sideMenuBtn.action = #selector(revealViewController()?.revealSideMenu)
        sideMenuBtn.tintColor = .white
        // End Setting Menu Button Bar
    }
}




