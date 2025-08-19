//
//  ChildAccountCell.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 08.12.2022.
//

import UIKit

public class ChildAccountCell: UICollectionViewCell {
    private let userPicImageView = NetworkImageView()
    private let nameLabel = UILabel()

    private var imageURLTask: URLSessionDataTask?

    enum Constants: Equatable {
        case device(iphone: Bool)
        var imageHeight: CGFloat {
            return self == .device(iphone: true) ? 100.5 : 132.0
        }

        static var borderWidth = 5.0
        static var labelTopPadding = 10.0
    }

    public var isPhone = false {
        didSet {
            nameLabel.font  = isPhone ? ManenoTextStyle.paragraphBold1.font : ManenoTextStyle.button1.font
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
        userPicImageView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).imageHeight).isActive = true
        userPicImageView.heightAnchor.constraint(equalTo: userPicImageView.widthAnchor).isActive = true
        userPicImageView.topAnchor.constraint(equalTo: contentView.topAnchor).isActive = false

        userPicImageView.contentMode        = .scaleToFill
        userPicImageView.layer.cornerRadius = frame.height / 2
        userPicImageView.layer.borderWidth  = Constants.borderWidth
        userPicImageView.clipsToBounds = true
        userPicImageView.backgroundColor = .v2_manenoWhite

        userPicImageView.contentMode = .scaleAspectFill
        userPicImageView.addShadow()
    }

    private func setupTextLabel() {
        nameLabel.font  = isPhone ? ManenoTextStyle.paragraphBold1.font : ManenoTextStyle.button1.font
        nameLabel.textColor     = .v2_manenoWhite
        nameLabel.textAlignment = .center

        contentView.addSubview(nameLabel)
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.topAnchor.constraint(equalTo: userPicImageView.bottomAnchor, constant: Constants.labelTopPadding).isActive = true
        nameLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor).isActive = true
        nameLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor).isActive = true
        nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor).isActive = true
        updateBorderColor()
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
        userPicImageView.layer.cornerRadius = Constants.device(iphone: isPhone).imageHeight / 2
    }

    public override func prepareForReuse() {
        super.prepareForReuse()
        image = nil
        userURL = nil
        updateBorderColor()
    }

    private func updateBorderColor() {
        userPicImageView.layer.borderColor = UIColor.color(from: "#9FD3F0").cgColor
    }
}
