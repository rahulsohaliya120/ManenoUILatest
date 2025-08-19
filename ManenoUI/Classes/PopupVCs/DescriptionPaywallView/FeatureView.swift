//
//  FeatureView.swift
//  ManenoUI
//
//  Created by Evgeniya on 27.03.2022.
//

import UIKit 

public class FeatureView: UIView {
    public struct FeatureModel {
        let name: String
        let icon: UIImage?
    }
    var isPhone: Bool = false
    private let nameLabel = UILabel()
    private let iconImageView = UIImageView()
    private let acceptImageView = UIImageView()
    private let contentStackView = UIStackView()
    private let model: FeatureModel?

    enum Constants: Equatable {
        case device(iphone: Bool)
        var nameFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraph6.font : ManenoTextStyle.paragraph4.font
        }
        
        var acceptImageViewSize: CGFloat {
            return self == .device(iphone: true) ? 15.0 : 25.0
        }
        
        var iconImageViewSize: CGFloat {
            return self == .device(iphone: true) ? 42.0 : 72.0
        }
        static let saleEdges = UIEdgeInsets(top: 2, left: 20, bottom: -2, right: -10)
        
    }
    
    public init(model: FeatureModel, isPhone: Bool) {
        self.isPhone = isPhone
        self.model = model
        super.init(frame: .zero)
        setupUI()
    }
    
    public override init(frame: CGRect) {
        self.model = nil
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        self.model = nil
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .clear
        
        setupStackView()
        setupTextLabel()
        setupImageViews()
    }
    
    private func setupStackView() {
        contentStackView.axis         = .horizontal
        contentStackView.distribution = .fill
        contentStackView.spacing      = 7.0
        contentStackView.alignment    = .center
        addSubview(contentStackView)
        contentStackView.translatesAutoresizingMaskIntoConstraints = false
        contentStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 17.0).isActive = true
        contentStackView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        contentStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -17.0).isActive = true
        
        
        contentStackView.addArrangedSubview(acceptImageView)
        contentStackView.addArrangedSubview(nameLabel)
        contentStackView.addArrangedSubview(iconImageView)
    }
    
    private func setupTextLabel() {
        let attributedText  = NSMutableAttributedString(string: model?.name ?? "")
        nameLabel.baselineAdjustment = .alignCenters
        nameLabel.textColor     = .v2_manenoTextPrimary
        nameLabel.font          = isPhone ? ManenoTextStyle.button2.font : ManenoTextStyle.button1.font
        nameLabel.numberOfLines = 0
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineHeightMultiple = 0.75
        attributedText.addAttributes([NSAttributedString.Key.paragraphStyle : paragraphStyle, NSAttributedString.Key.baselineOffset : -3], range: NSRange(location: 0, length: (model?.name ?? "").count))
        nameLabel.attributedText = attributedText
    }
    
    private func setupImageViews() {
        acceptImageView.image = .Colored.manenoPaywallCheckmark
        acceptImageView.translatesAutoresizingMaskIntoConstraints = false
        acceptImageView.heightAnchor.constraint(equalTo: acceptImageView.widthAnchor).isActive = true
        acceptImageView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).acceptImageViewSize).isActive = true
        
        iconImageView.image = model?.icon
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor).isActive = true
        iconImageView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).iconImageViewSize).isActive = true
    }
}
