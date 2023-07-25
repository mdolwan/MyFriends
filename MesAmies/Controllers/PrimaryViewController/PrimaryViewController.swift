//
//  MaternelleViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 24/05/2022.
//

import UIKit
import Alamofire


class PrimaryViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, getData {
    var repository : RequestService = RequestService()
    let listEmptyLabel = UILabel()
    var page : Int = 0
    var level = String()
    var studentSearched : String = ""
    var year : String = ""
    var name : String = ""
    var userId = UserDefaults.standard.integer(forKey: "id")
    var url : URL?
    let api = "getstudents.php"
  //  var image = UIImage()
    var finalIdArray = [Int]()
    var finalIdNameArray = [String]()
    var finalInfoArray = [String]()
   
    @IBOutlet weak var floatButton: UIButton!
    @IBOutlet weak var primaryTableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationItem.title = level
        UINavigationBar.appearance().backgroundColor = setColor(level) 
        UIBarButtonItem.appearance().tintColor = UIColor.black
        addButtonToNavigation(compte: true, refresh: true, favorite: true)
        createFloatButton()
        // MARK: - Get All Students
        essentialSearch(pagining: false)
        primaryTableView.dataSource = self
        primaryTableView.delegate = self
    }
    func getDataNameLevel(Name: String, year: String) {
        removeAllArray()
        self.studentSearched = Name
        self.year =  year
        essentialSearch(pagining: false)
    }
    

    @objc func playTapped(){
        let goTodetails = storyboard?.instantiateViewController(withIdentifier: "DetailsVC") as! DetailsUserViewController
        goTodetails.friendId = UserDefaults.standard.integer(forKey: "id")
        self.navigationController?.pushViewController(goTodetails, animated: true)
    }
    @IBAction func goBack(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
    // MARK: - Navigation
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return finalIdArray.count
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "cellOfPrimaryStudent", for: indexPath) as? PrimaryStudentTableViewCell else {
            return UITableViewCell()
        }
        let studentName = finalIdNameArray[indexPath.row]
        let studentid =  finalIdArray[indexPath.row]
        let allSchoolsOfStudent = finalInfoArray[indexPath.row]
        cell.configure(with: studentName, and: studentid, schools: allSchoolsOfStudent )
        cell.textLabel?.backgroundColor = .black
        cell.textLabel?.textColor = .white
        cell.selectionStyle = .none
        self.createLabel()
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let goTodetails = storyboard?.instantiateViewController(withIdentifier: "DetailsVC") as! DetailsUserViewController
          goTodetails.friendName = finalIdNameArray[indexPath.row]
          goTodetails.friendId = finalIdArray[indexPath.row]
        self.navigationController?.pushViewController(goTodetails, animated: true)
    }
}

extension PrimaryViewController{
    // MARK: - To indicate that there are no friends
    func createLabel(){
            if finalIdArray.count == 0
        {
            removeAllArray()
            primaryTableView.reloadData()
            listEmptyLabel.frame = CGRect(x: 0, y: 0, width: view.frame.size.width, height: 100)
            listEmptyLabel.text = "There are no Student in your School.\("\n") Add Your School, Please...."
            listEmptyLabel.numberOfLines = 0
            listEmptyLabel.center = self.view.center
            listEmptyLabel.textAlignment = .center
            listEmptyLabel.backgroundColor = UIColor.white
            listEmptyLabel.textColor = UIColor.black
            self.view.addSubview(listEmptyLabel)
        }
        else{
            listEmptyLabel.removeFromSuperview()
        }
    }
    
    // MARK: - Create Footer with ActivityIndicator
    private func createSpinnerFooter() -> UIView {
        
        let footerView = UIView(frame: CGRect (x: 0, y: 0, width: view.frame.size.width, height:100))
        let spinner = UIActivityIndicatorView()
        spinner.center = footerView.center
        spinner.color = UIColor.white
        footerView.addSubview(spinner)
        spinner.startAnimating()
        return footerView
    }
    
    // MARK: - Function for Traite The Pagination
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if repository.isPagination { return }
        let position = scrollView.contentOffset.y
        if primaryTableView.contentSize.height == 0 { return }
        if position > (primaryTableView.contentSize.height - scrollView.frame.size.height) - 100
        {
            self.primaryTableView.tableFooterView = createSpinnerFooter()
            page += 1
            //repository.isPagination = false
            essentialSearch(pagining: true)
        }else{
            return
        }
    }
    
    private func setColor(_ level : String)-> UIColor{
        var color = UIColor.clear
        if level == "إبتدائي" {
            color = UIColor.red
        }else if level == "إعدادي" {
            color = UIColor.orange
        }else if level == "ثانوي"{
            color = UIColor.systemMint
        }
        return color
    }
}

// MARK: - Function for produce an array for initialate tableview
extension PrimaryViewController{
    
    func setGetData(_ userId : Int,_ userName: String ,_ schoolName: String, _ year: Int){
            let Nyear: String = String(year)
            if !finalIdArray.contains(userId){
                finalIdArray.append(userId)
                let index = finalIdArray.firstIndex(of: userId)
                finalIdNameArray.insert(userName, at: index!)
                finalInfoArray.append("-\(schoolName),\(Nyear) \n")
            }else{
                let index = finalIdArray.firstIndex(of: userId)
                let text = finalInfoArray[index!]
                finalInfoArray[index!] = "\(text)-\(schoolName),\(Nyear) \n"
            }
        }
}

extension PrimaryViewController{
    func addButtonToNavigation(compte:Bool, refresh: Bool, favorite: Bool ){
        var navigatorbarButton :[UIBarButtonItem] = [UIBarButtonItem]()
        if compte{
            let compteImage = UIImage(named: "myCompte")!
            let compteButton = UIBarButtonItem(image: compteImage,  style: .plain, target: self, action: #selector(playTapped))
            navigatorbarButton.append(compteButton)
        }
        if refresh{
            let refreshImage = UIImage(named: "refresh")!
            let refreshButton = UIBarButtonItem(image: refreshImage,  style: .plain, target: self, action: #selector(getStudentObjt))
            navigatorbarButton.append(refreshButton)
        }
        if favorite{
            let favoriteImage = UIImage(named: "favorite")!
            let favoriteButton = UIBarButtonItem(image: favoriteImage,  style: .plain, target: self, action: #selector(goToFavorite))
            navigatorbarButton.append(favoriteButton)
        }
        //
        navigationItem.rightBarButtonItems = navigatorbarButton
    }
    @objc func getStudentObjt(){
        studentSearched = ""
        year = ""
        removeAllArray()
        page = 0
        essentialSearch(pagining: false)
    }
    @objc func goToFavorite(){
      
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        let favoriteVC = storyBoard.instantiateViewController(withIdentifier: "FavoriteVC") as! FavoriteViewController
        self.navigationController?.pushViewController(favoriteVC, animated: true)
    }
 
}

extension PrimaryViewController{
    private func createFloatButton(){
        let floatButton = UIButton()
        floatButton.frame = CGRect(x: self.view.frame.width - 80, y: self.view.frame.height - 80, width: 60, height: 60)
        let image = UIImage(named: "search")
        floatButton.setBackgroundImage(image, for:  .normal)
        floatButton.contentMode = .scaleAspectFit
        floatButton.clipsToBounds = true
        floatButton.layer.cornerRadius = 0.5 * floatButton.bounds.size.width
        floatButton.addTarget(self, action: #selector(searchStudet), for: [.touchUpInside])
        floatButton.backgroundColor = setColor(level)
        view.addSubview(floatButton)
    }
    @objc func searchStudet(){
        
        //
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        let searchingVC = storyBoard.instantiateViewController(withIdentifier: "searchVC") as! SearchViewController
        searchingVC.modalPresentationStyle = .overFullScreen
        searchingVC.delegate = self
        searchingVC.level = self.level
        self.present(searchingVC, animated: true)
        
        //
        
//        var textField = UITextField()
//             let alert = UIAlertController(title: "Search For Name and\\or Year", message: nil, preferredStyle: .alert)
//             alert.addTextField { alertTextField in
//                 alertTextField.placeholder = "Enter Name"
//                 textField = alertTextField
//                 textField.layer.cornerRadius = 9
//                 textField.translatesAutoresizingMaskIntoConstraints = false
//             }
//                 var textField2 = UITextField()
//                 alert.addTextField { alertTextField2 in
//                     alertTextField2.placeholder = "Enter Year"
//                     textField2 = alertTextField2
//                     textField2.layer.cornerRadius = 9
//                     textField2.translatesAutoresizingMaskIntoConstraints = false
//             }
//
//        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
//             let action = UIAlertAction(title: "OK", style: .default) { action in
//                 self.studentSearched = textField.text!
//                 self.year = textField2.text!
//                 self.removeAllArray()
//                 self.essentialSearch(pagining: false)
//             }
//             alert.addAction(cancelAction)
//             alert.addAction(action)
//            present(alert, animated: true, completion: nil)
        
    }
    private func removeAllArray(){
        finalIdArray.removeAll()
        finalIdNameArray.removeAll()
        finalInfoArray.removeAll()
    }
}

extension PrimaryViewController{
    
    private func essentialSearch(pagining: Bool){
        let parameters: Parameters = [
            "userId": UserDefaults.standard.integer(forKey: "id"),
            "level": level,
            "username": self.studentSearched,
            "year": self.year,
            "page": page
        ]
        repository.getStudent(pagining: pagining, url: api, method: .post, parameters: parameters) { result in
            switch result{
            case .success(let getStudent):
                DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: {
                    self.createLabel()
                    for i in 0...getStudent.count-1{
                        if Int(getStudent[i].userid) != -1 {
                            self.setGetData(Int(getStudent[i].userid)!,getStudent[i].username ,getStudent[i].schoolname, Int(getStudent[i].year)!)
                        } else{
                            self.createLabel()
                            return
                        }                    }
                    DispatchQueue.main.async { [self] in
                        primaryTableView.reloadData()
                    }
                })
            case .failure(let error):
                self.createLabel()
                print(error)
            }
        }
    }
}
