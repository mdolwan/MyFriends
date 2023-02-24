//
//  StudentTableViewCell.swift
//  MesAmies
//
//  Created by Mohammad Olwan on 24/05/2022.
//

import UIKit

class PrimaryStudentTableViewCell: UITableViewCell {
    
   // @IBOutlet weak var studentPrimaryIdLabel: UILabel!
    @IBOutlet weak var allSchoolsOfStudent: UILabel!
    @IBOutlet weak var photoProfile: UIImageView!
    @IBOutlet weak var studentPrimaryNameLabel: UILabel!
    var text = String()
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
}
extension PrimaryStudentTableViewCell{
    
    func configure(with studentName: String, and studentId: Int, schools: String ) {

        studentPrimaryNameLabel.text = studentName
        allSchoolsOfStudent.text = schools
        photoProfile.load(userId: String(studentId), false)
        photoProfile.makeRounded(0)
        photoProfile.blur()
    }
}





