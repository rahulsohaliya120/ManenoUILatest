//
//  UserQuizView.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.12.2021.
//

import UIKit

public class UserQuizView: UIView {
    enum Constants {
        static let avatarSize = CGSize(width: 234.0, height: 242.0)
        static let quizSize   = CGSize(width: 286.0, height: 167.0)
    }
    private let userNetworkImageView = NetworkImageView(frame: CGRect(origin: .zero, size: Constants.avatarSize))
    private let quizItemView = QuizItemView(frame: CGRect(origin: .zero, size: Constants.quizSize))
    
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
        
        setupUserAvatarView()
        setupItemQuizView()
    }
    
    private func setupUserAvatarView() {
        userNetworkImageView.layer.borderWidth = 1.0
        userNetworkImageView.layer.borderColor = UIColor.white.cgColor
        userNetworkImageView.clipsToBounds = true
        userNetworkImageView.contentMode = .scaleAspectFit
        
        addSubview(userNetworkImageView)
        
        userNetworkImageView.image = UIImage.image(named: "manenoUI_signin_baby_dragon")
        userNetworkImageView.translatesAutoresizingMaskIntoConstraints = false
        userNetworkImageView.heightAnchor.constraint(equalToConstant: Constants.avatarSize.height).isActive = true
        userNetworkImageView.widthAnchor.constraint(equalToConstant: Constants.avatarSize.width).isActive = true
        userNetworkImageView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        userNetworkImageView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
    }
    
    private func setupItemQuizView() {
        quizItemView.arrowDirection = .left
        quizItemView.image          = UIImage.Colored.manenoFire
        quizItemView.title          = "Great!!!"
        quizItemView.subtitle       = "1/3 steps is almost done. You can complete the next now or later."
        addSubview(quizItemView)
        
        quizItemView.translatesAutoresizingMaskIntoConstraints = false
        quizItemView.heightAnchor.constraint(equalToConstant: Constants.quizSize.height).isActive = true
        quizItemView.widthAnchor.constraint(equalToConstant: Constants.quizSize.width).isActive = true
        quizItemView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        quizItemView.topAnchor.constraint(equalTo: topAnchor).isActive = true
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        userNetworkImageView.layer.cornerRadius = userNetworkImageView.bounds.width / 2
    }
}
