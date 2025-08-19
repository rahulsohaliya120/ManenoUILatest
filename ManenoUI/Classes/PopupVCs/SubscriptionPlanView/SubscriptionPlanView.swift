//
//  SubscriptionPlanView.swift
//  ManenoUI
//
//  Created by Evgeniya on 26.03.2022.
//

import UIKit

public protocol SubscriptionPlanDelegate: AnyObject {
    func onViewTapped(_ subscriptionView: UIView)
    func onInfoTapped(_ subscriptionView: UIView)
}

public class SubscriptionPlanView: UIView {
    private let bgView = UIView()
    private let contentStackView = UIStackView()
    private let subtitleStackView = UIStackView()

    private let button = UIButton()
    
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let saleLabel = UILabel()
    private let saleBgView = UIView()
    
    private let checkmarkImageView = UIImageView(image: .Colored.manenoCheckOn)
    private let defaultImageView  = UIImageView(image: .Colored.manenoCoint)
    
    public weak var delegate: SubscriptionPlanDelegate?
    var isPhone: Bool = false
    public var isSelected: Bool = false {
        didSet {
            guard isSelected != oldValue else { return }
            if isSelected {
                select()
            } else {
                deselect()
            }
        }
    }

    public var title: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public var subtitle: String? {
        set { subtitleLabel.text = newValue }
        get { subtitleLabel.text }
    }
    
    public var sale: String? {
        set {
            let isHiddenLabel = newValue == nil || newValue?.isEmpty == true
            saleBgView.isHidden = isHiddenLabel
            saleLabel.text = newValue
        }
        get { saleLabel.text }
    }
    
    enum Constants: Equatable {
        case device(iphone: Bool)
        
        var saleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.subheading5.font : ManenoTextStyle.subheading3.font
        }
     
        var subtitleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraph6.font : ManenoTextStyle.paragraph4.font
        }
        
        var imageViewSize: CGFloat {
            return self == .device(iphone: true) ? 25.0 : 40.0
        }
        
        var defaultImageViewLending: CGFloat {
            return self == .device(iphone: true) ? 15.0 : 27.0
        }
        
        var checkmarkImageViewTrailing: CGFloat {
            return self == .device(iphone: true) ? -15.0 : -27.0
        }
        
        var subtitleStackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 2.0 : 7.0
        }
       
        static let saleEdges = UIEdgeInsets(top: 2, left: 10, bottom: -2, right: -10)
    }
    
    public init(frame: CGRect, isPhone: Bool) {
        self.isPhone = isPhone
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        setupBgView()
        setupSaleViews()
        setupDefaultImageView()
        setupStackViews()
        setupTextLabel()
        setupCheckmarkImageView()
        deselect()
        setupButton()
    }
    
    private func setupBgView() {
        backgroundColor = .v2_manenoWhite
        bgView.backgroundColor = .v2_manenoWhite
        addSubview(bgView)
        let borderWidth: CGFloat = 2
        bgView.pinToSuperview(with: UIEdgeInsets(top: borderWidth, left: borderWidth,
                                                 bottom: -borderWidth, right: -borderWidth))
    }
    
    private func setupSaleViews() {
        saleBgView.backgroundColor = .v2_manenoOrange
        saleBgView.isHidden = true
        saleBgView.addSubview(saleLabel)
        saleLabel.pinToSuperview(with: Constants.saleEdges)
        
        let saleHeight = abs(Constants.saleEdges.top) + abs(Constants.saleEdges.bottom) + Constants.device(iphone: isPhone).saleFont.lineHeight
        saleBgView.layer.cornerRadius = saleHeight / 2

        subtitleStackView.addArrangedSubview(saleBgView)
    }
    
    private func setupButton() {
        button.setTitle(nil, for: .normal)
        button.addTarget(self, action: #selector(onButton(_:)), for: .touchUpInside)
        addSubview(button)
        button.pinToSuperview()
    }
    
    private func setupCheckmarkImageView() {
        addSubview(checkmarkImageView)
        checkmarkImageView.translatesAutoresizingMaskIntoConstraints = false
        checkmarkImageView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        checkmarkImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Constants.device(iphone: isPhone).checkmarkImageViewTrailing).isActive = true
        checkmarkImageView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).imageViewSize).isActive = true
        checkmarkImageView.heightAnchor.constraint(equalTo: checkmarkImageView.widthAnchor).isActive = true
    }
    
    private func setupDefaultImageView() {
        addSubview(defaultImageView)
        defaultImageView.translatesAutoresizingMaskIntoConstraints = false
        defaultImageView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        defaultImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.device(iphone: isPhone).defaultImageViewLending).isActive = true
        defaultImageView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).imageViewSize).isActive = true
        defaultImageView.heightAnchor.constraint(equalTo: defaultImageView.widthAnchor).isActive = true
    }
    
    @objc private func onButton(_ sender: UIButton) {
        delegate?.onViewTapped(self)
    }
    
    private func setupTextLabel() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = isPhone ? ManenoTextStyle.subheading2.font : ManenoTextStyle.subheading1.font
        contentStackView.addArrangedSubview(titleLabel)
        
        subtitleLabel.textColor = .v2_manenoTextPrimary
        subtitleLabel.font      = Constants.device(iphone: isPhone).subtitleFont
        subtitleStackView.addArrangedSubview(subtitleLabel)
        contentStackView.addArrangedSubview(subtitleStackView)
        
        saleLabel.textColor = .v2_manenoWhite
        saleLabel.font = Constants.device(iphone: isPhone).saleFont
    }
    
    private func setupStackViews() {
        contentStackView.axis         = .vertical
        contentStackView.distribution = .fillProportionally
        contentStackView.spacing      = 1.0
        contentStackView.alignment = .center
        
        addSubview(contentStackView)
        contentStackView.translatesAutoresizingMaskIntoConstraints = false
        contentStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        contentStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        
        subtitleStackView.axis         = .horizontal
        subtitleStackView.distribution = .fillProportionally
        subtitleStackView.spacing      = Constants.device(iphone: isPhone).subtitleStackViewSpacing
        subtitleStackView.alignment = .center
    }

    private func select() {
        backgroundColor = .v2_manenoBlueDark
        checkmarkImageView.isHidden = false
        transform = .identity
    }
    
    private func deselect() {
        backgroundColor = .v2_manenoWhite
        checkmarkImageView.isHidden = true
        transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
    }
    
    private func setupMask() {
        let bgPath1 = UIBezierPath.buttonPath(for: bounds.size, type: UIBezierPath.ControlType.textfield)
        
        let shapeMask1   = CAShapeLayer()
        shapeMask1.path  = bgPath1.cgPath
        shapeMask1.frame = bounds
        layer.mask = shapeMask1
        
        
        let bgPath2 = UIBezierPath.buttonPath(for: bgView.bounds.size, type: UIBezierPath.ControlType.textfield)
        
        let shapeMask2   = CAShapeLayer()
        shapeMask2.path  = bgPath2.cgPath
        shapeMask2.frame = bounds
        bgView.layer.mask = shapeMask2
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        setupMask()
    }
}
