//
//  ValidationErrorView.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 26.07.2021.
//

import Foundation
import UIKit

class ValidationErrorView: UIView {
    enum Constants {
        static let topOffset: CGFloat = 8.0
        static let sideOffset: CGFloat = 12.0
        static let iconHeight: CGFloat = 24.0
        static let minHorizontalSpacing: CGFloat = 8.0
    }
    
    let errorLabel: UILabel
    let errorIcon: UIImageView
    let stackView: UIStackView
    let containerView: UIView
    
    var errorMessage: String? {
        didSet {
            errorLabel.text = errorMessage
        }
    }
    
    public var errorIconHeight: CGFloat? {
        didSet {
            layoutSubviews()
        }
    }
    
    public var errorFont: UIFont? {
        didSet {
            errorLabel.font = errorFont
        }
    }

    override init(frame: CGRect) {
        let icon: UIImage? = UIImage.Colored.manenoCloseRed
        errorIcon = UIImageView(image: icon)
        errorLabel = UILabel(frame: .zero)
        stackView = UIStackView(frame: .zero)
        containerView = UIView(frame: .zero)
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        let icon: UIImage? = UIImage.Colored.manenoCloseRed
        errorIcon = UIImageView(image: icon)
        errorLabel = UILabel(frame: .zero)
        stackView = UIStackView(frame: .zero)
        containerView = UIView(frame: .zero)
        super.init(coder: coder)
        setupView()
    }
    
    override func layoutSubviews() {
        containerView.layer.cornerRadius = frame.size.height / 2.0
        containerView.clipsToBounds = true
        super.layoutSubviews()
    }
    
    func setupView() {
        backgroundColor = .clear
        addSubview(containerView)
        containerView.pinToSuperview()
        errorIcon.contentMode = .scaleAspectFit
        containerView.addSubview(stackView)
        stackView.pinToSuperview(with: UIEdgeInsets(top: Constants.topOffset, left: Constants.sideOffset, bottom: -Constants.topOffset, right: -Constants.sideOffset))

        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.spacing = Constants.minHorizontalSpacing
        stackView.alignment = .center
        
        errorLabel.setContentHuggingPriority(.required, for: .horizontal)
        errorLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        errorLabel.setContentHuggingPriority(.required, for: .vertical)
        errorLabel.setContentCompressionResistancePriority(.required, for: .vertical)
        errorLabel.numberOfLines = 0
        errorLabel.textColor = UIColor.v2_manenoRed
        
        errorIcon.heightAnchor.constraint(equalToConstant: Constants.iconHeight).isActive = true
        errorIcon.widthAnchor.constraint(equalToConstant: Constants.iconHeight).isActive = true
        
        stackView.addArrangedSubview(errorLabel)
        stackView.addArrangedSubview(errorIcon)
        
        containerView.backgroundColor = UIColor.v2_manenoLightRed
    }
}
