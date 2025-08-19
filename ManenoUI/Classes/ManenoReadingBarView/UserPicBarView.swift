//
//  UserPicBarView.swift
//  ManenoUI
//
//  Created by Evgeniya on 25.08.2021.
//

import UIKit

public class UserPicBarView: UIView {
    private var imageURLTask: URLSessionDataTask?
    private let userPicImageView = UIImageView()
    private let borderView = UIView()
    private let badgeLabel = UILabel()
   
    public var placeholderImage: UIImage? {
        didSet {
            if userPicImageView.image == nil {
                userPicImageView.image = placeholderImage
            }
        }
    }
    
    public enum Position {
        case left
        case right
    }
    
    public var position: Position = .right
    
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
                userPicImageView.image = placeholderImage
            }
        }
    }
    
    public var badge: Int? {
        didSet {
            if let badgeText = badge {
                badgeLabel.text = String(badgeText)
                badgeLabel.isHidden = false
            } else {
                badgeLabel.isHidden = true
            }
        }
    }
    
    public enum Mode {
        case active
        case deactive
        case disable
    }
    
    public override var intrinsicContentSize: CGSize {
        return CGSize(width: 52, height: 52)
    }
    
    public var state: Mode = .active {
        didSet {
            switch state {
            case .active:
                borderView.backgroundColor = .v2_manenoGreenContrast
                badgeLabel.layer.borderColor = UIColor.v2_manenoWhite.cgColor
                badgeLabel.backgroundColor = .v2_manenoGreenContrast
                alpha = 1
               
            case .deactive:
                borderView.backgroundColor = UIColor.v2_manenoBlueLight.withAlphaComponent(0.3)
                badgeLabel.layer.borderColor = UIColor.v2_manenoWhite.cgColor
                badgeLabel.backgroundColor = .v2_manenoBlueLight
                alpha = 0.6

            case .disable:
                borderView.backgroundColor = UIColor.v2_manenoBlueLight.withAlphaComponent(0.3)
                badgeLabel.layer.borderColor = UIColor.v2_manenoWhite.cgColor
                badgeLabel.backgroundColor = .v2_manenoBlueLight
                alpha = 1
            }
        }
    }
    public override init(frame: CGRect) {
        super.init(frame: frame)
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
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        userPicImageView.layer.cornerRadius = userPicImageView.bounds.width / 2
        badgeLabel.layer.cornerRadius = badgeLabel.bounds.width / 2
        
        maskView()
    }
    
    private func setupUI() {
        let imgHeight: CGFloat = 52.0
        userPicImageView.clipsToBounds = true
        userPicImageView.backgroundColor = .v2_manenoWhite
        userPicImageView.contentMode = .scaleToFill
        addSubview(userPicImageView)
        userPicImageView.translatesAutoresizingMaskIntoConstraints = false
        
        userPicImageView.widthAnchor.constraint(equalToConstant: imgHeight).isActive = true
        userPicImageView.heightAnchor.constraint(equalToConstant: imgHeight).isActive = true
        userPicImageView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        userPicImageView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        
        borderView.clipsToBounds = true
        addSubview(borderView)
        borderView.translatesAutoresizingMaskIntoConstraints = false
        
        borderView.widthAnchor.constraint(equalTo: userPicImageView.widthAnchor).isActive = true
        borderView.heightAnchor.constraint(equalTo: userPicImageView.heightAnchor).isActive = true
        borderView.leadingAnchor.constraint(equalTo: userPicImageView.leadingAnchor).isActive = true
        borderView.trailingAnchor.constraint(equalTo: userPicImageView.trailingAnchor).isActive = true
        
        badgeLabel.textAlignment = .center
        badgeLabel.textColor = .v2_manenoWhite
        badgeLabel.font = ManenoTextStyle.paragraphBold4.font.scaled()
        badgeLabel.clipsToBounds = true
        badgeLabel.layer.borderWidth = 2.0
        addSubview(badgeLabel)
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false
        
        badgeLabel.topAnchor.constraint(equalTo: topAnchor).isActive = true
        badgeLabel.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        badgeLabel.widthAnchor.constraint(equalTo: badgeLabel.heightAnchor).isActive = true
        badgeLabel.widthAnchor.constraint(equalToConstant: 22.0).isActive = true
    }
    
    private func maskView() {
        let roundPath = UIBezierPath(roundedRect: self.bounds.insetBy(dx: 4, dy: 4), cornerRadius: self.bounds.width - 4)
        
        let roundPath1 = UIBezierPath(rect: self.bounds.insetBy(dx: -1, dy: -1))
        roundPath1.append(roundPath.reversing())

        let maskLayer = CAShapeLayer()
        maskLayer.path = roundPath1.cgPath
        
        borderView.layer.mask = maskLayer
        borderView.layer.cornerRadius = borderView.frame.height / 2
    }

}
