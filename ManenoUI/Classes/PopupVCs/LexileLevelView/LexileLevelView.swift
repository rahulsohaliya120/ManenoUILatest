//
//  LexileLevelView.swift
//  ManenoUI
//
//  Created by Evgeniya on 20.12.2021.
//

import UIKit

public class LexileLevelView: UIView {
    private let bgView           = UIView()
    private let titleLabel       = UILabel()
    private let descriptionLabel = UILabel()
    private let button           = UIButton()
    private let infoButton       = UIButton()

    private let arrowImageView   = UIImageView()
    private let progressView = ManenoSleepProgressView(frame: CGRect(origin: .zero,
                                                                    size: CGSize(width: 21.0, height: 300.0)))
    public weak var delegate: UserLevelViewDelegate?

    public var isSelected: Bool = false /*{
       
        hide id to make animation smoothy
        didSet {
            guard isSelected != oldValue else { return }
            if isSelected {
                select()
            } else {
                deselect()
            }
        }
    }*/
    
    public var isInfoHidden: Bool {
        set { infoButton.isHidden = newValue }
        get { infoButton.isHidden }
    }
    
    public var title: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public var descriptionText: String? {
        set { descriptionLabel.text = newValue }
        get { descriptionLabel.text }
    }
    
    public var progress: CGFloat {
        set { progressView.progress = newValue }
        get { progressView.progress }
    }
    
    public var maxValue: Int? {
        set { progressView.max = newValue }
        get { progressView.max }
    }
    
    public var minValue: Int? {
        set { progressView.min = newValue }
        get { progressView.min }
    }
    
    public override var intrinsicContentSize: CGSize {
        if isSelected {
            return CGSize(width: 480, height: 245)
        } else {
            return CGSize(width: 480, height: 64)
        }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: CGRect(origin: .zero, size: CGSize(width: 480, height: 64)))
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .clear

        setupBgView()
        setupTitle()
        setupSlider()
        setupInfoButton()
        deselect()
        setOverlayButton()
    }
    
    private func setupInfoButton() {
        infoButton.isHidden = true
        infoButton.setImage(.Colored.manenoInfo, for: .normal)
        infoButton.addTarget(self, action: #selector(onInfo(_:)), for: .touchUpInside)
        bgView.addSubview(infoButton)
        infoButton.translatesAutoresizingMaskIntoConstraints = false
        
        infoButton.leadingAnchor.constraint(equalTo: titleLabel.trailingAnchor, constant: 10.0).isActive = true
        infoButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor).isActive = true
        infoButton.heightAnchor.constraint(equalToConstant: 24.0).isActive = true
        infoButton.widthAnchor.constraint(equalToConstant: 24.0).isActive = true 
    }
    
    private func setupSlider() {
        progressView.customPreffix = "LIX"
        bgView.addSubview(progressView)
        progressView.translatesAutoresizingMaskIntoConstraints = false
        
        progressView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -57.5).isActive  = true
        progressView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24.0).isActive = true
        progressView.centerXAnchor.constraint(equalTo: bgView.centerXAnchor).isActive          = true
    }
    
    private func setupTitle() {
        bgView.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24.0).isActive = true
        titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 16.0).isActive = true

        descriptionLabel.textColor = .v2_manenoTextPrimary
        descriptionLabel.font      = ManenoTextStyle.paragraph4.font
        bgView.addSubview(descriptionLabel)
        
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor).isActive = true
        descriptionLabel.bottomAnchor.constraint(equalTo: bgView.bottomAnchor, constant: -24.0).isActive = true
        
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = ManenoTextStyle.button1.font
        
        bgView.addSubview(arrowImageView)
        arrowImageView.addShadow()
        arrowImageView.translatesAutoresizingMaskIntoConstraints = false
        
        arrowImageView.heightAnchor.constraint(equalToConstant: 32.0).isActive = true
        arrowImageView.widthAnchor.constraint(equalToConstant: 32.0).isActive = true
        arrowImageView.topAnchor.constraint(equalTo: topAnchor, constant: 16.0).isActive = true
        arrowImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -25.0).isActive = true
    }
        
    private func setupBgView() {
        bgView.layer.cornerRadius = 16.0
        bgView.backgroundColor = .v2_manenoBlue
        addSubview(bgView)
        let borderWidth: CGFloat = 3
        bgView.pinToSuperview(with: UIEdgeInsets(top: borderWidth, left: borderWidth,
                                                 bottom: -borderWidth, right: -borderWidth))
    }
    
    private func setOverlayButton() {
        button.setTitle(nil, for: .normal)
        button.addTarget(self, action: #selector(onButton(_:)), for: .touchUpInside)
        addSubview(button)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        button.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        button.topAnchor.constraint(equalTo: topAnchor).isActive = true
        button.heightAnchor.constraint(equalToConstant: 64.0).isActive = true
        button.widthAnchor.constraint(equalToConstant: 64.0).isActive = true
    }
    
    @objc private func onButton(_ sender: UIButton) {
        delegate?.onViewTapped(self)
    }
    
    @objc private func onInfo(_ sender: UIButton) {
        delegate?.onInfoTapped(self)
    }
    
    public func select() {
        arrowImageView.image      = UIImage.Colored.manenoArrowUp
        progressView.alpha     = 1
        descriptionLabel.alpha = 1
    }
    
    public func deselect() {
        arrowImageView.image      = UIImage.Colored.manenoArrowDown
        progressView.alpha     = 0
        descriptionLabel.alpha = 0
    }
}
