//
//  CustomPlanView.swift
//  ManenoUI
//
//  Created by Evgeniya on 23.12.2021.
//

import UIKit

public class CustomPlanView: UIView {
    private let bgView        = UIView()
    private let timeImageView = UIImageView()
    private let durationLabel = UILabel()
    private let titleLabel    = UILabel()

    private let checkmarkImageView = UIImageView()
    private let checkmarkButton    = UIButton()
    private let minusButton        = UIButton()
    private let plusButton         = UIButton()
    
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
    
    public var duration = 30 {
        didSet {
            durationText = "\(duration) min"
        }
    }
    
    private var durationText:  String? {
        set { durationLabel.text = newValue }
        get { durationLabel.text }
    }
    
    public override var intrinsicContentSize: CGSize {
        return CGSize(width: 579.0, height: 158.0)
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
        setupCheckmark()
        setupTextLabel()
        setupButton()
        deselect()
    }
    
    private func setupButton() {
        backgroundColor = .v2_manenoBlueLight
        checkmarkButton.addTarget(self, action: #selector(onCheckmarkTapped(_:)), for: .touchUpInside)
        
        checkmarkButton.isExclusiveTouch = true
        checkmarkButton.setTitle(nil, for: .normal)
        addSubview(checkmarkButton)
        
        checkmarkButton.translatesAutoresizingMaskIntoConstraints = false
        checkmarkButton.leadingAnchor.constraint(equalTo:leadingAnchor).isActive = true
        checkmarkButton.trailingAnchor.constraint(equalTo:titleLabel.trailingAnchor).isActive = true
        checkmarkButton.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        checkmarkButton.topAnchor.constraint(equalTo: topAnchor).isActive = true
        
        minusButton.addTarget(self, action: #selector(onMinusTapped(_:)), for: .touchUpInside)
        minusButton.setImage(.Fill.manenoCoinsMinus, for: .normal)
        addSubview(minusButton)
        minusButton.translatesAutoresizingMaskIntoConstraints = false
        minusButton.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        minusButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -148.0).isActive = true
        
        plusButton.addTarget(self, action: #selector(onPlusTapped(_:)), for: .touchUpInside)
        plusButton.setImage(.Fill.manenoCoinsPlus, for: .normal)
        addSubview(plusButton)
        plusButton.translatesAutoresizingMaskIntoConstraints = false
        plusButton.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        plusButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16.0).isActive = true
    }
    
    @objc private func onCheckmarkTapped(_ sender: UIButton) {
        isSelected = !isSelected
    }
    
    @objc private func onPlusTapped(_ sender: UIButton) {
        let newDuration = duration + 1
        duration = min(60, newDuration)
    }
    
    @objc private func onMinusTapped(_ sender: UIButton) {
        let newDuration = duration - 1
        duration = max(1, newDuration)
    }

    private func setupCheckmark() {
        addSubview(checkmarkImageView)

        checkmarkImageView.contentMode = .center
        checkmarkImageView.translatesAutoresizingMaskIntoConstraints = false
        checkmarkImageView.leadingAnchor.constraint(equalTo:leadingAnchor, constant: 26.0).isActive = true
        checkmarkImageView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        checkmarkImageView.widthAnchor.constraint(equalToConstant: 30.0).isActive = true
        checkmarkImageView.heightAnchor.constraint(equalToConstant: 30.0).isActive = true
    }
    
    private func setupBgView() {
        backgroundColor        = .v2_manenoWhite
        bgView.backgroundColor = .v2_manenoWhite
        addSubview(bgView)
        let borderWidth: CGFloat = 3
        bgView.pinToSuperview(with: UIEdgeInsets(top: borderWidth, left: borderWidth,
                                                 bottom: -borderWidth, right: -borderWidth))
    }
    
    private func setupTextLabel() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = ManenoTextStyle.subheading3.font
        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor,constant: 64.0).isActive = true
        titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        
        durationLabel.textColor = .v2_manenoBlueDark
        durationLabel.font      = ManenoTextStyle.paragraph4.font
        durationLabel.text      = "\(duration) min"
        addSubview(durationLabel)
        durationLabel.translatesAutoresizingMaskIntoConstraints = false
        durationLabel.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        durationLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -72.0).isActive = true
    }
    
    private func select() {
        bgView.backgroundColor   = .v2_manenoBlue
        titleLabel.textColor     = .v2_manenoTextPrimary
        checkmarkImageView.image = .Dashboard.manenoCheckmark
        
        minusButton.isHidden   = false
        plusButton.isHidden    = false
        durationLabel.isHidden = false
    }
    
    private func deselect() {
        bgView.backgroundColor   = .v2_manenoWhite
        titleLabel.textColor     = .v2_manenoGreyDark
        checkmarkImageView.image = .Dashboard.manenoCheckboxBorder
        
        minusButton.isHidden   = true
        plusButton.isHidden    = true
        durationLabel.isHidden = true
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
