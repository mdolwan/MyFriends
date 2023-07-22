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
            friendName.text = name
        if also == String(UserDefaults.standard.integer(forKey: "id")){
            lastMessage.text = " You: " + message
        }else {
            lastMessage.text = " " + message
        }
        photoProfile.load(userId: also, false)
        photoProfile.makeRounded(0)
        }
}
