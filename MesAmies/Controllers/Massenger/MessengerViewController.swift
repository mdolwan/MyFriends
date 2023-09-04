//
//  MassengerViewController.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 26/05/2022.
//

import UIKit
import Alamofire

class MessengerViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    

    var repository : RequestService = RequestService()
    var timer : Timer?
    let listEmptyLabel = UILabel()
    var friendId = -1
    var friendName = ""
    var lastMessegeId = 0
    var firstMessegeId = 1
    var firstTime = ""
    var lastTime = ""
    var page = 0
    var senderName = UserDefaults.standard.string(forKey: "pseudo")!
    let apiMessanger = "getAllMessages.php"
    private var lastContentOffset: CGFloat = 0
    @IBOutlet weak var stackMessageTextField: UIStackView!

    @IBOutlet weak var goToListMessenger: UIBarButtonItem!
    @IBOutlet weak var messangerTableView: UITableView!
    @IBOutlet weak var messageTextField: UITextView!
    @IBOutlet weak var sendButton: UIButton!
    @IBOutlet weak var tabBarLabel: UILabel!
    var myActivityIndicator: UIActivityIndicatorView! = UIActivityIndicatorView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
       // createFloatButton()
        addSendButton()
        goToListMessenger.tintColor = .white
        navigationController?.navigationBar.tintColor = .white
        messangerTableView.delegate = self
        messangerTableView.dataSource = self
        messangerTableView.separatorStyle = .none
        messangerTableView.rowHeight = UITableView.automaticDimension;
        messangerTableView.estimatedRowHeight = 70.0; // set to whatever your "average" cell height is
        messangerTableView.register(UINib(nibName: "RecieverTableViewCell", bundle: nil), forCellReuseIdentifier: "MessegeRecieved")
        messangerTableView.register(UINib(nibName: "SenderTableViewCell", bundle: nil), forCellReuseIdentifier: "MessegeSend")
        tabBarLabel.text = "\(String(describing: senderName)) Chat With \(friendName)"
        RequestService.chatId.removeAll()
        RequestService.userMessangerId.removeAll()
        RequestService.userMessage.removeAll()
        RequestService.messageTime.removeAll()
        // MARK: - Get All Messages
        createActivityIndicator()
        let parameters: Parameters = [
            "FromId": UserDefaults.standard.integer(forKey: "id"),
            "ToId": friendId,
            "Page": page
        ]
        repository.getMessageBetweenTowStudents(url: apiMessanger, method: .post, parameters: parameters) { result in
            switch result{
            case .success(let getMessage):
                DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: { [self] in
                    for i in 0...getMessage.count-1 {
                        if (getMessage[i].fromID != "-1"){
                           
                            RequestService.chatId.append(Int(getMessage[i].messegeID)!)
                            RequestService.userMessangerId.append(getMessage[i].fromID)
                            RequestService.userMessage.append(getMessage[i].message)
                            //RequestService.messageDate.append(getMessage[i].date)
                            RequestService.messageTime.append(getMessage[i].time)
                        } else {
                            self.createLabel()
                            return
                        }
                    }
                    RequestService.chatId = RequestService.chatId.reversed()
                    RequestService.userMessangerId = RequestService.userMessangerId.reversed()
                    RequestService.userMessage = RequestService.userMessage.reversed()
                    RequestService.messageTime = RequestService.messageTime.reversed()
                    firstTime = RequestService.messageTime.first!
                    lastTime = RequestService.messageTime.last!
                    lastMessegeId = Int(RequestService.chatId.last!)
                    DispatchQueue.main.async { [self] in
                        messangerTableView.reloadData()
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: { [self] in
                        let  indexPathForTabelView = IndexPath(row: RequestService.userMessage.count-1, section: 0)
                        if indexPathForTabelView.row > 10 {
                            messangerTableView.scrollToRow(at: indexPathForTabelView, at: .top, animated: true)
                            self.page = 0
                        }
                    })
                })
            case .failure(let error):
                print(error)
            }
        }
        self.hideActivityIndicator()
        timer = Timer.scheduledTimer(timeInterval: 5, target: self, selector:  #selector(getNewMessegeInstantly), userInfo: nil, repeats: true)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.hidesBarsOnTap = true
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.hidesBarsOnTap = false
        navigationController?.setNavigationBarHidden(false, animated: true)
    }
    
    @IBAction func BackToMessangeri(_ sender: Any) {
        let goTodetails = storyboard?.instantiateViewController(withIdentifier: "ListMessageVC") as! ListMessagesViewController
        self.navigationController?.pushViewController(goTodetails, animated: true)
    }
    
    @IBAction func sendMessageButton(_ sender: UIButton) {
        sendNMessage()
    }
    // MARK: - Navigation
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: {
        })
        return RequestService.userMessage.count
    }


    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if Int(RequestService.userMessangerId[indexPath.row]) == UserDefaults.standard.integer(forKey: "id"){
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "MessegeSend", for: indexPath) as? SenderTableViewCell else {
                return UITableViewCell()
            }
            let message = RequestService.userMessage[indexPath.row]
            cell.configure(with: message)
            return cell
            
        } else {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "MessegeRecieved", for: indexPath) as? RecieverTableViewCell else {
                return UITableViewCell()
            }
            let message = RequestService.userMessage[indexPath.row]
            cell.configure(with: message)
            return cell
        }
    }
}


extension MessengerViewController{
    // MARK: - Get ALL Messeges Instantly
    @objc func getNewMessegeInstantly(){
        let parameters: Parameters = [
            "FromId": UserDefaults.standard.integer(forKey: "id"),
            "ToId": friendId,
            "Time": lastTime,
           // "Page": 0
        ]
        let newMessage = "getLastMessages.php"
        // MARK: - Reinitialize For Every Time We recovery The New Messeges
       // timer?.invalidate()
        repository.getMessageBetweenTowStudents(url: newMessage, method: .post, parameters: parameters) { [self] newResult in
            switch newResult{
            case .success(var newGetMessage):
                if newGetMessage.first?.time == "0" { return }
                newGetMessage = newGetMessage.reversed()
                DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: { [self] in
    
                    for i in 0...newGetMessage.count - 1 {
                            RequestService.chatId.append(Int(newGetMessage[i].messegeID)!)
                            RequestService.userMessangerId.append(newGetMessage[i].fromID)
                            RequestService.userMessangerId.append(newGetMessage[i].toID)
                            RequestService.userMessage.append(newGetMessage[i].message)
                            RequestService.messageTime.append(newGetMessage[i].time)
                        }
                        
                    DispatchQueue.main.async { [self] in
                        lastMessegeId = Int(newGetMessage.last!.messegeID)!
                        lastTime = newGetMessage.last!.time
                        firstTime = newGetMessage.first!.time
                        listEmptyLabel.removeFromSuperview()
                        messangerTableView.reloadData()
                      //  timer?.fire()
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: { [self] in
                        let  indexPathForTabelView = IndexPath(row: RequestService.userMessage.count-1, section: 0)
                        if indexPathForTabelView.row > 5 {
                            messangerTableView.scrollToRow(at: indexPathForTabelView, at: .top, animated: true)
                        }
                    })
                })
            case .failure(let error):
                print(error)
            }
        }
    }
}

extension MessengerViewController{
    // MARK: - Create Footer with ActivityIndicator
    private func createSpinnerFooter() -> UIView {
        
        let footerView = UIView(frame: CGRect (x: 0, y: 0, width: view.frame.size.width, height:100))
        let spinner = UIActivityIndicatorView()
        spinner.center = footerView.center
        spinner.color = UIColor.black
        footerView.addSubview(spinner)
        spinner.startAnimating()
        return footerView
    }
    // MARK: - Function for Traite The Pagination
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard !repository.isPagination else{
            return
        }
        if firstMessegeId == 0 { return }
        if (self.lastContentOffset > scrollView.contentOffset.y)
        {
            page += 1
            let parameters: Parameters = [
                "FromId": UserDefaults.standard.integer(forKey: "id"),
                "ToId": friendId,
                "Page": page
            ]
            
            self.messangerTableView.tableHeaderView = createSpinnerFooter()
            repository.getMessageBetweenTowStudents(url: apiMessanger, method: .post, parameters: parameters) { [self] oldResultPlus in
                self.messangerTableView.tableHeaderView = nil
                switch oldResultPlus {
                case .success(let oldMessege):
                    for i in 0...oldMessege.count-1{
                        if Int(oldMessege[oldMessege.count-1].messegeID) == 1 {
                            self.firstMessegeId = 0
                        }
                        if (oldMessege[i].fromID != "-1"){
                            RequestService.chatId.insert(Int(oldMessege[i].messegeID)!, at: 0)
                            RequestService.userMessangerId.insert(oldMessege[i].fromID, at: 0)
                            RequestService.userMessage.insert(oldMessege[i].message, at: 0)
                          //  RequestService.messageDate.insert(oldMessege[i].date, at: 0)
                            RequestService.messageTime.insert(oldMessege[i].time, at: 0)
                        }else { return }
                    }
                case .failure(let error):
                    print(error)
                }
                DispatchQueue.main.async { [self] in
                    messangerTableView.reloadData()
                }
                repository.isPagination = false
            }
        }else if (self.lastContentOffset < scrollView.contentOffset.y){
            return
        }
        // update the new position acquired
        self.lastContentOffset = scrollView.contentOffset.y
    }
}
extension MessengerViewController{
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
    // MARK: - To indicate that there are no friends
    func createLabel(){
        if RequestService.chatId.count == 0 {
            listEmptyLabel.frame = CGRect(x: 0, y: 0, width: view.frame.size.width, height: 100)
            listEmptyLabel.text = "There are no more messeges.\("\n") Send First messege now...."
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

extension MessengerViewController {
    func addSendButton() {
        messageTextField.layer.cornerRadius = messageTextField.frame.height/2
        messageTextField.layer.borderWidth = 2.0
        messageTextField.layer.borderColor = setMssageTextFieldColor().cgColor
        sendButton.layer.cornerRadius = sendButton.frame.height/2
        sendButton.backgroundColor = setMssageTextFieldColor()
        sendButton.clipsToBounds = true
          }
    
    private func setMssageTextFieldColor()-> UIColor{
        var color : UIColor = UIColor.clear
        if (self.navigationController?.navigationBar.backgroundColor == UIColor.red) {
            color = UIColor.red
        }  else if(self.navigationController?.navigationBar.backgroundColor == UIColor.orange)
             {  color = UIColor.orange
        }else  if (self.navigationController?.navigationBar.backgroundColor == UIColor.brown) {
            color = UIColor.brown
        }else if (self.navigationController?.navigationBar.backgroundColor == UIColor.systemMint) {
            color = UIColor.systemMint
        }
            return color
    }
    
    private func createFloatButton(){
        let floatButton = RoundButton()
        let image = UIImage(named: "send")
        floatButton.setBackgroundImage(image, for:  .normal)
        floatButton.backgroundColor = setMssageTextFieldColor()
        floatButton.contentMode = .scaleAspectFill
        floatButton.clipsToBounds = true
        floatButton.addTarget(self, action: #selector(sendNMessage), for: [.touchUpInside])
        stackMessageTextField.addSubview(floatButton)
        floatButton.translatesAutoresizingMaskIntoConstraints = false
        floatButton.leftAnchor.constraint(equalTo: self.messageTextField.rightAnchor, constant: 5).isActive = true
        floatButton.centerYAnchor.constraint(equalTo: self.messageTextField.centerYAnchor).isActive = true
        floatButton.widthAnchor.constraint(equalToConstant: 45).isActive = true
        floatButton.heightAnchor.constraint(equalToConstant: 45).isActive = true
    }
    @objc func sendNMessage(){
        if messageTextField.text.isEmpty { return }
        let userId = friendId
        let FromId = Int(UserDefaults.standard.string(forKey: "id")!)
        let Text = messageTextField.text!

        let parameters: Parameters = [
            "FromId":FromId as Any,
            "ToId": userId,
            "Text": Text as Any
        ]
        let api = "addMessage.php"

        repository.sendCurrentMessage(url: api, method: .post, parameters: parameters) { dataResponse in
            switch dataResponse{
            case .success(let isSuccess):
                if isSuccess.error == false {
                }
                else if isSuccess.error == true {
                    return }
            case .failure(let error):
                print(error)
                return
            }
        }
        listEmptyLabel.removeFromSuperview()
        self.messageTextField.text=""
    }
}

extension MessengerViewController{
    
    func extraitTime(_ time : String)->(String, String){
    let date = time.components(separatedBy:  " ")[0]
     let time = time.components(separatedBy:  " ")[1]
   return (date ,time)
    }
    

}

