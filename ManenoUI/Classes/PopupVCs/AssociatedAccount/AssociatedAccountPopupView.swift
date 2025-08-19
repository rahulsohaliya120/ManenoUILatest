//
//  AssociatedAccountPopupView.swift
//  ManenoUI
//
//  Created by Evgeniya on 31.03.2022.
//

import UIKit

public class AssociatedAccountPopupView: UIView {
    public var onAddNewUser: (() -> Void)?
    public var onDidSelectUserIdx: ((Int) -> Void)?
    
    private let headerImageView = NetworkImageView()
    private var imageURLTask: URLSessionDataTask?
    var isPhone: Bool = false
    public var userURL: URL? {
        didSet {
            imageURLTask?.cancel()
            if let url = userURL {
                imageURLTask = ImageService.image(from: url) { [weak self] img in
                    DispatchQueue.executeInMainThread {
                        self?.headerImageView.image = img
                    }
                }
            } else {
                headerImageView.image = nil
            }
        }
    }
    
    enum Constants: Equatable {
        case device(iphone: Bool)
        
        var cellHeight: CGFloat {
            return self == .device(iphone: true) ? 80.0 : 147.0
        }
        
        var cellWidth: CGFloat {
            return self == .device(iphone: true) ? 66.0 : 124.0
        }
        
        var headerHeight: CGFloat {
            return self == .device(iphone: true) ? 80.0 : 120.0
        }
        static let margin      : CGFloat = 32.0

        static var topMargin: CGFloat {
            let defaultPopupinset: CGFloat = 16
            return 56.0 - defaultPopupinset
        }
        
        static var width: CGFloat {
            let viewWidth = min(782.0, UIScreen.main.bounds.width)
            return viewWidth - margin * 2
        }
    }

    private let titleStackView = UIStackView()
    private let headerStackView = UIStackView()

    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    
    private lazy var flowLayouts: UICollectionViewFlowLayout = {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 0.0
        layout.minimumLineSpacing      = 0.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0)
        layout.itemSize = CGSize(width: Constants.device(iphone: isPhone).cellWidth, height: Constants.device(iphone: isPhone).cellHeight)
        return layout
    }()
    
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: CGRect(origin: .zero,
                                                            size: CGSize(width: 100, height: 100)),
                                              collectionViewLayout: flowLayouts)
        return collectionView
    }()
    
    
    public struct UserModel {
        public let userURL: URL?
        public let userName: String
        public init(userURL: URL?, userName: String) {
            self.userURL = userURL
            self.userName = userName
        }
    }
    
    public var friendsVMs = [UserModel]() {
        didSet {
            self.collectionView.reloadData()
        }
    }
    
    public var isUserPicHidden: Bool {
        set { headerImageView.isHidden = newValue }
        get { headerImageView.isHidden }
    }
    
    public var title: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public var subtitle: String? {
        set { subtitleLabel.text = newValue }
        get { subtitleLabel.text }
    }
    
    public var noPicImage: UIImage?
    
    public override var intrinsicContentSize: CGSize {
        let height = Constants.topMargin + Constants.device(iphone: isPhone).headerHeight + Constants.margin + flowLayouts.itemSize.height
        let width = super.intrinsicContentSize.width - Constants.margin
        return CGSize(width: width, height: height)
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public init(frame: CGRect, isPhone: Bool) {
        self.isPhone = isPhone
        super.init(frame: frame)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .clear
        setupLabels()
        setupStackViews()
        setupHeaderView()
        
        addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        self.widthAnchor.constraint(equalToConstant: Constants.width).isActive = true
        collectionView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        collectionView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        collectionView.topAnchor.constraint(equalTo: headerStackView.bottomAnchor, constant: Constants.margin).isActive = true
        collectionView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true

        setupCollectionView()
    }
    
    private func setupLabels() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font = isPhone ? ManenoTextStyle.heading5.font : ManenoTextStyle.heading3.font
        titleLabel.adjustsFontSizeToFitWidth = true
        titleLabel.minimumScaleFactor = 0.4
        subtitleLabel.numberOfLines = 0
        subtitleLabel.textColor = .v2_manenoTextPrimary
        subtitleLabel.font      = isPhone ? ManenoTextStyle.paragraph6.font : ManenoTextStyle.paragraph4.font
        titleStackView.addArrangedSubview(titleLabel)
        titleStackView.addArrangedSubview(subtitleLabel)
    }
    
    private func setupStackViews() {
        titleStackView.axis = .vertical
        titleStackView.spacing = 0.0
        
        headerStackView.axis = .horizontal
        headerStackView.distribution = .fillProportionally
        headerStackView.addArrangedSubview(titleStackView)
        
        addSubview(headerStackView)
        headerStackView.translatesAutoresizingMaskIntoConstraints = false
        headerStackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        headerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.margin).isActive = true
        headerStackView.topAnchor.constraint(equalTo: topAnchor, constant: Constants.topMargin).isActive = true
    }
    
    private func setupHeaderView() {
        isUserPicHidden = true
        headerStackView.addArrangedSubview(headerImageView)
        headerImageView.translatesAutoresizingMaskIntoConstraints = false
        headerImageView.widthAnchor.constraint(equalTo: headerImageView.heightAnchor).isActive = true
        headerImageView.widthAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).headerHeight).isActive = true
        
        headerImageView.contentMode        = .scaleToFill
        headerImageView.layer.cornerRadius = Constants.device(iphone: isPhone).headerHeight / 2
        headerImageView.layer.borderWidth  = 3.0
        headerImageView.layer.borderColor  = UIColor.v2_manenoBlueLight.cgColor
        headerImageView.clipsToBounds = true
    }
    
    private func setupCollectionView() {
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        
        let identifier = String(describing: AssociatedAccountCell.self)
        collectionView.register(AssociatedAccountCell.self, forCellWithReuseIdentifier: identifier)
    }
}

extension AssociatedAccountPopupView: UICollectionViewDataSource {
    public func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 2
    }
    
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if section == 0 {
            return 1
        } else {
            return friendsVMs.count
        }
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let identifier = String(describing: AssociatedAccountCell.self)
        let collectionCell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier, for: indexPath) as! AssociatedAccountCell
        collectionCell.isPhone = isPhone
        if indexPath.section == 0 {
            collectionCell.image    = .Colored.manenoAddUser
            collectionCell.userName = "New child"
        } else {
            let cellViewModel = friendsVMs[indexPath.row]
            if let imageURL = cellViewModel.userURL {
                collectionCell.userURL = imageURL
            } else {
                collectionCell.image = noPicImage
            }
            collectionCell.userName = cellViewModel.userName
        }
        return collectionCell
    }
    
    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.section == 0 {
            onAddNewUser?()
        } else {
            onDidSelectUserIdx?(indexPath.row)
        }
    }
}

extension AssociatedAccountPopupView: UICollectionViewDelegate {
}
