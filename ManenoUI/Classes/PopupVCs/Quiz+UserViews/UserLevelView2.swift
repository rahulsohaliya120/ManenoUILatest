//
//  UserLevelView2.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.12.2021.
//

import UIKit

public class UserLevelView2: UIView {
    private let bgView = UIView()
    private let timeImageView = UIImageView()
    private let titleLabel        = UILabel()
    private let subtitleLabel     = UILabel()
    private let descriptionLabel  = UILabel()
    
    private let textStackView = UIStackView()
    private let timeStackView = UIStackView()

    private let checkmarkImageView = UIImageView()
    private let button = UIButton()
    private let applyButton = PrimaryButtonSmall(frame: CGRect(origin: .zero,
                                                               size: CGSize(width: 145.0, height: 43.0)))

    public weak var delegate: UserLevelViewDelegate?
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
    
    public var levelDescription: String? {
        set { descriptionLabel.text = newValue }
        get { descriptionLabel.text }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        setupBgView()
        setupStackViews()
        setupButton()
        setupCheckmark()
        setupTimeIcon()
        setupTextLabel()
        deselect()
        setOverlayButton()
    }
    
    private func setupBgView() {
        backgroundColor = .v2_manenoWhite
        bgView.backgroundColor = .v2_manenoWhite
        addSubview(bgView)
        let borderWidth: CGFloat = 3
        bgView.pinToSuperview(with: UIEdgeInsets(top: borderWidth, left: borderWidth,
                                                 bottom: -borderWidth, right: -borderWidth))
    }
    
    private func setupCheckmark() {
        checkmarkImageView.image = UIImage.Colored.manenoCheckOn
        addSubview(checkmarkImageView)
        checkmarkImageView.translatesAutoresizingMaskIntoConstraints = false
        checkmarkImageView.widthAnchor.constraint(equalToConstant: 40.0).isActive = true
        checkmarkImageView.heightAnchor.constraint(equalToConstant: 40.0).isActive = true
        checkmarkImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24.0).isActive = true
        checkmarkImageView.topAnchor.constraint(equalTo: topAnchor, constant: 24.0).isActive = true
    }
    
    private func setupTimeIcon() {
        timeImageView.image = UIImage.Colored.manenoHourglass
        timeImageView.translatesAutoresizingMaskIntoConstraints = false
        timeImageView.widthAnchor.constraint(equalToConstant: 44.0).isActive = true
        timeImageView.heightAnchor.constraint(equalToConstant: 44.0).isActive = true
        
        timeStackView.addArrangedSubview(timeImageView)
    }
    
    private func setupButton() {
        applyButton.setTitle("Apply", for: .normal)
        applyButton.isUserInteractionEnabled = false
        addSubview(applyButton)
        applyButton.translatesAutoresizingMaskIntoConstraints = false
        applyButton.widthAnchor.constraint(equalToConstant: 145.0).isActive = true
        applyButton.heightAnchor.constraint(equalToConstant: 43.0).isActive = true
        applyButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24.0).isActive = true
        applyButton.topAnchor.constraint(equalTo: topAnchor, constant: 24.0).isActive = true
    }
    
    private func setOverlayButton() {
        button.setTitle(nil, for: .normal)
        button.addTarget(self, action: #selector(onButton(_:)), for: .touchUpInside)
        addSubview(button)
        button.pinToSuperview()
    }
    
    @objc private func onButton(_ sender: UIButton) {
        delegate?.onViewTapped(self)
    }
    
    private func setupStackViews() {
        textStackView.axis         = .vertical
        textStackView.distribution = .fillProportionally
        textStackView.spacing      = 8.0
        textStackView.alignment    = .leading
        
        addSubview(textStackView)
        textStackView.translatesAutoresizingMaskIntoConstraints = false
        textStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -65.0).isActive = true
        textStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32.0).isActive = true
        textStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        
        timeStackView.axis         = .horizontal
        timeStackView.spacing      = 14.0
        
        textStackView.addArrangedSubview(timeStackView)
    }
    
    private func setupTextLabel() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = ManenoTextStyle.subheading3.font
        textStackView.addArrangedSubview(titleLabel)
        
        subtitleLabel.textColor = .v2_manenoTextPrimary
        subtitleLabel.font      = ManenoTextStyle.paragraph4.font
        timeStackView.addArrangedSubview(subtitleLabel)
        
        textStackView.addArrangedSubview(timeStackView)
        
        descriptionLabel.textColor     = .v2_manenoTextPrimary
        descriptionLabel.numberOfLines = 0
        descriptionLabel.font          = ManenoTextStyle.paragraph4.font
        textStackView.addArrangedSubview(descriptionLabel)
    }
    
    private func select() {
        backgroundColor = .v2_manenoBlueLight
        applyButton.isHidden = true
        checkmarkImageView.isHidden = false
    }
    
    private func deselect() {
        backgroundColor = .v2_manenoWhite
        applyButton.isHidden = false
        checkmarkImageView.isHidden = true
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
