//
//  ListMessangerTableViewCell.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 20/07/2023.
//

import UIKit

class ListMessangerTableViewCell: UITableViewCell {

    @IBOutlet weak var photoProfile: UIImageView!
    @IBOutlet weak var lastMessage: UILabel!
    @IBOutlet weak var friendName: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
}

// MARK: - Public Methods
extension ListMessangerTableViewCell{
    
    func configure(for name: String, and message : String, also: String, too: String) {
        
        //
        let string = " You: "
        let attributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.black,
            .backgroundColor: UIColor.clear,
            .font: UIFont.boldSystemFont(ofSize: 18)
        ]
        let normalText = message
        let normalString = NSMutableAttributedString(string:normalText)

        let attributedString = NSMutableAttributedString(string: string, attributes: attributes)
        attributedString.append(normalString)
        //
            friendName.text = name
        if also == String(UserDefaults.standard.integer(forKey: "id")){
            lastMessage.attributedText = attributedString
        }else {
            lastMessage.text = "     " + message
        }
        photoProfile.load(userId: also, false)
        photoProfile.makeRounded(0)
        }
}
