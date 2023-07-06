//
//  AddSchoolsViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 01/11/2022.
//

import UIKit
import Alamofire

class AddSchoolsViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource, UITextFieldDelegate {
    
    
    var repository : RequestService = RequestService()
    var city: String?
    var cityId: Int?
    var streetId : Int?
    var lastNoOfSchool: String?
    var isUpdated : Bool = false
    var name: String?
    var schoolId : Int?
    var level =  [String]()
    var pickerSchool = UIPickerView()
    var lastPressedTextField: UITextField?
    var currentIndex = 0
    let toolBar = UIToolbar(frame:CGRect(x:0, y:0, width:100, height:100))
    let userId : String = UserDefaults.standard.string(forKey: "id")!
    let Image = UIImage()
    var api = "getCity.php"
    var years = [Int]()
    var year = 0
    var myActivityIndicator: UIActivityIndicatorView! = UIActivityIndicatorView()
    
    @IBOutlet weak var streetTextField: UITextField!
    @IBOutlet weak var cityTextField: UITextField!
    @IBOutlet weak var levelSchoolTextField: UITextField!
    @IBOutlet weak var schoolTextField: UITextField!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var mainStack: UIStackView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getNoOfSchool()
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Back", style: .done, target: self, action: #selector(addTapped))
        //let black = UIColor.black // 1.0 alpha
        self.view.backgroundColor = UIColor.black.withAlphaComponent(0.0) // 0.5 alpha
        //customizing the dialog box view
        mainView.layer.cornerRadius = 6.0
        mainView.layer.borderWidth = 5
        mainView.layer.borderColor = UIColor.black.cgColor
        years = createYears()
        pickerSchool.tag = 1
        pickerSchool.delegate = self
        pickerSchool.dataSource = self
        cityTextField.delegate = self
        streetTextField.delegate = self
        levelSchoolTextField.delegate = self
        schoolTextField.delegate = self
        cityTextField.inputView = pickerSchool
        streetTextField.inputView = pickerSchool
        levelSchoolTextField.inputView = pickerSchool
        schoolTextField.inputView = pickerSchool
        cityTextField.tintColor = .clear
        levelSchoolTextField.tintColor = .clear
        schoolTextField.tintColor = .clear
        cityTextField.placeholder = String(UserDefaults.standard.integer(forKey: "id")) + "  " + cityTextField.placeholder!
        createActivityIndicator()
        
        // MARK: - Get All Cities available
        let parameters : Parameters = [
            : // This Query don't need to Parameters, becuase it is SELECT * FROM TABLE
        ]
       
        repository.getAllCity(url: api, method: .post, parameters: parameters) { dataResponse in
            switch dataResponse {
            case .success(let cities):
                let city = cities.count
                for i in 0...city-1{
                    RequestService.gettenCity.append(cities[i].city)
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
    
    @IBAction func closeAddVC(_ sender: Any) {
        dismiss(animated: true)
    }
    // MARK: - For Hide PickerView
    @objc func closePicker(){
        if lastPressedTextField == cityTextField {
            cityTextField.text = RequestService.gettenCity[currentIndex]
            cityId = currentIndex + 1
            createActivityIndicator()
            let streetParameters : Parameters = [ "city" : self.cityId! as Any ]
            api = "getStreet.php"
            RequestService.gettenStreet.removeAll()
            RequestService.gettenStreetId.removeAll()
            repository.getAllStreets(url: api, method: .post, parameters: streetParameters) { dataResponse in
                switch dataResponse {
                case .success(let streets):
                    let street = streets.count
                    for i in 0...street-1 {
                        RequestService.gettenStreet.append(streets[i].street)
                        RequestService.gettenStreetId.append(Int(streets[i].id)!)
                    }
                case .failure(let error):
                    print(error)
                }
            }
            
        } else if lastPressedTextField == streetTextField{
            streetTextField.text = RequestService.gettenStreet[currentIndex]
            streetId = RequestService.gettenStreetId[currentIndex]
            self.streetId = RequestService.gettenStreetId[currentIndex]
            let levelParameters : Parameters = [
                "street" : String(RequestService.gettenStreetId[currentIndex]  ),
               // "userid": self.userId
            ]
            api = "getLevel.php"
            level.removeAll()
            repository.getLevel(url: api, method: .post, parameters: levelParameters) { dataResponse in
                switch dataResponse {
                case .success(let levels):
                    let level = levels.count
                    for i in 0...level-1{
                        self.level.append(levels[i].level)
                    }
                case .failure(let error):
                    print(error)
                }
            }
        } else if lastPressedTextField == levelSchoolTextField {
            levelSchoolTextField.text = level[currentIndex]
            createActivityIndicator()
            let newParameters : Parameters = [
                "street": self.streetId as Any,
                "level" : levelSchoolTextField.text!,
                //"userid": self.userId
            ]
            api = "getSchools.php"
            RequestService.gettenSchool.removeAll()
            RequestService.gettenSchoolId.removeAll()
            repository.getAllSchools(url: api, method: .post, parameters: newParameters) { dataResponse in
                switch dataResponse {
                case .success(let schools):
                    let school = schools.count
                    for i in 0...school-1{
                        RequestService.gettenSchool.append(schools[i].school)
                        RequestService.gettenSchoolId.append(Int(schools[i].id)!)
                    }
                case .failure(let error):
                    print(error)
                }
            }
            hideActivityIndicator()
        }else if lastPressedTextField == schoolTextField {
            schoolTextField?.text = RequestService.gettenSchool[currentIndex]
            schoolId = RequestService.gettenSchoolId[currentIndex]
        }
        hideActivityIndicator()
        view.endEditing(true)
    }
    
    @IBAction func textFieldDidBeginEditing(_ sender: UITextField) {
        lastPressedTextField = sender
        lastPressedTextField?.inputAccessoryView = toolBar
    }
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        currentIndex = row
        if pickerView.tag == 1{
            if lastPressedTextField == cityTextField {
                return RequestService.gettenCity[currentIndex]
            } else if lastPressedTextField == streetTextField {
                return  RequestService.gettenStreet[currentIndex]
            } else if lastPressedTextField == levelSchoolTextField {
                 return  level[currentIndex]
            } else if lastPressedTextField == schoolTextField {
                 return  RequestService.gettenSchool[currentIndex]
            }
        }  else if  pickerView.tag == 2 {
            return String(years[currentIndex])
        }
        return ""
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView.tag == 1{
            if lastPressedTextField == cityTextField {
                streetTextField.isEnabled = true
                return RequestService.gettenCity.count
            } else if lastPressedTextField == streetTextField {
                levelSchoolTextField?.isEnabled = true
                return  RequestService.gettenStreet.count
           } else if lastPressedTextField == levelSchoolTextField {
                schoolTextField.isEnabled = true
                return   level.count
            } else if lastPressedTextField == schoolTextField {
                return  RequestService.gettenSchool.count
            }
        }  else if pickerView.tag == 2 {
            return years.count
        }
        return 0
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        currentIndex = row
        if pickerView.tag == 1{
            if lastPressedTextField == cityTextField {
                self.cityTextField.text = RequestService.gettenCity[currentIndex]
                streetTextField.isEnabled = true
            }else if lastPressedTextField == streetTextField {
                self.streetTextField?.text = RequestService.gettenStreet[currentIndex]
                levelSchoolTextField.isEnabled = true
            }
            else if lastPressedTextField == levelSchoolTextField {
                self.levelSchoolTextField?.text = level[currentIndex]
                schoolTextField.isEnabled = true
            }
            else if lastPressedTextField == schoolTextField {
                self.schoolTextField.text = RequestService.gettenSchool[currentIndex]
            }
        } else  if pickerView.tag == 2 {
            year = years[currentIndex]
        }
        lastPressedTextField?.inputAccessoryView = toolBar
    }
    
    @objc func addTapped(){
        dismiss(animated: true)
    }
    
    // MARK: - Save The Recent School
    @IBAction func saveAddSchoolButtonPressed(_ sender: UIButton) {
        // Add UIAlertController
        years = createYears()
        let alert = UIAlertController(title: "Add Year", message: "\n\n\n\n\n\n", preferredStyle: .alert)
        let  pickerFrame = UIPickerView(frame: CGRect(x: 5, y: 20, width: 250, height: 140))
        pickerFrame.tag = 2
        alert.view.addSubview(pickerFrame)
        pickerFrame.dataSource = self
        pickerFrame.delegate = self
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { (UIAlertAction) in
            self.year = (self.year == 0) ? 1945 : self.year

            // MARK: - Add New School
            let parameters : Parameters = [ "userId" : self.userId as Any,
                                            "schoolId": self.schoolId as Any,
                                            "year": self.year
            ]
            let api = "addSchool.php"
            self.repository.addNewSchool(url: api, method: .post, parameters: parameters) { dataResponse in
                switch dataResponse{
                case .success(let isSuccess):
                    if isSuccess.error == false {
                        self.isUpdated = true
                        print(isSuccess.message)
                        let Updateparameters : Parameters = [ "userId" : self.userId as Any ]
                       // let api1 = "updateschool.php"
                        let api1 = "addSchool.php"
                        self.repository.getNoOfSchool(url: api1, method: .post, parameters: Updateparameters) { dataResponse in
                            switch dataResponse{
                               case .success(let Updated):
                                let lastNoOfSchool = Updated.noschool
                                UserDefaults.standard.set(lastNoOfSchool, forKey: "NoSchool")
                                print(lastNoOfSchool as Any)
                                case .failure(let error):
                                    print(error)
                                    return
                           }
                        }
                    }
                    else if isSuccess.error == true {
                        print(isSuccess.message)
                        return }
                case .failure(let error):
                    print(error)
                    return
                }
            }
            let simpleAlert = Alert.displayAlert(title: "Saved", message: "You Added New School Successfuly\n You are within \(String(describing: self.lastNoOfSchool)) School.")
            self.present(simpleAlert, animated: true){
                self.cityTextField.text = ""
                self.levelSchoolTextField.text = ""
                self.schoolTextField.text = ""
                self.streetTextField.text = ""
                RequestService.gettenSchool.removeAll()
                RequestService.gettenSchoolId.removeAll()
                self.getNoOfSchool()
            }
        }
                                     ))
        self.present(alert,animated: true, completion: nil )
    }
            
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        view.endEditing(true)
    }
}
extension AddSchoolsViewController{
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

extension AddSchoolsViewController{
    func getNoOfSchool(){
        if UserDefaults.standard.integer(forKey: "NoSchool") > 5 {
           self.mainView.isHidden = true
        }
    }
    func  createYears()->[Int]{
        var tempArray = [Int]()
        for i in 1945...Calendar.current.component(.year, from: Date()){
            tempArray.append(i)
        }
        return tempArray
    }
}
                                     
