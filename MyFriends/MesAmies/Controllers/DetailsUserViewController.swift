//
//  DetailsUserViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 22/11/2022.
//

import UIKit
import Alamofire

class DetailsUserViewController: UIViewController {
    
    @IBOutlet weak var goBack: UIBarButtonItem!
    @IBOutlet weak var sideMenuBtn: UIBarButtonItem!
    @IBOutlet weak var friendButton: UIButton!
    @IBOutlet weak var userBanner: UIImageView!
    @IBOutlet weak var profilePhoto: UIImageView!
    @IBOutlet weak var goToMessanger: UIButton!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var userBannerButton: UIButton!
    @IBOutlet weak var profilePhotoButton: UIButton!
    var fadingLabel = UILabel()
    var action = String()
    var anyPhoto : Int?
    var friendId : Int? = nil
    var friendName = String()
    var status : String?
    let userId : String = UserDefaults.standard.string(forKey: "id")!
    var repository : RequestService = RequestService()
    override func viewDidLoad() {
        super.viewDidLoad()
        goBack.tintColor = .white
        // Menu Button Tint Color
        navigationController?.navigationBar.tintColor = .white
        sideMenuBtn.target = revealViewController()
        sideMenuBtn.action = #selector(revealViewController()?.revealSideMenu)
        sideMenuBtn.tintColor = .white
        // End Setting Menu Button Bar
        setFavorite("toKnow")
        labelFadiIn()
        settingController()
        profilePhoto.makeRounded(3)
        userBanner.load(userId: String(friendId!), true)
        profilePhoto.load(userId: String(friendId!), false)
        }
    
    @IBAction func addDeleteFriend(_ sender: UIButton) {
        sender.titleLabel?.text == "Del Friend" ? setFavorite("delete"):setFavorite("add")
    }
    @IBAction func uploadImage(_ sender: UIButton) {
        self.anyPhoto = sender.tag
        openAlert()
    }
    // Go to Messanger
    @IBAction func goToMessanger(_ sender: Any) {
        let goToMessenger = storyboard?.instantiateViewController(withIdentifier: "MessengerVC") as! MessengerViewController
        goToMessenger.friendName = self.friendName
        goToMessenger.friendId = friendId!
        self.navigationController?.pushViewController(goToMessenger, animated: true)
    }
    
    @IBAction func backToPrimary(_ sender: UIBarButtonItem) {
//        let goTodetails = storyboard?.instantiateViewController(withIdentifier: "_primaryVC") as! PrimaryViewController
//        self.navigationController?.pushViewController(goTodetails, animated: true)
        _ = navigationController?.popViewController(animated: true)
    }
}

extension DetailsUserViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate{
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
        let api = "uploadPhoto.php"
        let multipartFormData = MultipartFormData()
        if let imageSelected = info[.editedImage] as? UIImage {
            if anyPhoto == 1 {
                profilePhoto.image = imageSelected // here
                let imageData = self.profilePhoto.image!.jpegData(compressionQuality: 0.1) // here
                multipartFormData.append(imageData!, withName: "fileToUpload", fileName: "\(self.userId).jpg", mimeType: "image/jpg") // here
            }
            else if anyPhoto == 2 {
                userBanner.image = imageSelected // here
                let imageData = self.userBanner.image!.jpegData(compressionQuality: 0.1) // here
                multipartFormData.append(imageData!, withName: "fileToUpload", fileName: "_\(self.userId).jpg", mimeType: "image/jpg") // here
            }
            
            multipartFormData.append(Data(String(self.userId).utf8), withName: "userId")
            repository.uploadImageProfile(multipartFromData: multipartFormData, url: api, method: .post) { response in
                switch response
                {
                case .success(let value):
                    if value.status == "OK"{
                        let simpleAlert = Alert.displayAlert(title: value.message, message: "")
                        self.present(simpleAlert, animated: true)}
                    else if value.status == "Error"{
                        let simpleAlertForError = Alert.displayAlert(title: value.message, message: "")
                        self.present(simpleAlertForError, animated: true)
                    }
                case .failure(let error):
                    print(error)
                }
            }
        }
    }
}

extension DetailsUserViewController{
    func settingController(){
        if friendId ==  UserDefaults.standard.integer(forKey: "id"){
            friendButton.isHidden = true
            self.navigationItem.rightBarButtonItem = nil
            addButtonToNavigation()
            DispatchQueue.main.async { [self] in
                self.navigationItem.title = UserDefaults.standard.string(forKey: "pseudo")!
            }
            goToMessanger.isHidden = true
        }else{
            self.navigationItem.title = friendName
            userBannerButton.isHidden = true
            profilePhotoButton.isHidden = true
        }
    }
}

extension DetailsUserViewController{
    func setFavorite(_ action: String){
        if friendId == nil {
            friendId = UserDefaults.standard.integer(forKey: "id")
        }
        let api = "favorite.php"
        let parameters: Parameters = [
            "myId": UserDefaults.standard.integer(forKey: "id"),
            "hisId": self.friendId! as Any,
            "wanted": action
        ]
        repository.getTheFavorite(url: api, method: .post, parameters: parameters, callback: { response in
            switch response{
            case .success(let getStatus):
                let status = getStatus.first?.result
                self.status = status
                if ((status == "added") || (status == "yes")){
                    self.friendButton.setTitle("Del Friend", for: .normal)
                    if (status == "added"){
                        self.fadeMessage(message: "Added as Friend")}
                }
                else if ((status == "deleted") || (status == "no")){
                    self.friendButton.setTitle("Add Friend", for: .normal)
                    if (status == "deleted"){
                        self.fadeMessage(message: "Deleted as Friend")}
                }
            case .failure(let error):
                print(error)
            }
        })
    }
    
    // Fading Label
    func labelFadiIn(){
            fadingLabel.text = ""
            view.addSubview(fadingLabel)
            fadingLabel.isHidden = true
            fadingLabel.translatesAutoresizingMaskIntoConstraints = false
            fadingLabel.widthAnchor.constraint  (equalTo: self.view.widthAnchor, multiplier:0.5).isActive = true
            fadingLabel.heightAnchor.constraint (equalToConstant: 80                           ).isActive = true
            fadingLabel.centerXAnchor.constraint(equalTo: self.view.centerXAnchor,  constant: 0).isActive = true
            fadingLabel.centerYAnchor.constraint(equalTo: self.view.centerYAnchor, constant: self.view.frame.height/2 - 90 ).isActive = true
    }
    
    func fadeMessage(message: String) {
        fadingLabel.text          = message
        fadingLabel.alpha         = 1.0
        fadingLabel.isHidden      = false
        fadingLabel.textAlignment = .center
        fadingLabel.backgroundColor     = UIColor.gray
        fadingLabel.layer.borderColor = UIColor.darkGray.cgColor
        fadingLabel.layer.borderWidth  = 2
        fadingLabel.layer.cornerRadius  = 5
        fadingLabel.layer.masksToBounds = true
        UIView.animate(withDuration: 4.0, animations: { () -> Void in self.fadingLabel.alpha = 0.0
        })
    }
}

extension DetailsUserViewController {
    func addButtonToNavigation(){
        let add = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTapped))
        add.tintColor = .white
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
