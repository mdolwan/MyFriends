//
//  SettingViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 09/05/2022.
//
import UIKit
import Alamofire

class SettingViewController: UIViewController{
    
    let userId : String = UserDefaults.standard.string(forKey: "id")!
    var repository : RequestService = RequestService()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addButtonToNavigation()
        UINavigationBar.appearance().backgroundColor = UIColor.systemYellow
    }
    
    @IBAction func goBack(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
}

extension SettingViewController{
    // MARK: - Doing Sign Out Of The Recent Account
    @IBAction func signOutButton(_ sender: UIButton) {
        let alertWithCompletionAndCancel = Alert.displayAlert(title: "", message: "You will SignOut", cancelButton: true) {
//            RequestService.gettenStudent.removeAll()
//            RequestService.gettenStudentId.removeAll()
            RequestService.gettenSchoolId.removeAll()
            RequestService.gettenCity.removeAll()
            RequestService.gettenLevel.removeAll()
            RequestService.gettenSchool.removeAll()
            UserDefaults.standard.set(false, forKey: "username")
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let loginNavController = storyboard.instantiateViewController(identifier: "LoginNavigationController")
            (UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate)?.changeRootViewController(loginNavController)
        }
        present(alertWithCompletionAndCancel, animated: true)
    }
}
extension SettingViewController {
    func addButtonToNavigation(){
        let add = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTapped))
        navigationItem.rightBarButtonItems = [add]
        if UserDefaults.standard.integer(forKey: "NoSchool") > 5 {
            self.navigationItem.rightBarButtonItem!.isEnabled = false
        }
    }
    
    @objc func addTapped(){
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        let settingVC = storyBoard.instantiateViewController(withIdentifier: "addschools") as! AddSchoolsViewController
        settingVC.modalPresentationStyle = .overFullScreen
        self.present(settingVC, animated: true)
    }
}



