//
//  FavoriteTableViewCell.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 19/02/2023.
//

import UIKit

class FavoriteTableViewCell: UITableViewCell {

    @IBOutlet weak var photoProfile: UIImageView!
    @IBOutlet weak var nameLabeltext: UILabel!
    
    var idfriend = Int()
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

// MARK: - Public Methods
extension FavoriteTableViewCell {
    
    func configure(for name: String, and id : Int) {
        nameLabeltext.text = name
        photoProfile.load(userId: String(id), false)
        photoProfile.makeRounded(0)
        //photoProfile.blur()
    }
    
}
