//
//  AssociatedAccountCell.swift
//  ManenoUI
//
//  Created by Evgeniya on 07.04.2022.
//

import UIKit

public class AssociatedAccountCell: UICollectionViewCell {
    private let userPicImageView = NetworkImageView()
    private let nameLabel = UILabel()

    private var imageURLTask: URLSessionDataTask?
    
    enum Constraints: Equatable {
        case device(iphone: Bool)
            var imageHeight: CGFloat {
                return self == .device(iphone: true) ? 52.5 : 100.0
            }
    }
    
    public var isPhone = false {
        didSet {
            nameLabel.font  = isPhone ? ManenoTextStyle.subheading5.font : ManenoTextStyle.subheading3.font
            setupUserImage()
        }
    }
    
    public var userURL: URL? {
        didSet {
            imageURLTask?.cancel()
            if let url = userURL {
                imageURLTask = ImageService.image(from: url) { [weak self] img in
                    DispatchQueue.executeInMainThread {
                        self?.userPicImageView.image = img
                        self?.updateBorderColor()
                    }
                }
            } else {
                userPicImageView.image = nil
                updateBorderColor()
            }
        }
    }
    
    public var userName: String? {
        set { nameLabel.text = newValue }
        get { nameLabel.text }
    }
    
    public var image: UIImage? {
        set {
            imageURLTask?.cancel()
            userPicImageView.image = newValue
            updateBorderColor()
        }
        get { userPicImageView.image }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    init() {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .clear
        setupUserImage()
        setupTextLabel()
    }
    
    private func setupUserImage() {
        contentView.addSubview(userPicImageView)
        userPicImageView.translatesAutoresizingMaskIntoConstraints = false
        userPicImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor).isActive = true
        userPicImageView.heightAnchor.constraint(equalToConstant: Constraints.device(iphone: isPhone).imageHeight).isActive = true
        userPicImageView.heightAnchor.constraint(equalTo: userPicImageView.widthAnchor).isActive = true
        userPicImageView.topAnchor.constraint(equalTo: contentView.topAnchor).isActive = false
        
        userPicImageView.contentMode        = .scaleToFill
        userPicImageView.layer.cornerRadius = frame.height / 2
        userPicImageView.layer.borderWidth  = 3.0
        userPicImageView.clipsToBounds = true
        
        userPicImageView.contentMode = .scaleAspectFill
        userPicImageView.addShadow()
    }
    
    private func setupTextLabel() {
        nameLabel.font          = isPhone ? ManenoTextStyle.subheading5.font : ManenoTextStyle.subheading3.font
        nameLabel.textColor     = .v2_manenoTextPrimary
        nameLabel.textAlignment = .center
        
        contentView.addSubview(nameLabel)
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.topAnchor.constraint(equalTo: userPicImageView.bottomAnchor, constant: 5.0).isActive = true
        nameLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor).isActive = true
        nameLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor).isActive = true
        nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor).isActive = true
        updateBorderColor()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        userPicImageView.layer.cornerRadius = Constraints.device(iphone: isPhone).imageHeight / 2
    }
    
    public override func prepareForReuse() {
        super.prepareForReuse()
        image = nil
        userURL = nil
        updateBorderColor()
    }
    
    private func updateBorderColor() {
        if userURL == nil {
            userPicImageView.layer.borderColor = UIColor.clear.cgColor
        } else {
            userPicImageView.layer.borderColor = UIColor.v2_manenoBlueLight.cgColor
        }
    }
}
