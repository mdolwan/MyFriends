//
//  SearchViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 24/07/2023.
//

import UIKit
import Alamofire

protocol getData {
    func getDataNameLevel( Name: String,  year: String)
}

class SearchViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource, UITextFieldDelegate {
    
    @IBOutlet weak var viewSearch: UIView!
    @IBOutlet weak var yearsSearched: UITextField!
    @IBOutlet weak var nameSearched: UITextField!
    
    var yearPickerView = UIPickerView()
    var delegate: getData!
    var repository : RequestService = RequestService()
    var lastPressedTextField: UITextField?
    var year =  ""
    var name = ""
    let api = "getYears.php"
    var page : Int = 0
    var level = String()
    let toolBar = UIToolbar(frame:CGRect(x:0, y:0, width:100, height:100))
    var currentIndex = 0
    override func viewDidLoad() {
        super.viewDidLoad()
        viewSearch.backgroundColor = #colorLiteral(red: 0.9998392463, green: 0.1795342863, blue: 0.3342918754, alpha: 1)
        viewSearch.layer.cornerRadius = 35
        viewSearch.layer.masksToBounds = true
        yearPickerView.delegate = self
        yearPickerView.dataSource = self
        yearsSearched.delegate = self
        yearsSearched.inputView = yearPickerView

        let parameters: Parameters = [
            "userId": UserDefaults.standard.integer(forKey: "id"),
            "level": level
        ]
        RequestService.getYears.removeAll()
        repository.getAllYears(url: api, method: .post, parameters: parameters) { result in
            switch result{
            case .success(let getyear):
                for i in 0...getyear.count-1 {
                    RequestService.getYears.append(getyear[i].year)
                }
            case .failure(let error):
                print(error)
            }
        }
        // MARK: - Add BarButton To PickerView
        toolBar.sizeToFit()
        let buttonDone = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(closePicker))
        toolBar.setItems([buttonDone], animated: true)
    }
    @objc func closePicker(){
       if lastPressedTextField == yearsSearched {
            yearsSearched.text = RequestService.getYears[currentIndex] }
        view.endEditing(true)
    }
    
    @IBAction  func textFieldDidBeginEditing(_ sender: UITextField) {
        lastPressedTextField = sender
        lastPressedTextField?.inputAccessoryView = toolBar
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        false
    }
    @IBAction func getDataSend(_ sender: Any) {
        delegate.getDataNameLevel(Name: nameSearched.text!, year: yearsSearched.text!)
            dismiss(animated: true, completion: nil)
    }
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        view.endEditing(true)
    }
    @IBAction func dismiss(_ sender: UIButton) {
        dismiss(animated:true)
    }
    
    func getDataNameLevel(Name: String, Level: String){
        name  = nameSearched.text!
        year = yearsSearched.text!
    }

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if lastPressedTextField == yearsSearched {
            return RequestService.getYears.count}
        return 0
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        currentIndex = row
        if lastPressedTextField == yearsSearched {
            return RequestService.getYears[currentIndex]}
        return ""
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        currentIndex = row
        if lastPressedTextField == yearsSearched {
            self.yearsSearched.text = RequestService.getYears[currentIndex]
        }
        lastPressedTextField?.inputAccessoryView = toolBar
    }
}
