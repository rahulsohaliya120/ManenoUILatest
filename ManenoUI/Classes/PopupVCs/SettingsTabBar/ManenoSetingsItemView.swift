//
//  ManenoSetingsItemView.swift
//  ManenoUI
//
//  Created by Evgeniya on 31.07.2021.
//

import Foundation
import UIKit
import ManenoAccessibility

public class ManenoSetingsItemView: UIView {
    private lazy var defaultStackView: UIStackView = {
        return UIStackView(arrangedSubviews: [defaultImageView, defaultTextLabel])
    }()
    private lazy var selectedStackView: UIStackView = {
        return UIStackView(arrangedSubviews: [selectedImageView, selectedTextLabel])
    }()
    
    private let badgeView = UIView()
    
    private let defaultTextLabel = UILabel()
    private let selectedTextLabel = UILabel()

    private let defaultImageView = UIImageView()
    private let selectedImageView = UIImageView()

    public var defaultText: NSAttributedString? {
        set { defaultTextLabel.attributedText = newValue }
        get { defaultTextLabel.attributedText }
    }
    
    public var selectedText: NSAttributedString? {
        set { selectedTextLabel.attributedText = newValue }
        get { selectedTextLabel.attributedText }
    }
        
    public var defaultImage: UIImage? {
        set { defaultImageView.image = newValue }
        get { defaultImageView.image }
    }
    
    public var selectedImage: UIImage? {
        set { selectedImageView.image = newValue }
        get { selectedImageView.image }
    }
    
    public var defaultColor: UIColor? {
        set { defaultImageView.tintColor = newValue }
        get { defaultImageView.tintColor }
    }
    
    public var selectedColor: UIColor? {
        set { selectedImageView.tintColor = newValue }
        get { selectedImageView.tintColor }
    }
    
    public var isSelected: Bool = false {
        didSet {
            selectedStackView.isHidden = !isSelected
            defaultStackView.isHidden = isSelected
        }
    }
    
    public var badgeValue: String? {
        didSet {
            badgeView.isHidden = badgeValue == nil
            updateBadgeLayouts()
        }
    }
    
    public var badgeBorderColor: UIColor? {
        didSet {
            badgeView.layer.borderColor = badgeBorderColor?.cgColor
        }
    }
    
    init() {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        defaultImageView.contentMode = .scaleAspectFit
        selectedImageView.contentMode = .scaleAspectFit
        selectedImageView.tintColor = UIColor.red
        selectedStackView.isHidden = true
        
        defaultStackView.distribution = .fillProportionally
        defaultStackView.spacing = 8.0
        defaultStackView.axis = .vertical
        
        addSubview(defaultStackView)
        defaultStackView.translatesAutoresizingMaskIntoConstraints = false
        defaultStackView.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true
        defaultStackView.centerXAnchor.constraint(equalTo: self.centerXAnchor).isActive = true
        
        selectedStackView.distribution = .fillProportionally
        selectedStackView.spacing = 0
        selectedStackView.axis = .vertical
        
        addSubview(selectedStackView)
        selectedStackView.translatesAutoresizingMaskIntoConstraints = false
        selectedStackView.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true
        selectedStackView.centerXAnchor.constraint(equalTo: self.centerXAnchor).isActive = true
        
        badgeView.backgroundColor     = .v2_manenoBlueLight
        badgeView.layer.masksToBounds = true
        
        badgeView.isHidden = true
        badgeView.layer.borderColor = UIColor.v2_manenoGreyDark.cgColor
        addSubview(badgeView)
        
        updateBadgeLayouts()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        updateBadgeLayouts()
    }
    
    private func updateBadgeLayouts() {
        let badgeWidth: CGFloat = isSelected ? 25.0 : 10.0
        badgeView.layer.cornerRadius  = badgeWidth / 2
        badgeView.layer.borderWidth   = isSelected ? 4.0 : 2.0

        let stackView = isSelected ? selectedStackView : defaultStackView
        let originX = stackView.frame.maxX - badgeWidth - 20.0
        let originY = stackView.frame.minY
        badgeView.frame = CGRect(x: originX, y: originY, width: badgeWidth, height: badgeWidth)
    }
}
