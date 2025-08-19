//
//  UserBarView.swift
//  ManenoUI
//
//  Created by Evgeniya on 27.04.2022.
//

import UIKit

public class UserBarView: UIView {
    private let headerImageView = NetworkImageView()
    private var imageURLTask: URLSessionDataTask?
    
    private let textStack    = UIStackView()
    private let contentStack = UIStackView()

    private let nameLabel  = UILabel()
    private let helloLabel = UILabel()
    
    private let button = UIButton()

    private enum Constants {
        static let contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        static let imageWidth        : CGFloat = 33.0
        static let trailingImageInset: CGFloat = 8.0
        static let textSpacing       : CGFloat = 3.0
        static let userImageBorder   : CGFloat = 2.0
        static let downloadImageSize : CGSize  = CGSize(width: 66.0, height: 66.0)
    }
    
    private enum ConstantsIphone {
        static let userImageBorder   : CGFloat = 1.0
    }
    
    public override var intrinsicContentSize: CGSize {
        get {
            let helloWidth = helloLabel.calculateSize().width
            let nameWidth  = nameLabel.calculateSize().width
            let viewWidth = helloWidth + nameWidth + Constants.contentInset.left + Constants.contentInset.right + Constants.textSpacing + Constants.trailingImageInset
            return CGSize(width: viewWidth, height: Constants.imageWidth)
        }
    }
    
    public var userNameFont: UIFont {
        set { nameLabel.font = newValue }
        get { nameLabel.font }
    }
    
    public var helloFont: UIFont {
        set { helloLabel.font = newValue }
        get { helloLabel.font }
    }
    
    public var name: String? {
        set { nameLabel.text = newValue }
        get { nameLabel.text }
    }
    
    public var helloText: String? {
        set { helloLabel.text = newValue }
        get { helloLabel.text }
    }
    
    public var userURL: URL? {
        didSet {
            imageURLTask?.cancel()
            if let url = userURL {
                imageURLTask = ImageService.image(from: url, size: Constants.downloadImageSize) { [weak self] img in
                    DispatchQueue.executeInMainThread {
                        self?.headerImageView.image = img
                    }
                }
            } else {
                headerImageView.image = nil
            }
        }
    }
    
    public var image: UIImage? {
        set { headerImageView.image = newValue }
        get { headerImageView.image }
    }
    
    private var isPhone = false

    public init(isPhone: Bool) {
        super.init(frame: CGRect(origin: .zero, size: CGSize(width: 150, height: 40)))
        self.isPhone = isPhone
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        setupHeaderView()
        setupStackView()
        setupTexts()
        setupButton()
    }
    
    private func setupHeaderView() {
        contentStack.addArrangedSubview(headerImageView)
        headerImageView.translatesAutoresizingMaskIntoConstraints = false
        headerImageView.widthAnchor.constraint(equalTo: headerImageView.heightAnchor).isActive = true
        headerImageView.widthAnchor.constraint(equalToConstant: Constants.imageWidth).isActive = true
        
        headerImageView.backgroundColor    = .v2_manenoVioletDark
        headerImageView.contentMode        = .scaleToFill
        headerImageView.layer.cornerRadius = Constants.imageWidth / 2
        headerImageView.layer.borderWidth  = isPhone ? ConstantsIphone.userImageBorder : Constants.userImageBorder
        headerImageView.layer.borderColor  = isPhone ? UIColor.v2_manenoWhite.cgColor : UIColor.v2_manenoVioletLight.cgColor
        headerImageView.clipsToBounds = true
    }
    
    private func setupStackView() {
        textStack.spacing = Constants.textSpacing
        textStack.axis = .horizontal
        contentStack.addArrangedSubview(textStack)
        
        contentStack.spacing = Constants.trailingImageInset
        contentStack.axis = .horizontal
        addSubview(contentStack)
        contentStack.pinToSuperview(with: Constants.contentInset)
    }
    
    private func setupTexts() {
        helloLabel.text = "Hello"
        helloLabel.font = UIFont.manenoMontserratOrSystem(of: 13.0, weight: .semibold)
        helloLabel.textColor = .white
        
        nameLabel.font  = ManenoTextStyle.paragraphBold1.font
        nameLabel.textColor = .white
        
        textStack.addArrangedSubview(helloLabel)
        textStack.addArrangedSubview(nameLabel)
    }

    private func setupButton() {
        button.setTitle(nil, for: .normal)
        addSubview(button)
        button.pinToSuperview()
    }
    
    public func addTarget(_ target: AnyObject?, action: Selector) {
        button.addTarget(target, action: action, for: .touchUpInside)
    }
}
