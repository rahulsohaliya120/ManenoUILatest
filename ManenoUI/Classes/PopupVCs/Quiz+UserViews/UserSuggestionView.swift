//
//  UserSuggestionView.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.12.2021.
//

import UIKit

public class UserSuggestionView: UIView {
    enum Constants {
        static let titleStyle = ManenoTextStyle.heading4
        static let cornerRadius: CGFloat = 24.0
        static let avatarSize = CGSize(width: 107.0, height: 107.0)
    }
    private let textStackView = UIStackView()
    private let userNetworkImageView = NetworkImageView(frame: CGRect(origin: .zero, size: Constants.avatarSize))
    private let titleLabel    = UILabel()
    private let contentView   = UIView()
    
    public var url: URL? {
        set { userNetworkImageView.url = newValue }
        get { userNetworkImageView.url }
    }
    
    public var title: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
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
        backgroundColor = .clear
        setupContentView()
        setupUserViewView()
        setupTextLabel()
        setupStackView()
    }
    
    private func setupContentView() {
        contentView.layer.cornerRadius = Constants.cornerRadius
        contentView.backgroundColor = .v2_manenoWhite
        addSubview(contentView)
        
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.topAnchor.constraint(equalTo: topAnchor, constant: 53.0).isActive = true
        contentView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        contentView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        contentView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }
    
    private func setupStackView() {
        textStackView.axis         = .vertical
        textStackView.spacing      = 5.0
        textStackView.alignment    = .center
        
        addSubview(textStackView)
        textStackView.translatesAutoresizingMaskIntoConstraints = false
        textStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        textStackView.topAnchor.constraint(equalTo: topAnchor).isActive = true
    }
    
    private func setupTextLabel() {
        titleLabel.text      = "Alice McKinney"
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = Constants.titleStyle.font
            
        textStackView.addArrangedSubview(titleLabel)
    }
    
    private func setupUserViewView() {
        userNetworkImageView.url = URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci")
        userNetworkImageView.layer.borderWidth = 5.0
        userNetworkImageView.layer.borderColor = UIColor.v2_manenoBlueLight.cgColor
        userNetworkImageView.clipsToBounds = true
        
        userNetworkImageView.translatesAutoresizingMaskIntoConstraints = false
        userNetworkImageView.heightAnchor.constraint(equalToConstant: Constants.avatarSize.height).isActive = true
        userNetworkImageView.widthAnchor.constraint(equalToConstant: Constants.avatarSize.width).isActive = true
        
        textStackView.addArrangedSubview(userNetworkImageView)
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        userNetworkImageView.layer.cornerRadius = userNetworkImageView.bounds.width / 2
    }
}
