//
//  UserNarrationCell.swift
//  ManenoUI
//
//  Created by Evgeniya on 14.07.2021.
//

import UIKit

public class UserNarrationCell: UITableViewCell {
    private var imageURLTask: URLSessionDataTask?
    @IBOutlet private weak var selectedBgView: UIView!
    @IBOutlet private weak var userPicImageView: UIImageView!
    @IBOutlet private weak var playIndicatorImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var separatorView: UIView!
    @IBOutlet private weak var separatorHeightConstraint: NSLayoutConstraint!
    
    public var userURL: URL? {
        didSet {
            imageURLTask?.cancel()
            if let url = userURL {
                imageURLTask = ImageService.image(from: url) { [weak self] img in
                    DispatchQueue.executeInMainThread {
                        self?.userPicImageView.image = img
                    }
                }
            } else {
                userPicImageView.image = nil
            }
        }
    }
    
    public var isSeparatorHidden: Bool {
        set { separatorView.isHidden = newValue }
        get { separatorView.isHidden }
    }
    
    public var text: String? {
        set { nameLabel.text = newValue }
        get { nameLabel.text }
    }
    
    public override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        backgroundColor = .clear
        selectedBgView.backgroundColor    = .v2_manenoBlueLight.withAlphaComponent(0.2)
        selectedBgView.layer.cornerRadius = 8.0
        playIndicatorImageView.tintColor  = .v2_manenoTextPrimary
        
        userPicImageView.contentMode       = .scaleToFill
        userPicImageView.layer.borderWidth = 4.0
        nameLabel.font                     = ManenoTextStyle.paragraphBold1.font.scaled()
        nameLabel.textColor                = .v2_manenoTextPrimary
        
        separatorView.backgroundColor      = selectedBgView.backgroundColor
        let scale                          = UIScreen.main.scale
        let separatorHeight                = 1 / scale
        separatorHeightConstraint.constant = separatorHeight
        setupDefaultAppearance()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        userPicImageView.layer.cornerRadius = userPicImageView.bounds.width / 2
    }
    
    public override func prepareForReuse() {
        super.prepareForReuse()
        self.isSelected = false
        imageURLTask?.cancel()
        //cancel image uploading request
    }
    
    public override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        if isHighlighted {
            self.setupHighligtedAppearance()
        } else {
            self.setupDefaultAppearance()
        }
    }
    
    public override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if isSelected {
            self.setupHighligtedAppearance()
        } else {
            self.setupDefaultAppearance()
        }
    }
    
    private func setupHighligtedAppearance() {
        selectedBgView.isHidden = false
        userPicImageView.layer.borderColor = UIColor.v2_manenoBlueLight.cgColor
        playIndicatorImageView.image = UIImage.Fill.manenoPause?.withRenderingMode(.alwaysTemplate)
    }
    
    private func setupDefaultAppearance() {
        selectedBgView.isHidden = true
        userPicImageView.layer.borderColor = UIColor.v2_manenoWhite.withAlphaComponent(0.7).cgColor
        playIndicatorImageView.image = UIImage.Fill.manenoPlay?.withRenderingMode(.alwaysTemplate)
    }
}
