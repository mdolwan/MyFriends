//
//  ListMessagesViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 20/07/2023.
//

import UIKit
import Alamofire

class ListMessagesViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
   
    
    @IBOutlet weak var sideMenuBtn: UIBarButtonItem!
    @IBOutlet weak var lastAllMessageTableView: UITableView!
    var repository : RequestService = RequestService()
    let listEmptyLabel = UILabel()
    var api = "ListMessenger.php"
   // var status = String()
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationItem.title = "Messanger"
        UINavigationBar.appearance().backgroundColor = UIColor.brown
        UIBarButtonItem.appearance().tintColor = UIColor.black
        lastAllMessageTableView.delegate = self
        lastAllMessageTableView.dataSource = self
        lastAllMessageTableView.register(UINib(nibName: "ListMessangerTableViewCell", bundle: nil), forCellReuseIdentifier: "CellAllMessages")
        // Menu Button Tint Color
        navigationController?.navigationBar.tintColor = .white
        sideMenuBtn.target = revealViewController()
        sideMenuBtn.action = #selector(revealViewController()?.revealSideMenu)
        sideMenuBtn.tintColor = .white
        // End Setting Menu Button Bar
    }
    override func viewWillAppear(_ animated: Bool) {
           super.viewWillAppear(animated)
        RequestService.chatId.removeAll()
        RequestService.nameArray.removeAll()
        RequestService.messageTime.removeAll()
        RequestService.userMessage.removeAll()
        RequestService.gettenFromId.removeAll()
        RequestService.gettenToId.removeAll()
        getAllMessange()
        }
    
    @IBAction func goBack(_ sender: UIBarButtonItem) {
        self.dismiss(animated: true, completion: nil)
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return RequestService.nameArray.count
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 125
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CellAllMessages", for: indexPath) as? ListMessangerTableViewCell else {
            return UITableViewCell()
        }
        let username = RequestService.nameArray[indexPath.row]
        let message = RequestService.userMessage[indexPath.row]
        let idSender = RequestService.gettenFromId[indexPath.row]
        let idReciever = RequestService.gettenToId[indexPath.row]
        cell.configure(for: username, and: message, also:idSender, too: idReciever)
        cell.selectionStyle = .none
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let goToMessenger = storyboard?.instantiateViewController(withIdentifier: "MessengerVC") as! MessengerViewController
        goToMessenger.friendName = RequestService.nameArray[indexPath.row]
        goToMessenger.friendId = RequestService.gettenFromId[indexPath.row] == String(UserDefaults.standard.integer(forKey: "id")) ?  Int(RequestService.gettenToId[indexPath.row])! : Int(RequestService.gettenFromId[indexPath.row])!
        self.navigationController?.pushViewController(goToMessenger, animated: true)
    }
}


extension ListMessagesViewController {
    // MARK: - To indicate that there are no friends
    func createLabel(){
       
        if  (RequestService.idArray.count == 0 && RequestService.nameArray.count == 0)
        {
            //removeAllArray()
            lastAllMessageTableView.reloadData()
            listEmptyLabel.frame = CGRect(x: 0, y: 0, width: view.frame.size.width, height: 100)
            listEmptyLabel.text = "The Messanger is Empty.\("\n") Message Your Friends, Please...."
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

extension ListMessagesViewController{
    func getAllMessange(){
        let parameters: Parameters = [
            "myId": UserDefaults.standard.integer(forKey: "id"),
            //"page":0
        ]
        repository.getAllLastMessages(url: api, method: .post, parameters: parameters) { response in
            switch response{
            case .success(let getMessages):
                DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: {
                    let allMessage = getMessages.count
                    if getMessages[0].fromID == "-1"{
                            self.createLabel()
                        return
                        }else {
                            for i in 0...allMessage-1 {
                               // RequestService.chatId.append(Int(getMessages[i].id)!)
                                RequestService.nameArray.append(getMessages[i].name)
                                RequestService.messageTime.append(getMessages[i].time)
                                RequestService.userMessage.append(getMessages[i].text)
                                RequestService.gettenFromId.append(getMessages[i].fromID)
                                RequestService.gettenToId.append(getMessages[i].toID)
                            }
                           // print(RequestService.nameArray)
                        }
                    DispatchQueue.main.async { [self] in
                        lastAllMessageTableView.reloadData()
                    }
                })
            case .failure(let error):
                print(error)
            }
        }
    }
}

