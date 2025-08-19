//
//  AutocompleteFormButton.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 28.07.2021.
//

import Foundation
import UIKit

class AutocompleteFormButton: UIButton {
    var isEmailSuffix: Bool = false
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupAppearance()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupAppearance()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        setCornerRadius()
    }
    
    func setCornerRadius() {
        layer.cornerRadius = frame.size.height / 2
    }
    
    func setupAppearance() {
        backgroundColor = UIColor.v2_manenoBlueLight
        titleLabel?.font = ManenoTextStyle.subheading3.font
        setTitleColor(UIColor.v2_manenoAliceBlueText, for: .normal)
        translatesAutoresizingMaskIntoConstraints = false
        clipsToBounds = true
        contentEdgeInsets = UIEdgeInsets(top: 5, left: 18, bottom: 5, right: 18)
    }
}
