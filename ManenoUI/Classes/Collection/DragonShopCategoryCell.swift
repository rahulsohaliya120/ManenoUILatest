//
//  DragonItemCell.swift
//  ManenoUI
//
//  Created by tvision251 on 08.03.22.
//  Copyright © 2022 Knowlge Aps. All rights reserved.
//

import UIKit
import Foundation

public enum DragonShopCategoryState {
    case non
    case selected
    case unselected
}

public class DragonShopCategoryCell: UICollectionViewCell {
    
    @IBOutlet var containerView: UIView!
    @IBOutlet public var categoryImageView: UIImageView!
    @IBOutlet var categoryNameLabel: UILabel!
    @IBOutlet var unselectedMaskView: UIView!
    
    var state: DragonShopCategoryState?
    var isPhone: Bool = false
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
    }
        
    public override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    public override func prepareForReuse() {
        super.prepareForReuse()
        categoryImageView.image = nil
    }

    public func setup(with state: DragonShopCategoryState,
                      name: String?, isPhone: Bool) {
        self.state = state
        self.isPhone = isPhone
        categoryNameLabel.textColor = UIColor.v2_manenoWhite
        categoryNameLabel.font = isPhone ? ManenoTextStyle.button2.font : ManenoTextStyle.button1.font
        categoryNameLabel.text = name
        categoryImageView.contentMode = .scaleAspectFit
        categoryImageView.isUserInteractionEnabled = false
        prepareForState(state)
    }

    public override var isSelected: Bool {
        didSet {
            categoryImageView.isHighlighted = isSelected
        }
    }

    private func prepareForState(_ state: DragonShopCategoryState) {
        switch state {
        case .non:
            containerView.isHidden = true
            categoryImageView.isHidden = true
            categoryNameLabel.isHidden = true
            unselectedMaskView.isHidden = true
        case .selected:
            containerView.isHidden = false
            categoryImageView.isHidden = false
            categoryNameLabel.isHidden = false
            unselectedMaskView.isHidden = true
        case .unselected:
            containerView.isHidden = false
            categoryImageView.isHidden = false
            categoryNameLabel.isHidden = false
            unselectedMaskView.isHidden = true
        }
    }
}
