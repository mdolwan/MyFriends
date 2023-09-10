//
//  MessangerVC.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 09/02/2023.
//

import UIKit
import SocketIO

class MessangerVC: UIViewController {
    var senderName = UserDefaults.standard.string(forKey: "pseudo")!
    var messages = [[String: Any]]()
    var friendId = -1
    var friendName = ""
    
    @IBOutlet weak var messengerTableView: UITableView!
    @IBOutlet weak var messageTextField: UITextView!
    @IBOutlet weak var tabBarLabel: UILabel!
    let manager = SocketManager(socketURL: URL(string: "http://localhost:3000")!, config: [.log(true), .compress])
    var socket: SocketIOClient!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        socket = manager.defaultSocket
        socket.connect()
        if socket.status != .connected{
                    socket.connect()
                }

        if (manager.engine != nil) {
            print(manager.engine as Any, "connect")}
        else {print("not connected")}
        
            listenForMessages()
           fetchPreviousMessages()
        socket.on(clientEvent: .disconnect) { data, ack in
            print("noconnected")
        }
        //Listen for messages from the server:
        
//        socket.on("message") { (data, ack) in
//            guard let messageData = data[0] as? [String: Any] else {
//                print("no data")
//                return }
//            print("there aredata")
//            let username = messageData["username"] as! String
//            let message = messageData["message"] as! String
//            let timestamp = messageData["timestamp"] as! String
//            // Use the received message data as needed in your app
//            if username == self.friendName {
//                print("Received message: \(message) from \(username) at \(timestamp)", "a")
//            }
//
//        }
        //
    }

    @IBAction func sendMessage(_ sender: Any) {

        socket.emit("message", ["username": senderName, "message": messageTextField.text!] as [String : Any])
    }


        func listenForMessages() {
            socket.on("messages") { data, ack in
                guard let messages = data[0] as? [[String: Any]] else {
                    print("no data2")
                    return
                }
                print(messages)
                self.messages = messages
                // Do something with the messages, such as displaying them in a table view
            }
        }

        func fetchPreviousMessages() {
            socket.emit("fetch_messages")
        }
    }

