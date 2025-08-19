//
//  ChallengeCell.swift
//  ManenoUI
//
//  Created by Evgeniya on 13.12.2021.
//

import UIKit

public class ChallengeCell: UITableViewCell {
    private var imageURLTask: URLSessionDataTask?
    @IBOutlet private weak var bgView: UIView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var userPicImageView: NetworkImageView!
    
    private lazy var challengeButton: UIButton = {
        let challengeButton = PrimaryButtonSmall(frame: CGRect(origin: .zero, size: Constants.btnSize), configuration: .v2_default)
        challengeButton.addTarget(self, action: #selector(onChallengeButton(_:)), for: .touchUpInside)
        
        contentView.addSubview(challengeButton)
        challengeButton.translatesAutoresizingMaskIntoConstraints = false
        
        challengeButton.trailingAnchor.constraint(equalTo: bgView.trailingAnchor, constant: -26.0).isActive = true
        challengeButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor).isActive = true
        challengeButton.widthAnchor.constraint(equalToConstant: Constants.btnSize.width).isActive = true
        challengeButton.heightAnchor.constraint(equalToConstant: Constants.btnSize.height).isActive = true
        return challengeButton
    }()
    
    private lazy var unchallengeButton: UIButton = {
        let unchallengeButton = PrimaryButtonSmall(frame: CGRect(origin: .zero, size: Constants.btnSize), configuration: .v2_greyOutline)
        unchallengeButton.addTarget(self, action: #selector(onUnchallengeButton(_:)), for: .touchUpInside)

        contentView.addSubview(unchallengeButton)
        unchallengeButton.translatesAutoresizingMaskIntoConstraints = false
        
        unchallengeButton.trailingAnchor.constraint(equalTo: bgView.trailingAnchor, constant: -26.0).isActive = true
        unchallengeButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor).isActive = true
        unchallengeButton.widthAnchor.constraint(equalToConstant: Constants.btnSize.width).isActive = true
        unchallengeButton.heightAnchor.constraint(equalToConstant: Constants.btnSize.height).isActive = true
        return unchallengeButton
    }()

    private enum Constants {
        static let btnSize = CGSize(width: 174.0, height: 48.0)
    }

    public var text: String? {
        set { nameLabel.text = newValue }
        get { nameLabel.text }
    }
    
    public var isChallenged = false {
        didSet {
            if isChallenged {
                setupHighligtedAppearance()
            } else {
                setupDefaultAppearance()
            }
        }
    }
    public var userURL: URL? {
        didSet {
            imageURLTask?.cancel()
            if let url = userURL {
                imageURLTask = ImageService.image(from: url) { [weak self] img in
                    DispatchQueue.executeInMainThread {
                        self?.userPicImageView.image = img
                    }
                }
            } else {
                userPicImageView.image = nil
            }
        }
    }
    
    var buttonTitles: (String, String) = ("", "") {
        didSet {
            unchallengeButton.setTitle(buttonTitles.1, for: .normal)
            challengeButton.setTitle(buttonTitles.0, for: .normal)
        }
    }
    var onUnchallengeTapped: (() -> ())?
    var onChallengeTapped: (() -> ())?
    
    public override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        backgroundColor = .clear
        
        nameLabel.font = ManenoTextStyle.button1.font.scaled()
        nameLabel.textColor = UIColor.dynamicColor(lightColor: .v2_manenoTextPrimary, darkColor: .v2_manenoWhite)
        
        userPicImageView.contentMode        = .scaleToFill
        userPicImageView.layer.cornerRadius = userPicImageView.frame.width / 2
        userPicImageView.layer.borderWidth  = 3.0
        userPicImageView.layer.borderColor  = UIColor.v2_manenoBlueLight.cgColor
        
        bgView.isHidden = false
        bgView.layer.cornerRadius = 16.0
        bgView.layer.borderWidth  = 2.0
        setupDefaultAppearance()
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
    }
    
    public override func prepareForReuse() {
        super.prepareForReuse()
        setupDefaultAppearance()
    }

    private func setupHighligtedAppearance() {
        bgView.backgroundColor   = UIColor.dynamicColor(lightColor: .v2_manenoBlue2, darkColor: .v2_manenoGreyDark)
        bgView.layer.borderColor = UIColor.clear.cgColor
        challengeButton.isHidden = true
        unchallengeButton.isHidden = false
    }
    
    private func setupDefaultAppearance() {
        bgView.backgroundColor = .clear
        bgView.layer.borderColor = UIColor.v2_manenoBlue2.cgColor
        challengeButton.isHidden = false
        unchallengeButton.isHidden = true
    }
    
    @objc private func onChallengeButton(_ sender: UIButton) {
        onChallengeTapped?()
    }
    
    @objc private func onUnchallengeButton(_ sender: UIButton) {
        onUnchallengeTapped?()
    }
}
