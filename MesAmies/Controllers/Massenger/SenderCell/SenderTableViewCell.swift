//
//  SenderTableViewCell.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 03/06/2022.
//

import UIKit

class SenderTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var textView: UIView!
    @IBOutlet weak var senderTimeMessegeLabel: UILabel!
    @IBOutlet weak var senderDateMessageLabel: UILabel!
    @IBOutlet weak var sendermessageLabel: PaddingLabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        //Setting the border
        sendermessageLabel.layer.borderWidth = 1
        sendermessageLabel.layer.borderColor = UIColor.blue.cgColor
                
                //Setting the round (optional)
        sendermessageLabel.layer.masksToBounds = true
        sendermessageLabel.layer.cornerRadius = sendermessageLabel.frame.height / 2
            
                //Setting the padding label
        sendermessageLabel.edgeInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)

        // Initialization code
//        textView.backgroundColor = .yellow
//        textView.layer.cornerRadius = 5
//        textView.translatesAutoresizingMaskIntoConstraints = false
        //mainView.textContainerInset = UIEdgeInsetsMake(10, 0, 10, 0);
        sendermessageLabel.layer.masksToBounds = true
        sendermessageLabel.layer.cornerRadius = 15
        sendermessageLabel.numberOfLines = 0
        sendermessageLabel.textColor = .black
        sendermessageLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
}

extension SenderTableViewCell{
    func configure(with message: String ) {
        sendermessageLabel.text = " " + message
    }
}



