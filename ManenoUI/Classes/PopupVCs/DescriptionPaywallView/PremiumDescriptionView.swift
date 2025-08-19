//
//  PremiumDescriptionView.swift
//  ManenoUI
//
//  Created by Evgeniya on 26.03.2022.
//

import UIKit

public class PremiumDescriptionView: UIView {
    private let bgView = UIView()
    private let shadowView = UIView()

    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private lazy var descriptionFeatureView = FeaturesDescriptionsView(frame: .zero, isPhone: isPhone)
    var isPhone: Bool = false
    
    enum Constants: Equatable {
        case device(iphone: Bool)
        var buttonButtomConstant: CGFloat {
            return self == .device(iphone: true) ? -15.0 : -33.0
        }
        
        var descriptionFeatureViewTrailing: CGFloat {
            return self == .device(iphone: true) ? 10.0 : -10.0
        }
        
        var descriptionFeatureViewBottom: CGFloat {
            return self == .device(iphone: true) ? -10.0 : -27.0
        }
        
        var mainButtonSize: CGSize {
            return self == .device(iphone: true) ? CGSize(width: 170.0, height: 43.0): CGSize(width: 340.0, height: 74.0)
        }
    }
    
    var prefferedButtonFont: UIFont {
        return isPhone ? ManenoTextStyle.button2.font: ManenoTextStyle.button1.font
    }
    
    var buttonuttonConfig: BaseShapeButtonConfiguration {
        var config = BaseShapeButtonConfiguration.v2_greyOutline
        config.preferredFont = prefferedButtonFont
        return config
    }
    
    public var descriptionModels: [(String, UIImage?)]? {
        didSet {
            descriptionFeatureView.descriptionModels = descriptionModels
        }
    }
    
    lazy public var button = PrimaryButtonSmall(frame: .zero, configuration: buttonuttonConfig)

    public var title: String? {
        didSet{
            let attributedText  = NSMutableAttributedString(string: title ?? "")
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.lineHeightMultiple = 0.75
            attributedText.addAttributes([NSAttributedString.Key.paragraphStyle : paragraphStyle], range: NSRange(location: 0, length: (title ?? "").count))
            titleLabel.attributedText = attributedText
        }
    }
    
    public var titleColor: UIColor {
        set { titleLabel.textColor = newValue }
        get { titleLabel.textColor }
    }
    
    public var subtitle: String? {
        set { subtitleLabel.text = newValue }
        get { subtitleLabel.text }
    }

    public init(frame: CGRect, isPhone: Bool) {
        self.isPhone = isPhone
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .clear
        setupBackground()
        setupTextLabel()
        setupButton()
        setupDescriptionFeatureView()
    }
    
    private func setupTextLabel() {
        titleLabel.textColor     = .v2_manenoBlueLight
        titleLabel.font          = isPhone ? ManenoTextStyle.heading5.font : ManenoTextStyle.heading3.font
        titleLabel.numberOfLines = 0
        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 19.0).isActive = true
        titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 39.0).isActive = true

        subtitleLabel.textColor     = .v2_manenoTextPrimary
        subtitleLabel.font          =  isPhone ? ManenoTextStyle.paragraph3.font : ManenoTextStyle.subheading4.font
        subtitleLabel.numberOfLines = 0
        addSubview(subtitleLabel)
        
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 1.0).isActive = true
        subtitleLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor).isActive = true
        subtitleLabel.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }
    
    private func setupDescriptionFeatureView() {
        
        addSubview(descriptionFeatureView)
        descriptionFeatureView.translatesAutoresizingMaskIntoConstraints = false
        
        descriptionFeatureView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 10.0).isActive = true
        descriptionFeatureView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.75).isActive = true
        descriptionFeatureView.trailingAnchor.constraint(equalTo: subtitleLabel.trailingAnchor, constant: Constants.device(iphone: isPhone).descriptionFeatureViewTrailing).isActive = true
        descriptionFeatureView.bottomAnchor.constraint(equalTo: button.topAnchor, constant: Constants.device(iphone: isPhone).descriptionFeatureViewBottom).isActive = true
    }
    
    private func setupButton() {
        addSubview(button)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.bottomAnchor.constraint(equalTo: bottomAnchor, constant: Constants.device(iphone: isPhone).buttonButtomConstant).isActive = true
        button.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        button.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).mainButtonSize.height).isActive = true
        button.widthAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).mainButtonSize.width).isActive = true
    }
    
    private func setupBackground() {
        let edges = UIEdgeInsets(top: 5, left: 5, bottom: -5, right: -5)
        shadowView.backgroundColor = .clear
        bgView.backgroundColor = UIColor.color(from: "#FCF6D8")
        addSubview(shadowView)
        shadowView.pinToSuperview(with: edges)

        addSubview(bgView)
        bgView.pinToSuperview(with: edges)
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        bgView.cornerRadius(byRoundingCorners: [.allCorners], radius: 13.0)
        shadowView.addRoundedShadow(radius: 13.0)
    }
}
