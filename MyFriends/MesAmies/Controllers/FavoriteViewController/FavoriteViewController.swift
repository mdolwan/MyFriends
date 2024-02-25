//
//  FavoriteViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 19/02/2023.
//

import UIKit
import Alamofire

class FavoriteViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var sideMenuBtn: UIBarButtonItem!
    @IBOutlet weak var favoriteTableView : UITableView!
    var repository : RequestService = RequestService()
    let listEmptyLabel = UILabel()
    var api = "favorite.php"
   // var status = String()
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationItem.title = "Favorite"
        UINavigationBar.appearance().backgroundColor = UIColor.brown
        UIBarButtonItem.appearance().tintColor = UIColor.black
        favoriteTableView.delegate = self
        favoriteTableView.dataSource = self
        favoriteTableView.register(UINib(nibName: "FavoriteTableViewCell", bundle: nil), forCellReuseIdentifier: "CellFavorite")
        // Menu Button Tint Color
        navigationController?.navigationBar.tintColor = .white
        sideMenuBtn.target = revealViewController()
        sideMenuBtn.action = #selector(revealViewController()?.revealSideMenu)
        sideMenuBtn.tintColor = .white
        // End Setting Menu Button Bar
    }
    override func viewWillAppear(_ animated: Bool) {
           super.viewWillAppear(animated)
        RequestService.idArray.removeAll()
        RequestService.nameArray.removeAll()
        getFavoriteFriend(action: "all")

        }
    @IBAction func goBack(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return RequestService.idArray.count
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CellFavorite", for: indexPath) as? FavoriteTableViewCell else {
            return UITableViewCell()
        }
        let username = RequestService.nameArray[indexPath.row]
        let id = RequestService.idArray[indexPath.row]
        cell.configure(for: username, and: Int(id)!)
        cell.selectionStyle = .none
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let goTodetails = storyboard?.instantiateViewController(withIdentifier: "DetailsVC") as! DetailsUserViewController
          goTodetails.friendName = RequestService.nameArray[indexPath.row]
          goTodetails.friendId = Int(RequestService.idArray[indexPath.row])
        self.navigationController?.pushViewController(goTodetails, animated: true)
    }
}

extension FavoriteViewController{
    func getFavoriteFriend(action: String){

        let api = "favorite.php"
        let parameters: Parameters = [
            "myId": UserDefaults.standard.integer(forKey: "id"),
            "hisId": "",
            "wanted": action
        ]
        repository.getTheFavoriteAll(url: api, method: .post, parameters: parameters, callback: { response in
            switch response{
            case .success(let getStatus):
                DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: {
                    let allFavorite = getStatus.count
                    if getStatus.first?.hisID == "-1" { self.createLabel() }
                    else {
                        for i in 0...allFavorite-1 {
                            RequestService.nameArray.append(getStatus[i].username)
                            RequestService.idArray.append(getStatus[i].hisID)
                        }
                    }
                    DispatchQueue.main.async { [self] in
                        favoriteTableView.reloadData()
                    }
                })
            case .failure(let error):
                print(error)
            }
        })
    }
}

extension FavoriteViewController {
    // MARK: - To indicate that there are no friends
    func createLabel(){
       
        if  (RequestService.idArray.count == 0 && RequestService.nameArray.count == 0)
        {
            //removeAllArray()
            favoriteTableView.reloadData()
            listEmptyLabel.frame = CGRect(x: 0, y: 0, width: view.frame.size.width, height: 100)
            listEmptyLabel.text = "The Favorite is Empty.\("\n") Add Your Friends, Please...."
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
}
