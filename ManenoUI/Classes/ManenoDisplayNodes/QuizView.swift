//
//  QuizView.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 14.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit

public class QuizView: UIImageView {
    private var titleLabel = UILabel()

    public let style = ManenoTextStyle.custom(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite, font: ManenoTextStyle.button1.font)
    
    public var title: String? {
        didSet { titleLabel.text = title }
    }
    
    public var cornerRadius: CGFloat = 21.0 {
        didSet { setupLabel() }
    }

    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    public override init(image: UIImage?) {
        super.init(image: image)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        layer.cornerRadius   = cornerRadius
        titleLabel.font      = style.font
        titleLabel.textColor = style.color
        setupLabel()
    }

    private func setupLabel() {
        layer.cornerRadius  = cornerRadius
        layer.masksToBounds = true
        
        titleLabel.removeFromSuperview()
        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor, constant: -16).isActive = true
        bottomAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8).isActive = true
    }
}
