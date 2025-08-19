//
//  UserLevelView.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.12.2021.
//

import UIKit

public protocol UserLevelViewDelegate: AnyObject {
    func onViewTapped(_ userView: UIView)
    func onInfoTapped(_ userView: UIView)
}

public class UserLevelView: UIView {
    private let bgView = UIView()
    private let textStackView = UIStackView()
    private let fireStackView = UIStackView()
    private let button = UIButton()
    
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    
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
    public var count: Int = 1 {
        didSet {
            setupFireViews()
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
        setupFireViews()
        setupTextLabel()
        deselect()
        setupButton()
    }
    
    private func setupBgView() {
        backgroundColor = .v2_manenoWhite
        bgView.backgroundColor = .v2_manenoWhite
        addSubview(bgView)
        let borderWidth: CGFloat = 3
        bgView.pinToSuperview(with: UIEdgeInsets(top: borderWidth, left: borderWidth,
                                                 bottom: -borderWidth, right: -borderWidth))
    }
    
    private func setupButton() {
        button.setTitle(nil, for: .normal)
        button.addTarget(self, action: #selector(onButton(_:)), for: .touchUpInside)
        addSubview(button)
        button.pinToSuperview()
    }
    
    @objc private func onButton(_ sender: UIButton) {
        delegate?.onViewTapped(self)
    }
    
    private func setupFireViews() {
       _ = fireStackView.arrangedSubviews.map({ $0.removeFromSuperview() })
         for _ in 0..<count {
            addDefaultImage()
        }
    }
    
    private func setupTextLabel() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = ManenoTextStyle.button1.font
        textStackView.addArrangedSubview(titleLabel)
        
        subtitleLabel.textColor = .v2_manenoTextPrimary
        subtitleLabel.font      = ManenoTextStyle.paragraph4.font
        textStackView.addArrangedSubview(subtitleLabel)
    }
    
    private func setupStackViews() {
        textStackView.axis         = .vertical
        textStackView.distribution = .fillProportionally
        textStackView.spacing      = 1.0
        textStackView.alignment = .leading
        
        addSubview(textStackView)
        textStackView.translatesAutoresizingMaskIntoConstraints = false
        textStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24.0).isActive = true
        textStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        
        fireStackView.axis         = .horizontal
        fireStackView.distribution = .fillEqually
        fireStackView.spacing      = 28.0
        
        addSubview(fireStackView)
        fireStackView.translatesAutoresizingMaskIntoConstraints = false
        fireStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24.0).isActive = true
        fireStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
    }
    
    private func addDefaultImage() {
        let image = UIImage.Colored.manenoFire
        let imageView = UIImageView(image: image)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 40.0).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 40.0).isActive = true
        
        fireStackView.addArrangedSubview(imageView)
    }
    
    private func addCheckmark() {
        let image = UIImage.Colored.manenoCheckOn
        let imageView = UIImageView(image: image)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 40.0).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 40.0).isActive = true

        fireStackView.addArrangedSubview(imageView)
    }
    
    private func removeLastSubviewIfNeeded() {
        guard isSelected == false, fireStackView.arrangedSubviews.count >= count else { return }
        
        let lastView = fireStackView.arrangedSubviews[fireStackView.arrangedSubviews.count - 1]
        lastView.removeFromSuperview()
    }
    
    private func select() {
        backgroundColor = .v2_manenoBlueLight
        if fireStackView.arrangedSubviews.count <= count {
            addCheckmark()
        }
    }
    
    private func deselect() {
        backgroundColor = .v2_manenoWhite
        removeLastSubviewIfNeeded()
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
