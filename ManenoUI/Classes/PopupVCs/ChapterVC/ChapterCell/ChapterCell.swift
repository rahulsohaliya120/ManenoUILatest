//
//  ChapterCell.swift
//  ManenoUI
//
//  Created by Evgeniya on 02.12.2021.
//

import UIKit

public class ChapterCell: UITableViewCell {
    @IBOutlet private weak var selectedBgView: UIView!
    @IBOutlet private weak var separatorView: UIView!
    @IBOutlet private weak var separatorHeightConstraint: NSLayoutConstraint!
    @IBOutlet private weak var leadingConstraint: NSLayoutConstraint!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var subtitleLabel: UILabel!

    public enum TextStyle {
        case title
        case subtitle
    }
    
    public enum Position {
        case top
        case middle
        case bottom
        case only
    }
    
    public var subtitle: String? {
        set { subtitleLabel.text = newValue }
        get { subtitleLabel.text }
    }
    
    public var text: String? {
        set { nameLabel.text = newValue }
        get { nameLabel.text }
    }
    
    public var position: Position = .middle {
        didSet {
            setupPositionAppearence()
        }
    }
    
    public var textStyle: TextStyle = .title {
        didSet {
            setupStyleAppearence()
        }
    }
    
    public var isAlwaysHighlighted = false {
        didSet {
            if isSelected {
                setupHighligtedAppearance()
            } else {
                setupDefaultAppearance()
            }
        }
    }
    
    public override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        backgroundColor = .v2_manenoBackgroundLight
        selectedBgView.backgroundColor    = .v2_manenoBlueLight.withAlphaComponent(0.2)
        
        nameLabel.font                     = ManenoTextStyle.paragraphBold1.font.scaled()
        nameLabel.textColor                = .v2_manenoTextPrimary
        
        separatorView.backgroundColor      = selectedBgView.backgroundColor
        let scale                          = UIScreen.main.scale
        let separatorHeight                = 1 / scale
        separatorHeightConstraint.constant = separatorHeight
        setupDefaultAppearance()
        setupPositionAppearence()
        setupStyleAppearence()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        setupPositionAppearence()
        setupStyleAppearence()
    }
    
    public override func prepareForReuse() {
        super.prepareForReuse()
        isSelected = false
        isAlwaysHighlighted = false
        setupPositionAppearence()
        setupStyleAppearence()
    }
    
    public override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        if isHighlighted {
            setupHighligtedAppearance()
        } else {
            setupDefaultAppearance()
        }
    }
    
    public override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        if isSelected {
            setupHighligtedAppearance()
        } else {
            setupDefaultAppearance()
        }
    }
    
    private func setupHighligtedAppearance() {
        selectedBgView.isHidden = false
        separatorView.isHidden  = true
    }
    
    private func setupDefaultAppearance() {
        if isAlwaysHighlighted {
            selectedBgView.isHidden = false
            separatorView.isHidden  = true
        } else {
            selectedBgView.isHidden = true
            separatorView.isHidden  = false
        }
    }
    
    private func setupStyleAppearence() {
        switch textStyle {
        case .title:
            nameLabel.font     = ManenoTextStyle.paragraphBold1.font.scaled()
            subtitleLabel.font = ManenoTextStyle.paragraphBold1.font.scaled()
            leadingConstraint.constant = 32.0

        case .subtitle:
            nameLabel.font     = ManenoTextStyle.paragraph4.font.scaled()
            subtitleLabel.font = ManenoTextStyle.paragraphBold1.font.scaled()
            leadingConstraint.constant = 50.0
        }
        nameLabel.textColor     = UIColor.v2_manenoTextPrimary
        subtitleLabel.textColor = UIColor.v2_manenoGreyMuted
    }

    private func setupPositionAppearence() {
        switch position {
        case .top:
            textStyle = .title
            selectedBgView.cornerRadius(byRoundingCorners: [.topLeft, .topRight], radius: 16.0)
            
        case .middle:
            textStyle = .subtitle
            selectedBgView.cornerRadius(byRoundingCorners: [.allCorners], radius: 0.0)
            
        case .bottom:
            textStyle = .subtitle
            selectedBgView.cornerRadius(byRoundingCorners: [.bottomLeft, .bottomRight], radius: 16.0)
            
        case .only:
            textStyle = .title
            selectedBgView.cornerRadius(byRoundingCorners: [.allCorners], radius: 16.0)
        }
    }
}
