//
//  DragonItemCell.swift
//  ManenoUI
//
//  Created by tvision251 on 08.03.22.
//  Copyright © 2022 Knowlge Aps. All rights reserved.
//

import UIKit
import Foundation

public enum DragonShopItemStyle {
    case noLabel
    case compact
    case normal
}

public enum DragonShopItemState {
    case non
    case normal
    case purchased
    case equipPoints
}

@IBDesignable
public class DragonShopItemCell: UICollectionViewCell {
    @IBOutlet public var itemImageView: UIImageView!
    @IBOutlet public var coinImageView: UIImageView!
    @IBOutlet var itemNameLabel: UILabel!
    @IBOutlet var itemTypeLabel: UILabel!
    @IBOutlet var coinCountLabel: UILabel!
    @IBOutlet var itemCountView: RoundedView!
    @IBOutlet var itemCountLabel: UILabel!
    @IBOutlet var coinCountView: RoundedView!
    @IBOutlet var containerView: UIView!
    
    var state: DragonShopItemState?
    var checkmarkBadge: UIButton?

    public override func awakeFromNib() {
        super.awakeFromNib()
        self.setupSubviews()
   }

    public func setup(with state: DragonShopItemState,
                      name: String?,
                      type: String?,
                      qty: Int? = nil,
                      xp: Int? = nil, style: DragonShopItemStyle) {
        self.state = state
        prepareForState(state, style: style)
        if state == .normal {
            coinImageView.image = UIImage.Colored.manenoMoney
        } else if state == .equipPoints {
            coinImageView.image = UIImage.Colored.manenoDiamond
        }
        switch style {
        case .normal:
            itemNameLabel.font = ManenoTextStyle.paragraphBold1.font
            itemNameLabel.text = name
            itemTypeLabel.text = type
            itemTypeLabel.font = ManenoTextStyle.paragraph4.font
        case .compact:
            itemNameLabel.font = ManenoTextStyle.paragraphBold2.font
            itemNameLabel.text = name
            itemTypeLabel.text = type
            itemTypeLabel.font =  ManenoTextStyle.paragraph4.font
        case .noLabel: break
        }
        
        if let qty = qty, qty > 0 {
            itemCountLabel.text = "+\(qty)"
            switch style {
            case .normal, .compact:
                itemCountLabel.font = ManenoTextStyle.subheading1.font
            case .noLabel:
                itemCountLabel.font = ManenoTextStyle.subheading2.font
            }
            itemCountView.isHidden = false
        } else {
            itemCountView.isHidden = true
        }
        
        if let xp = xp {
            coinCountLabel.text = "\(xp)"
            switch style {
            case .normal, .compact:
                coinCountLabel.font = UIFont.manenoBaloonOrSystem(of: 13.0)
            case .noLabel:
                coinCountLabel.font = UIFont.manenoBaloonOrSystem(of: 9.0)
            }
            coinCountLabel.isHidden = false
        } else {
            coinCountLabel.isHidden = true
        }
    }
    
    private func prepareForState(_ state: DragonShopItemState, style: DragonShopItemStyle) {
        switch state {
        case .non:
            itemImageView.isHidden = true
            switch style {
            case .compact, .normal:
                itemNameLabel.isHidden = true
            case .noLabel: break
            }
            itemCountView.isHidden = true
            coinImageView.isHidden = true
            coinCountView.isHidden = true
            checkmarkBadge?.isHidden = true
        case .normal:
            itemImageView.isHidden = false
            switch style {
            case .compact, .normal:
                itemNameLabel.isHidden = false
                itemTypeLabel.isHidden = true
            case .noLabel: break
            }
          
            itemCountView.isHidden = false
            coinImageView.isHidden = false
            coinCountView.isHidden = false
            checkmarkBadge?.isHidden = true
        case .purchased:
            itemImageView.isHidden = false
            switch style {
            case .compact, .normal:
                itemNameLabel.isHidden = false
                itemTypeLabel.isHidden = true
            case .noLabel: break
            }
           
            itemCountView.isHidden = true
            coinImageView.isHidden = true
            coinCountView.isHidden = true
            checkmarkBadge?.isHidden = false
        case .equipPoints:
            itemImageView.isHidden = false
            switch style {
            case .compact, .normal:
                itemNameLabel.isHidden = false
                itemTypeLabel.isHidden = true
            case .noLabel: break
            }
           
            itemCountView.isHidden = true
            coinImageView.isHidden = false
            coinCountView.isHidden = false
            checkmarkBadge?.isHidden = true
       }
    }
    
    public override func layoutSubviews() {
        superview?.layoutSubviews()
        contentView.addShadow()
    }
    
    private func setupSubviews() {
        
        containerView.layer.borderColor = UIColor.v2_manenoBlue2.cgColor
        containerView.layer.borderWidth = 3.0
        
        coinCountView.layer.borderColor = UIColor.v2_manenoVioletDark.cgColor
        coinCountView.layer.borderWidth = 1.0
        
        checkmarkBadge = UIButton.manenoButton(with: .checkWhiteGreen)
        checkmarkBadge?.isSelected = true
        containerView.addSubview(checkmarkBadge!)
        checkmarkBadge?.translatesAutoresizingMaskIntoConstraints = false
        checkmarkBadge?.isUserInteractionEnabled = false
        checkmarkBadge?.trailingAnchor.constraint(equalTo: coinCountView.trailingAnchor, constant: 0.0).isActive = true
        checkmarkBadge?.centerYAnchor.constraint(equalTo: coinImageView.centerYAnchor, constant: 0.0).isActive = true
        checkmarkBadge?.heightAnchor.constraint(equalTo: checkmarkBadge!.widthAnchor, multiplier: 1.0).isActive = true
        checkmarkBadge?.widthAnchor.constraint(equalTo: coinImageView.widthAnchor, multiplier: 1.1).isActive = true
    }
}
