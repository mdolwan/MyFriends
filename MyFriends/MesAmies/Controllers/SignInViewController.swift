//
//  ViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 29/04/2022.
//

import UIKit
import Alamofire

class SignInViewController: UIViewController, UITextFieldDelegate {
    
    var repository : RequestService = RequestService()
    var isSignIn = true
    let toggleButton = UIButton(type: .custom)
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var confirmTextField: UITextField!
    @IBOutlet weak var passWordTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var resetEmailBtn: UIButton!
    @IBOutlet weak var signInUpBtn: UIButton!
    @IBOutlet weak var changeModeSign: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
       // emailTextField.delegate = self
       // passWordTextField.delegate = self
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        setEyeButton()
    }
    func setEyeButton() {
       
        toggleButton.setImage(UIImage(named: "eye_closed.png"), for: .normal)
        toggleButton.setImage(UIImage(named: "eye_open.png"), for: .selected)
            
            toggleButton.translatesAutoresizingMaskIntoConstraints = false
            passWordTextField.addSubview(toggleButton)
            
            // Add constraints to position the button inside the text field
            NSLayoutConstraint.activate([
                toggleButton.trailingAnchor.constraint(equalTo: passWordTextField.trailingAnchor, constant: -5),
                toggleButton.centerYAnchor.constraint(equalTo: passWordTextField.centerYAnchor),
                toggleButton.widthAnchor.constraint(equalToConstant: 30),
                toggleButton.heightAnchor.constraint(equalToConstant: 25)
                //toggleButton.heightAnchor.constraint(equalTo: passWordTextField.heightAnchor)
                
            ])
            
            toggleButton.contentMode = .scaleAspectFit
            toggleButton.addTarget(self, action: #selector(togglePasswordVisibility(_:)), for: .touchUpInside)

    }
    @objc func togglePasswordVisibility(_ sender: UIButton) {
            // Toggle the isSecureTextEntry property of the passwordTextField
            passWordTextField.isSecureTextEntry.toggle()
            // Change the button title accordingly
            toggleButton.isSelected = !toggleButton.isSelected
        }
    
    @IBAction func pressedButton(_ sender: Any) {
        
        let email = isValidEmail(testStr: emailTextField.text!)
        if email == false {
            showSimpleAlert(withTitle: "error", andDescription: "Enter Valid Password, Please!")
            return
        }
        if isSignIn == false {
            if passWordTextField.text != confirmTextField.text {
                showSimpleAlert(withTitle: "Error", andDescription: "Verify Your Password, Please!")
                return
            }
        }
       
            if isSignIn  {
                guard
                    let useremail = emailTextField.text,
                    let password  = passWordTextField.text
                else { return }
                
                let parameters: Parameters = [
                    "useremail": useremail,
                    "password": password
                ]
                let api = "Authentication.php"
                
                repository.signInRequest(url: api, method: .post, parameters: parameters, callback: { [self] dataReponse in
                    
                    switch dataReponse{
                    case .success(let isSuccess):
                        if isSuccess.error == false {
                            let userId = String(isSuccess.userid)
                            let userName = isSuccess.username
                            let noschool = Int(isSuccess.noschool)
                            UserDefaults.standard.set("\(userId)", forKey: "id")
                            UserDefaults.standard.set(true, forKey: "username")
                            UserDefaults.standard.set("\(userName)", forKey: "pseudo")
                            UserDefaults.standard.set(noschool, forKey: "NoSchool")
                            self.goToMainViewController()}
                        else if isSuccess.error == true {
                            showSimpleAlert(withTitle: "Error Happen", andDescription: "Try with other information")
                            return
                        }
                    case .failure(_):
                        return
                    }
                })
            } else {
                guard
                    let useremail = emailTextField.text,
                    let password = passWordTextField.text,
                    let username = nameTextField.text
                else { return }
                
                let parameters: Parameters = [
                    "username":username,
                    "useremail": useremail,
                    "password": password
                ]
                let api = "signup.php"
                repository.signUpRequest(url: api, method: .post, parameters: parameters) { dataResponse in
                    switch dataResponse{
                    case .success(let isSuccess):
                        if isSuccess.error == false {
                            self.showSimpleAlert(withTitle: "congratulations", andDescription: "You are signed up, Sign in now")
                            self.changeSignMode()
                        }
                        else if isSuccess.error == true {
                            self.showSimpleAlert(withTitle : "Unfortunately", andDescription : "Try to use other informations")
                            return }
                    case .failure(_):
                        self.showSimpleAlert(withTitle : "Unfortunately", andDescription : "An Error is done")
                        return
                    }
                }
            } // End signUp
       
    }
    
    
    @IBAction func changeModeSign(_ sender: UIButton) {
        changeSignMode()
    }
}

extension SignInViewController {
    func isSighned ()-> Bool{
        return UserDefaults.standard.integer(forKey: "id") > 0
    }
    
    func goToMainViewController() {
      
        if isSighned(){
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let mainTabBarController = storyboard.instantiateViewController(identifier: "MainVC")
            (UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate)?.changeRootViewController(mainTabBarController)
        } else {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let loginNavController = storyboard.instantiateViewController(identifier: "LoginNavigationController")
            (UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate)?.changeRootViewController(loginNavController)
        }
    }
    
    func showSimpleAlert(withTitle title: String, andDescription description: String) {
        let alert = UIAlertController(title: title, message: description, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: "Ok", style: UIAlertAction.Style.default, handler: nil))
        self.present(alert, animated: true, completion: nil)
    }
    
    
    func changeSignMode(){
        if isSignIn  {
            nameTextField.isHidden = false
            confirmTextField.isHidden = false
            resetEmailBtn.isHidden = true
            changeModeSign.setTitle("Do You Have Account? SignIn", for: .normal)
            signInUpBtn.setTitle("SignUp", for: .normal)
            signInUpBtn.titleLabel?.font = UIFont(name: "GillSans-Italic", size: 330)
            isSignIn = false
        } else {
            nameTextField.isHidden = true
            confirmTextField.isHidden = true
            resetEmailBtn.isHidden = false
            changeModeSign.setTitle("Haven't Account? SignUp", for: .normal)
            resetEmailBtn.isHidden = false
            signInUpBtn.setTitle("SignIn", for: .normal)
            signInUpBtn.titleLabel?.font = UIFont(name: "GillSans-Italic", size: 330)
            isSignIn = true
        }
    }
    
    func isValidEmail(testStr:String) -> Bool {
            let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
            let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
            return emailTest.evaluate(with: testStr)
        }
}


