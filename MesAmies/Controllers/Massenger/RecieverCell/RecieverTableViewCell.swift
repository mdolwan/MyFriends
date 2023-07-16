//
//  RecieverTableViewCell.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 03/06/2022.
//

import UIKit

class RecieverTableViewCell: UITableViewCell {
    
    @IBOutlet weak var textView: UIView!
    @IBOutlet weak var recieverDateMessegeLabel: UILabel!
    @IBOutlet weak var recieverTimeMessegeLabel: UILabel!
    @IBOutlet weak var recieverMessageLabel: PaddingLabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        //Setting the border
        recieverMessageLabel.layer.borderWidth = 1
        recieverMessageLabel.layer.borderColor = UIColor.blue.cgColor
                
                //Setting the round (optional)
        recieverMessageLabel.layer.masksToBounds = true
        recieverMessageLabel.layer.cornerRadius = recieverMessageLabel.frame.height / 2
            
                //Setting the padding label
        recieverMessageLabel.edgeInset = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)

        // Initialization code
//        textView.backgroundColor = .cyan
//        textView.layer.cornerRadius = 5
//        textView.translatesAutoresizingMaskIntoConstraints = false
//

        recieverMessageLabel.layer.masksToBounds = true
        recieverMessageLabel.layer.cornerRadius = 15
        recieverMessageLabel.numberOfLines = 0
        recieverMessageLabel.textColor = .black
        recieverMessageLabel.layer.cornerRadius = 10
        recieverMessageLabel.translatesAutoresizingMaskIntoConstraints = false
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
}
extension RecieverTableViewCell{
    func configure(with message: String ) {
        recieverMessageLabel.text = " " + message
    }
}
