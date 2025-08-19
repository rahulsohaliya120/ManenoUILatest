//
//  PopupEquipmentView.swift
//  lottie-ios
//
//  Created by Evgeniya on 29.12.2021.
//

import UIKit
import ManenoAccessibility

public class PopupEquipmentView: UIView {
    private let titleLabel    = UILabel()
    private let subtitleLabel = UILabel()
    private let priceLabel    = UILabel()
    
    private let descriptionImageView = UIImageView()
    private let itemImageView = UIImageView()
    private let descriptionLabel = UILabel()
    private let errorLabel = UILabel()
    private let itemDescriptionLabel = UILabel()
    private let swipeButton = UnlockButton()
    private let buyButton: PrimaryButtonSmall
    private let textStackView         = UIStackView()
    private let itemStackView = UIStackView()
    private let descriptionsStackView = UIStackView()
    private let descriptionContainerStackView = UIStackView()
    private let buttonsStackView      = UIStackView()
    
    private var iconWidthConstrant: NSLayoutConstraint? = nil
    private var itemIconWidthConstrant: NSLayoutConstraint? = nil
    
    private var descriptionHeight : CGFloat = 146.0
    private var itemDescriptionHeight : CGFloat = 100.0
    
    private enum Constants {
        static var leading : CGFloat {
            return FontMetrics.scaler > 1.3 ? 2.0 : 32.0
        }
        static let descriptionSpacing: CGFloat = 8.0
        static let contentSpacing: CGFloat = 12.0
        static let coinHeight : CGFloat = 36.0
        static let coinWidth : CGFloat = 30.0
        static let longSpacing: CGFloat = 50.0
        
        static let itemImageHeight: CGFloat = 100.0
        static let itemDescriptionLabelHorizontalCompressionResistancePriority = UILayoutPriority(999)
    }
    
    private enum ConstantsPhone {
        static var leading : CGFloat = 12.0
        static let longSpacing: CGFloat = 12.0
    }
    
    private var imageURLTask: URLSessionDataTask?
    
    public var title: String? {
        set {
            let attributedString = NSMutableAttributedString(string: newValue ?? "")
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.lineHeightMultiple = 0.8
            attributedString.addAttributes([.paragraphStyle: paragraphStyle], range: NSMakeRange(0, attributedString.length))
            titleLabel.attributedText = attributedString
        }
        get { titleLabel.text }
    }
    
    public var subtitle: String? {
        set { subtitleLabel.text = newValue }
        get { subtitleLabel.text }
    }
    
    public var generalDescription: String? {
        set { descriptionLabel.text = newValue }
        get { descriptionLabel.text }
    }
    
    public var itemDescription: String? {
        set { itemDescriptionLabel.text = newValue }
        get { itemDescriptionLabel.text }
    }

    public var errorText: String? {
        didSet {
            errorLabel.text = errorText
            errorLabel.isHidden = errorText == nil
        }
    }
    
    public var itemImageUrl: URL? {
        didSet {
            imageURLTask?.cancel()
            if let url = itemImageUrl {
                imageURLTask = ImageService.image(from: url) { [weak self] img in
                    DispatchQueue.executeInMainThread {
                        self?.itemImageView.image = img
                    }
                }
            } else {
                itemImageView.image = nil
            }
        }
    }
    
    public var descriptionImage: UIImage? {
        set { descriptionImageView.image = newValue }
        get { descriptionImageView.image }
    }
    
    public var buyButtonTitle: String? {
        set { buyButton.setTitle(newValue, for: .normal) }
        get { buyButton.title(for: .normal) }
    }
    
    public var unlockText: String? {
        set { if let text = newValue { swipeButton.text = text} }
        get { swipeButton.text }
    }
    var isPhone = false
    
    public var priceType: PriceType = .non {
        didSet {
            switch priceType {
            case .non:
                return
            case .item(let image):
                self.descriptionImage = image
                return
            case .coins(let value, let errorMessage):
                self.priceLabel.text = value
                self.descriptionImage = UIImage.Colored.manenoMoney
                self.swipeButton.isEnabled = errorMessage == nil
                self.errorText = errorMessage
            case .gems(let value, let errorMessage):
                self.priceLabel.text = value
                self.descriptionImage = UIImage.Colored.manenoDiamond
                self.swipeButton.isEnabled = errorMessage == nil
                self.errorText = errorMessage
            }
            
            iconWidthConstrant?.constant = Constants.coinHeight
            descriptionsStackView.insertArrangedSubview(priceLabel, at: 1)
        }
    }
    
    required init?(coder: NSCoder) {
        let defaultConfig = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                          gradientColors: [UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark),
                                                                           UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark)],
                                                          preferredFont:  ManenoTextStyle.button1.font,
                                                          fontColor: UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoWhite),
                                                          borderWidth: 0.0, showShadow: false)
        self.buyButton = PrimaryButtonSmall(frame: CGRect(origin: .zero,
                                                                size: CGSize(width: 230.0, height: 63.0)), configuration: defaultConfig)
        super.init(coder: coder)
        setup()
    }
    
    public init(frame: CGRect, isPhone: Bool) {
        let defaultConfig = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                          gradientColors: [UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark),
                                                                           UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark)],
                                                         preferredFont: isPhone ? ManenoTextStyle.button2.font : ManenoTextStyle.button1.font,
                                                          fontColor: UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoWhite),
                                                          borderWidth: 0.0, showShadow: false)
        self.buyButton = PrimaryButtonSmall(frame: CGRect(origin: .zero,
                                                                size: CGSize(width: 230.0, height: 63.0)), configuration: defaultConfig)
        self.isPhone = isPhone
        super.init(frame: .zero)
        setup()
    }
    
    private func setup() {
        setupBgView()
        setupStackViews()
        setupTextLabel()
        setupDescription()
        setupButtons()
        
        // hide coming elements
        hideComingElements()
    }
    
    private func hideComingElements() {
        subtitleLabel.isHidden = true
        buyButton.isHidden = true
    }
    
    private func setupBgView() {
        clipsToBounds   = false
        backgroundColor = .clear
    }
    
    private func setupStackViews() {

        descriptionContainerStackView.axis      = .vertical
        descriptionContainerStackView.alignment = .fill
        descriptionContainerStackView.spacing   = Constants.contentSpacing

        descriptionsStackView.axis      = .horizontal
        descriptionsStackView.alignment = .center
        descriptionsStackView.spacing   = Constants.descriptionSpacing
        
        itemStackView.axis      = .horizontal
        itemStackView.alignment = .center
        itemStackView.spacing   = Constants.descriptionSpacing
        
        addSubview(descriptionContainerStackView)
        descriptionContainerStackView.translatesAutoresizingMaskIntoConstraints = false
        descriptionContainerStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        let leading = isPhone ? ConstantsPhone.leading : Constants.leading
        descriptionContainerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: leading).isActive = true

        descriptionsStackView.translatesAutoresizingMaskIntoConstraints = false
        descriptionContainerStackView.addArrangedSubview(descriptionsStackView)

        textStackView.axis         = .vertical
        textStackView.distribution = .fill
        textStackView.spacing      = 10.0
        textStackView.alignment    = .leading
        
        addSubview(textStackView)
        textStackView.translatesAutoresizingMaskIntoConstraints = false
        textStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        textStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: leading).isActive = true
        let spacing = isPhone ? ConstantsPhone.longSpacing : Constants.longSpacing
        textStackView.topAnchor.constraint(equalTo: topAnchor, constant: leading).isActive = true
        textStackView.bottomAnchor.constraint(equalTo: descriptionContainerStackView.topAnchor, constant: -spacing).isActive = true
        
        buttonsStackView.axis         = .vertical
        buttonsStackView.distribution = .fillEqually
        buttonsStackView.spacing      = 28.0
        
        addSubview(buttonsStackView)
        buttonsStackView.translatesAutoresizingMaskIntoConstraints = false
        buttonsStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        buttonsStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: leading).isActive = true
        buttonsStackView.topAnchor.constraint(equalTo: descriptionContainerStackView.bottomAnchor, constant: spacing).isActive = true
        buttonsStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -leading).isActive = true
    }
    
    private func setupDescription() {
        descriptionImageView.contentMode = .scaleAspectFit
        descriptionImageView.translatesAutoresizingMaskIntoConstraints = false
        iconWidthConstrant = descriptionImageView.widthAnchor.constraint(equalToConstant: descriptionHeight)
        iconWidthConstrant?.isActive = true
        
        descriptionsStackView.addArrangedSubview(descriptionImageView)

        priceLabel.textColor = .v2_manenoTextPrimary
        priceLabel.font      = isPhone ? ManenoTextStyle.paragraph3.font: ManenoTextStyle.paragraph1.font
        priceLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: Constants.coinWidth).isActive = true

        descriptionLabel.textColor = .v2_manenoTextPrimary
        descriptionLabel.font      = isPhone ? ManenoTextStyle.paragraph5.font : ManenoTextStyle.paragraph4.font
        descriptionLabel.numberOfLines = 0
        descriptionsStackView.addArrangedSubview(descriptionLabel)

        errorLabel.textColor = .v2_manenoRed
        errorLabel.font      = isPhone ? ManenoTextStyle.paragraphBold4.font : ManenoTextStyle.paragraphBold3.font
        errorLabel.numberOfLines = 0
        descriptionContainerStackView.addArrangedSubview(errorLabel)
        errorLabel.isHidden = true
    }

    private func setupButtons() {
        buttonsStackView.addArrangedSubview(swipeButton)
        buttonsStackView.addArrangedSubview(buyButton)
    }
    
    private func setupTextLabel() {
        titleLabel.textColor     = .v2_manenoTextPrimary
        titleLabel.font          = isPhone ? ManenoTextStyle.heading5.font : ManenoTextStyle.heading3.font
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center
        textStackView.addArrangedSubview(titleLabel)
        
        itemDescriptionLabel.textColor = .v2_manenoTextPrimary
        itemDescriptionLabel.font      = isPhone ? ManenoTextStyle.paragraph5.font : ManenoTextStyle.paragraph4.font
        itemDescriptionLabel.numberOfLines = 0
        itemDescriptionLabel.setContentCompressionResistancePriority(Constants.itemDescriptionLabelHorizontalCompressionResistancePriority, for: .horizontal)
        
        subtitleLabel.textColor = .v2_manenoBlueLight
        subtitleLabel.font      = isPhone ? ManenoTextStyle.subheading6.font : ManenoTextStyle.subheading4.font
        textStackView.addArrangedSubview(subtitleLabel)
        
        itemImageView.contentMode = .scaleAspectFit
        itemImageView.translatesAutoresizingMaskIntoConstraints = false
        itemImageView.heightAnchor.constraint(equalToConstant: Constants.itemImageHeight).isActive = true
        
        itemIconWidthConstrant = itemImageView.widthAnchor.constraint(equalToConstant: itemDescriptionHeight)
        itemIconWidthConstrant?.isActive = true
        itemStackView.addArrangedSubview(itemImageView)
        itemStackView.addArrangedSubview(itemDescriptionLabel)
        textStackView.addArrangedSubview(itemStackView)
    }
    
    public func addUnlockTarget(_ target: AnyObject?, selector: Selector) {
        swipeButton.addTarget(target, action: selector)
    }
}
