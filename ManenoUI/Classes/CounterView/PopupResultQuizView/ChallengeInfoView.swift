//
//  ChallengeInfoView.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.11.2021.
//

import UIKit

public class ChallengeInfoView: UIView {
    private let imageView = UIImageView(frame: CGRect(origin: .zero,
                                                      size: CGSize(width: 60.0, height: 60.0)))
    private let staticStyleStyle = ManenoTextStyle.paragraphBold3
    private let statusStyle      = ManenoTextStyle.paragraph5
    private let titleStyle       = ManenoTextStyle.subheading1
    
    private let titleLabel  = UILabel()
    private let statusLabel = UILabel()
    private let timeLabel   = UILabel()
    private let coinsLabel  = UILabel()
    
    fileprivate let separatorView = UIView()
    
    enum Constants {
        static let topImageInset: CGFloat = 14.0
        static let imageSize = CGSize(width: 130.0, height: 119.49)
    }

    var statusText: String? {
        set { statusLabel.text = newValue }
        get { statusLabel.text }
    }
    
    var timeText: String? {
        set { timeLabel.text = newValue }
        get { timeLabel.text }
    }
    
    var coinsText: String? {
        set { coinsLabel.text = newValue }
        get { coinsLabel.text }
    }
    
    var image: UIImage? {
        set { imageView.image = newValue }
        get { imageView.image }
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    public override var intrinsicContentSize: CGSize {
        let height = Constants.topImageInset * 2 + Constants.imageSize.height
        let width = super.intrinsicContentSize.width
        return CGSize(width: width, height: height)
    }
    
    private func setupUI() {
        let staticStatusLabel  = UILabel()
        staticStatusLabel.font = staticStyleStyle.font
        staticStatusLabel.text = "Status: "
        
        statusLabel.text = "Accepted"
        statusLabel.font = statusStyle.font
        
        let statusStack  = UIStackView()
        statusStack.axis = .horizontal
        statusStack.addArrangedSubview(staticStatusLabel)
        statusStack.addArrangedSubview(statusLabel)
        
        titleLabel.text = "Challenge Name"
        titleLabel.font = titleStyle.font
        
        let titleStack  = UIStackView()
        titleStack.axis = .vertical
        titleStack.addArrangedSubview(titleLabel)
        titleStack.addArrangedSubview(statusStack)
        
        addSubview(titleStack)
        titleStack.translatesAutoresizingMaskIntoConstraints = false
        titleStack.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        
        imageView.backgroundColor = .blue
        imageView.layer.cornerRadius  = 21.0
        imageView.layer.masksToBounds = true

//add shadow with corner radius
        addSubview(imageView)

        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.heightAnchor.constraint(equalToConstant: Constants.imageSize.height).isActive = true
        imageView.widthAnchor.constraint(equalToConstant: Constants.imageSize.width).isActive = true

        imageView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        imageView.trailingAnchor.constraint(equalTo: titleStack.leadingAnchor, constant: -20.0).isActive = true

        imageView.topAnchor.constraint(equalTo: titleStack.topAnchor,
                                       constant: Constants.topImageInset).isActive = true
        imageView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        
        let timeImageView = UIImageView(image: UIImage.Colored.manenoTime)
        
        let leftContentStack  = UIStackView()
        leftContentStack.axis = .horizontal
        leftContentStack.addArrangedSubview(timeImageView)
        leftContentStack.addArrangedSubview(timeLabel)

        let coinsImageView = UIImageView(image: UIImage.Colored.manenoCoins)
        
        let rightContentStack  = UIStackView()
        rightContentStack.axis = .horizontal
        rightContentStack.addArrangedSubview(coinsImageView)
        rightContentStack.addArrangedSubview(coinsLabel)
        
        let contentStack     = UIStackView()
        contentStack.axis    = .horizontal
        contentStack.spacing = 10.0
        contentStack.addArrangedSubview(leftContentStack)
        contentStack.addArrangedSubview(rightContentStack)
        
        addSubview(contentStack)
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        contentStack.leadingAnchor.constraint(equalTo: titleStack.leadingAnchor).isActive = true
        contentStack.bottomAnchor.constraint(equalTo: imageView.bottomAnchor,
                                             constant: Constants.topImageInset).isActive = true
        
        separatorView.backgroundColor = .v2_manenoBlueDark
        addSubview(separatorView)
        separatorView.translatesAutoresizingMaskIntoConstraints = false
        let separatorHeight: CGFloat = 1 / UIScreen.main.scale
        separatorView.heightAnchor.constraint(equalToConstant: separatorHeight).isActive = true
        separatorView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        separatorView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        separatorView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }
}
