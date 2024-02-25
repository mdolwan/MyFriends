//
//  MaternelleViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 24/05/2022.
//

import UIKit
import Alamofire


class PrimaryViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, getData, UIGestureRecognizerDelegate {
    var repository : RequestService = RequestService()
    
    let listEmptyLabel = UILabel()
    var page : Int = 0
    var level : String = ""
    var studentSearched : String = ""
    var year : String = ""
    var name : String = ""
    var userId = UserDefaults.standard.integer(forKey: "id")
    var url : URL?
    let api = "getstudents.php"
    var finalIdArray = [Int]()
    var finalIdNameArray = [String]()
    var finalInfoArray = [String]()
    // Variable for Menu Button
    var myView = UIView()
    var click : Int = 0
    
    
    @IBOutlet var mainView: UIView!
    @IBOutlet weak var levelSelectButton: UIBarButtonItem!
    @IBOutlet var sideMenuBtn: UIBarButtonItem!
    @IBOutlet weak var floatButton: UIButton!
    @IBOutlet weak var primaryTableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Notification for hide Menu
        NotificationCenter.default.addObserver(self, selector: #selector(playerVisibilityNeedsChangeNotification(notif:)), name: Notification.Name(rawValue: "PlayerVisibilityNeedsToBeUpdate"), object: nil)
        // End The Notification
        // Detect The Click on NavigationBar
        let tap = UITapGestureRecognizer(target: self, action: #selector(hideMenu))
        self.navigationController?.navigationBar.addGestureRecognizer(tap)
        // Setting Menu Button Bar
        // Menu Button Tint Color
        navigationController?.navigationBar.tintColor = .white
        sideMenuBtn.target = revealViewController()
        sideMenuBtn.action = #selector(revealViewController()?.revealSideMenu)
        // End Setting Menu Button Bar
        self.navigationItem.title = level
        UINavigationBar.appearance().backgroundColor = #colorLiteral(red: 0.9998392463, green: 0.1795342863, blue: 0.3342918754, alpha: 1)
        UIBarButtonItem.appearance().tintColor = UIColor.white
        addButtonToNavigation()
        // MARK: - Get All Students
        essentialSearch(pagining: false)
        primaryTableView.dataSource = self
        primaryTableView.delegate = self
        primaryTableView.rowHeight = UITableView.automaticDimension;
        //primaryTableView.estimatedRowHeight = 270.0; // set to whatever your "average" cell height is
        primaryTableView.register(UINib(nibName: "PrimaryTableViewCell", bundle: nil), forCellReuseIdentifier: "CellPrimary")

    }
    
    
    @objc func viewTapped(_ sender: UITapGestureRecognizer) {
       hideMenu()
    }
    // Hide the menu when turn telephone
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        hideMenu()
        
    }
    @IBAction func displayMenu(_ sender: UIBarButtonItem) {
        displayMenu()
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
    // MARK: - Navigation
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return finalIdArray.count
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CellPrimary", for: indexPath) as? PrimaryTableViewCell else {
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
        //return UITableView.automaticDimension
        return 150
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
      if self.click == 1 {
            self.hideMenu()
            return
        }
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
    func addButtonToNavigation(){
        var navigatorbarButton :[UIBarButtonItem] = [UIBarButtonItem]()
            let refreshImage = UIImage(named: "refresh")!
            let refreshButton = UIBarButtonItem(image: refreshImage,  style: .plain, target: self, action: #selector(getStudentObjt))
        //levelSelectButton
        refreshButton.tintColor = .white
        levelSelectButton.tintColor = .white
        navigatorbarButton.append(self.levelSelectButton)
        //navigatorbarButton.append(self.sideMenuBtn)
        navigatorbarButton.append(refreshButton)
        //levelSelectButton
        navigationItem.rightBarButtonItems = navigatorbarButton
        
        // Add Floating Button
        let floatButton = UIButton()
        floatButton.frame = CGRect(x: self.view.frame.width - 80, y: self.view.frame.height - 180, width: 60, height: 60)

        let image = UIImage(named: "search")
        floatButton.setBackgroundImage(image, for:  .normal)
        floatButton.contentMode = .scaleAspectFit
        floatButton.clipsToBounds = true
        floatButton.layer.cornerRadius = 0.5 * floatButton.bounds.size.width
        floatButton.addTarget(self, action: #selector(searchStudet), for: [.touchUpInside])
        floatButton.backgroundColor = #colorLiteral(red: 0.9998392463, green: 0.1795342863, blue: 0.3342918754, alpha: 1)
        view.addSubview(floatButton)
        
        // Constraints
        floatButton.translatesAutoresizingMaskIntoConstraints = false
       if UIDevice.current.orientation == .portrait {
            NSLayoutConstraint.activate([
                floatButton.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
                floatButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60),
                floatButton.widthAnchor.constraint(equalToConstant: 60),
                floatButton.heightAnchor.constraint(equalToConstant: 60)
            ])
        }
        else  {
            NSLayoutConstraint.activate([
                floatButton.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
                floatButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60),
                floatButton.widthAnchor.constraint(equalToConstant: 60),
                floatButton.heightAnchor.constraint(equalToConstant: 60)
            ])
        }
        // End Constraints
    }
    @objc func getStudentObjt(){
        hideMenu()
        studentSearched = ""
        year = ""
        removeAllArray()
        page = 0
        essentialSearch(pagining: false)
    }
}

extension PrimaryViewController{

    @objc func searchStudet(){
        hideMenu()
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        let searchingVC = storyBoard.instantiateViewController(withIdentifier: "searchVC") as! SearchViewController
        searchingVC.modalPresentationStyle = .overFullScreen
        searchingVC.delegate = self
        searchingVC.level = self.level
        self.present(searchingVC, animated: true)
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
            "level": self.level,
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

extension PrimaryViewController{
    func setView(){
        let radius : CGFloat = 10
        let iColor: UIColor = #colorLiteral(red: 0.737254902, green: 0.1294117647, blue: 0.2941176471, alpha: 0.0)
        let iBColor : UIColor = #colorLiteral(red: 0.737254902, green: 0.1294117647, blue: 0.2941176471, alpha: 1)
        let heightB = 35
        self.myView = UIView(frame: CGRect(x: Int(view.frame.width) - 175, y: 0, width: 170, height: 155))
        self.myView.backgroundColor = iColor
        // Set Shadow
        self.myView.layer.shadowColor = UIColor.black.cgColor
        self.myView.layer.shadowOpacity = 1
        self.myView.layer.shadowOffset = .zero
        self.myView.layer.shadowRadius = 10
        self.myView.tag = 99
        //
        let button = UIButton(frame: CGRect(x: myView.frame.width - 165, y: 10, width: 160, height: CGFloat(heightB)))
          button.backgroundColor = iBColor
          button.setTitle("كل الفئات", for: .normal)
          button.layer.cornerRadius = radius
          button.tag = 0
          button.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
        
        let button1 = UIButton(frame: CGRect(x: myView.frame.width - 165, y: 50, width: 160, height: CGFloat(heightB)))
          button1.backgroundColor = iBColor
          button1.setTitle("إبتدائي", for: .normal)
          button1.layer.cornerRadius = radius
          button1.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
          button1.tag = 1
        
        let button2 = UIButton(frame: CGRect(x: myView.frame.width - 165, y: 90, width: 160, height: CGFloat(heightB)))
          button2.backgroundColor = iBColor
          button2.setTitle("إعدادي", for: .normal)
          button2.layer.cornerRadius = radius
          button2.tag = 2
          button2.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
        
        let button3 = UIButton(frame: CGRect(x: myView.frame.width - 165, y: 130, width: 160, height: CGFloat(heightB)))
          button3.backgroundColor = iBColor
          button3.setTitle("ثانوي", for: .normal)
          button3.layer.cornerRadius = radius
          button3.tag = 3
          button3.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)

            self.myView.addSubview(button)
            self.myView.addSubview(button1)
            self.myView.addSubview(button2)
            self.myView.addSubview(button3)
    }
    @objc func buttonAction(sender: UIButton!) {
        
        self.removeAllArray()
        if sender.tag == 0 {
            self.level = ""
        }
        else if sender.tag == 1{
            self.level = "إبتدائي"
        }
        else if sender.tag == 2 {
            self.level = "إعدادي"
        }
        else if sender.tag == 3 {
            self.level = "ثانوي"
        }
        self.essentialSearch(pagining: false)
        self.myView.removeFromSuperview()
        self.click = 0
    }
    
 @objc func displayMenu(){
     
     if self.click == 0 {
        
          setView()
          view.addSubview(self.myView)
         self.click = 1
      }
     else if self.click == 1 {
         self.myView.removeFromSuperview()
         self.click = 0
     }
    }
    
    @objc func hideMenu(){
        if self.click == 1 {
            self.myView.removeFromSuperview()
            self.click = 0
        }
    }
    @objc func playerVisibilityNeedsChangeNotification(notif: Notification) {
        self.hideMenu()
    }
}

