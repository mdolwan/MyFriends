//
//  SettingViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 09/05/2022.
//
import UIKit
import Alamofire

class SettingViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource, UITextFieldDelegate {
    
    var repository : RequestService = RequestService()
    var city: String?
    var name: String?
    var level =  [String]()
    let pickerSchool = UIPickerView()
    var lastPressedTextField: UITextField?
    var currentIndex = 0
    let toolBar = UIToolbar(frame:CGRect(x:0, y:0, width:100, height:100))
    let userId : String = UserDefaults.standard.string(forKey: "id")!
    let Image = UIImage()
    var api = "index.php"
    
    @IBOutlet weak var cityTextField: UITextField!
    @IBOutlet weak var levelSchoolTextField: UITextField!
    @IBOutlet weak var schoolTextField: UITextField!
    @IBOutlet weak var imageProfile: UIImageView!
    @IBOutlet weak var mainStack: UIStackView!
    @IBOutlet weak var stackCity: UIStackView!
    @IBOutlet weak var stackLevel: UIStackView!
    @IBOutlet weak var stackSchool: UIStackView!
    
    var myActivityIndicator: UIActivityIndicatorView! = UIActivityIndicatorView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        imageProfile.makeRounded()
        stackCity.layer.borderColor = UIColor.darkGray.cgColor
        stackCity.layer.borderWidth = 3.0
        stackLevel.layer.borderColor = UIColor.darkGray.cgColor
        stackLevel.layer.borderWidth = 3.0
        stackSchool.layer.borderColor = UIColor.darkGray.cgColor
        stackSchool.layer.borderWidth = 3.0
        
        pickerSchool.delegate = self
        pickerSchool.dataSource = self
        cityTextField.delegate = self
        levelSchoolTextField.delegate = self
        schoolTextField.delegate = self
        cityTextField.inputView = pickerSchool
        levelSchoolTextField.inputView = pickerSchool
        schoolTextField.inputView = pickerSchool
        cityTextField.tintColor = .clear
        levelSchoolTextField.tintColor = .clear
        schoolTextField.tintColor = .clear
        imageProfile.load(userId: userId)
        cityTextField.placeholder = String(UserDefaults.standard.integer(forKey: "id")) + "  " + cityTextField.placeholder!
        
        setLevelArrayAfterAdditionASchool()
        createActivityIndicator()
        
        // MARK: - Get All Cities available
        let parameters : Parameters = [: // This Query don't need to Parameters, becuase it is SELECT * FROM TABLE
        ]
        repository.schoolSelect(url: api, method: .post, parameters: parameters) { dataResponse in
            switch dataResponse {
            case .success(let cities):
                let city = cities.count
                for i in 0...city-1{
                    RequestService.gettenCity.append(cities[i].city!)
                }
            case .failure(let error):
                print(error)
            }
        }
        self.hideActivityIndicator()
        
        // MARK: - Add BarButton To PickerView
        toolBar.sizeToFit()
        let buttonDone = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(closePicker))
        toolBar.setItems([buttonDone], animated: true)
    }
    

    
    // MARK: - For Hide PickerView
    @objc func closePicker(){
        if lastPressedTextField == cityTextField {
            cityTextField.text = RequestService.gettenCity[currentIndex]
        } else if lastPressedTextField == levelSchoolTextField {
            levelSchoolTextField.text = level[currentIndex]
            createActivityIndicator()
            let newParameters : Parameters = [
                "city": cityTextField.text!,
                "level" : levelSchoolTextField.text!
            ]
            api = "getschools.php"
            RequestService.gettenSchool.removeAll()
            RequestService.gettenSchoolId.removeAll()
            repository.schoolSelect(url: api, method: .post, parameters: newParameters) { dataResponse in
                switch dataResponse {
                case .success(let schools):
                    let school = schools.count
                    for i in 0...school-1{
                        RequestService.gettenSchool.append(schools[i].name!)
                        RequestService.gettenSchoolId.append(Int(schools[i].id!)!)
                    }
                case .failure(let error):
                    print(error)
                }
            }
        }else if lastPressedTextField == schoolTextField {
            schoolTextField?.text = RequestService.gettenSchool[currentIndex]
        }
        self.hideActivityIndicator()
        view.endEditing(true)
    }
    
    @IBAction func goBack(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func textFieldDidBeginEditing(_ sender: UITextField) {
        lastPressedTextField = sender
        lastPressedTextField?.inputAccessoryView = toolBar
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        view.endEditing(true)
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        currentIndex = row
        if lastPressedTextField == cityTextField {
            return RequestService.gettenCity[currentIndex]
        } else if lastPressedTextField == levelSchoolTextField {
            
            return  level[currentIndex]
        } else if lastPressedTextField == schoolTextField {
            
            return  RequestService.gettenSchool[currentIndex]
        }
        return ""
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if lastPressedTextField == cityTextField {
            levelSchoolTextField.isEnabled = true
            return RequestService.gettenCity.count
        } else if lastPressedTextField == levelSchoolTextField {
            schoolTextField.isEnabled = true
            return   level.count
        } else if lastPressedTextField == schoolTextField {
            return  RequestService.gettenSchool.count
        }
        return 0
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        currentIndex = row
        if lastPressedTextField == cityTextField {
            self.cityTextField.text = RequestService.gettenCity[row]
            levelSchoolTextField.isEnabled = true
        }
        else if lastPressedTextField == levelSchoolTextField {
            self.levelSchoolTextField?.text = level[row]
            schoolTextField.isEnabled = true
        }
        else  {
            self.schoolTextField.text = RequestService.gettenSchool[row]
        }
        lastPressedTextField?.inputAccessoryView = toolBar
    }
    // MARK: - Save The Recent School
    @IBAction func saveAddSchoolButtonPressed(_ sender: UIButton) {
        
        // Add UIAlertController
        let alertWithCompletionAndCancel = Alert.displayAlert(title: "Attention", message: "You will add new \(level[0]) school", cancelButton: true) {
            // let userId : String = UserDefaults.standard.string(forKey: "id")!
            let schoolNameId = String(Int(RequestService.gettenSchool.firstIndex(where: {$0 == self.schoolTextField.text})!))
            let schoolId = RequestService.gettenSchoolId[Int(schoolNameId)!]
            let level = self.levelSchoolTextField.text!
            // MARK: - Add New School
            let parameters : Parameters = [ "userId" : self.userId as Any,
                                            "level": level,
                                            "schoolId": schoolId as Any
            ]
            let api = "addSchool.php"
            self.repository.addNewSchool(url: api, method: .post, parameters: parameters) { dataResponse in
                switch dataResponse{
                case .success(let isSuccess):
                    if isSuccess.error == false {
                        print(isSuccess.message)
                    }
                    else if isSuccess.error == true {
                        print(isSuccess.message)
                        return }
                case .failure(let error):
                    print(error)
                    return
                }
            }
            let simpleAlert = Alert.displayAlert(title: "Saved", message: "You Added New School Successfuly")
            self.present(simpleAlert, animated: true){
                self.cityTextField.text = ""
                self.levelSchoolTextField.text = ""
                self.schoolTextField.text = ""
                RequestService.gettenSchool.removeAll()
                RequestService.gettenSchoolId.removeAll()
                self.setLevelArrayAfterAdditionASchool()
                
            }
        }
        present(alertWithCompletionAndCancel, animated: true)
        
    }
    
    @IBAction func uploadImage(_ sender: UIButton) {
        openAlert()
    }
    
}

extension SettingViewController{
    // MARK: - Doing Sign Out Of The Recent Account
    @IBAction func signOutButton(_ sender: UIButton) {
        let alertWithCompletionAndCancel = Alert.displayAlert(title: "", message: "You will SignOut", cancelButton: true) {
            RequestService.gettenStudent.removeAll()
            RequestService.gettenStudentId.removeAll()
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
    
    // MARK: - Termine The processer Of Filling Level Array
    func setLevelArrayAfterAdditionASchool() {
        // fillLevelArray(for: UserDefaults.standard.integer(forKey: "id"))
        fillLevelArray(for: UserDefaults.standard.integer(forKey: "id")) { levels in
            let level = levels.count
            for i in 0...level-1{
                if levels[i].level != "null" {
                    RequestService.gettenLevel.append(levels[i].level)
                }
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: { [self] in
            level = RequestService.gettenLevel
            level = initialLevelArrayFinal()
            if level.count == 0{
                mainStack.isHidden = true
            }
        })
    }
    
    // MARK: - Get All Levels For This User
    func fillLevelArray(for userId : Int, completion: @escaping ((Level)->()) ) {
        let parameters : Parameters = [ "userId" : userId ]
        let api = "countLevel.php"
        repository.countLevel(url: api, method: .post, parameters: parameters) { dataResponse in
            switch dataResponse{
            case .success(let levels):
                //                let level = levels.count
                //                for i in 0...level-1{
                //                    if levels[i].level != "null" {
                //                        RequestService.gettenLevel.append(levels[i].level)
                //                    }
                //                }
                completion(levels)
            case .failure(let error):
                print(error)
            }
        }
    }
    
    // MARK: - Initiate The RequestService.gettenLevel Array For This user
    func initialLevelArrayFinal()->[String]{
        var fixedLevelArray = ["Primary","Secondary","Lyceum"] //array1
        if RequestService.gettenLevel.count>0{
            for i in 0...RequestService.gettenLevel.count-1{
                if (  fixedLevelArray.contains(RequestService.gettenLevel[i])){
                    fixedLevelArray.remove(at:fixedLevelArray.firstIndex(of: RequestService.gettenLevel[i])! )
                }
            }
        }
        return fixedLevelArray
    }
}

extension SettingViewController{
    // MARK: - Hide The Keyboard
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        false
    }
    
    // MARK: - Display UIActivityIndiatorView
    func createActivityIndicator(){
        myActivityIndicator.center = self.view.center
        myActivityIndicator.hidesWhenStopped = true
        myActivityIndicator.style = .large
        myActivityIndicator.color = .black
        self.view.addSubview(myActivityIndicator)
        myActivityIndicator.startAnimating()
        self.view.isUserInteractionEnabled = false
    }
    
    // MARK: - Hide UIActivityIndicator
    func hideActivityIndicator() {
        myActivityIndicator.stopAnimating()
        self.view.isUserInteractionEnabled = true
    }
}

extension SettingViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    func openAlert(){
        let image = UIImagePickerController()
        image.delegate = self
        // Alert to ask user camera or librairie
        let alert = UIAlertController(title: "Source des photos", message: "Choisissez une source", preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Galerie de photos", style: .default, handler: { (action:UIAlertAction) in
            image.sourceType = .photoLibrary
            image.allowsEditing = true
            self.present(image, animated: true)}))
        
        // If the camera isn't available, no need to showing this option
        if UIImagePickerController.isSourceTypeAvailable(.camera){
            alert.addAction(UIAlertAction(title: "Caméra", style: .default, handler: { (action:UIAlertAction) in
                image.sourceType = .camera
                image.allowsEditing = true
                self.present(image, animated: true)}))
        }
        alert.addAction(UIAlertAction(title: "Annuler", style: .cancel, handler: nil))
        self.present(alert, animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true)
        if let imageSelected = info[.editedImage] as? UIImage {
            imageProfile.image = imageSelected
            let imageData = self.imageProfile.image!.jpegData(compressionQuality: 0.1)
            //let api = "http://localhost/MyFriends/uploadPhoto.php"
            let api = "uploadPhoto.php"
            let multipartFormData = MultipartFormData()
            multipartFormData.append(imageData!, withName: "fileToUpload", fileName: "\(self.userId).jpg", mimeType: "image/jpg")
            multipartFormData.append(Data(String(self.userId).utf8), withName: "userId")
            repository.uploadImageProfile(multipartFromData: multipartFormData, url: api, method: .post) { response in
                switch response
                {
                case .success(let value):
                    if value.status == "OK"{
                    let simpleAlert = Alert.displayAlert(title: "Your Photo Updated", message: "")
                        self.present(simpleAlert, animated: true)}
                    else if value.status == "Error"{
                        let simpleAlertForError = Alert.displayAlert(title: "An error take place, try another time.", message: "")
                        self.present(simpleAlertForError, animated: true)
                    }
                case .failure(let error):
                    print(error)
                }
            }
        }
    }
    
}
