//
//  PopupEmbededCollectionView.swift
//  ManenoUI
//
//  Created by Evgeniya on 28.12.2021.
//

import UIKit


public protocol PopupEmbededCollectionViewDataSource: UICollectionViewDataSource {
    func collectionView(_ collectionView: PopupEmbededCollectionView, numberOfItemsInSection section: Int) -> Int
    func collectionView(_ collectionView: PopupEmbededCollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell
}

public protocol PopupEmbededCollectionViewDelegate: UICollectionViewDelegate {
    func collectionView(_ collectionView: PopupEmbededCollectionView, shouldHighlightItemAt indexPath: IndexPath) -> Bool
    func collectionView(_ collectionView: PopupEmbededCollectionView, didSelectItemAt indexPath: IndexPath)
}


public class PopupEmbededCollectionView: UIView {
    private let bgImageView   = UIImageView()
    private let levelLabel    = UILabel()
    private let titleLabel    = UILabel()
    private let subtitleLabel = UILabel()
    private let headerStackView = UIStackView()
    private let pageControl     = UIPageControl()
    
    private var selectedIndex = IndexPath(row: 0, section: 0)
    private let nextButton     = UIButton()
    private let previousButton = UIButton()
    private var isPhone = false
    
    enum Constants {
        static var heartSize: CGSize {
            let defaultSize = CGSize(width: 31, height: 26)
            let scaledHeight = levelNumberStyle.font.lineHeight + 1.0 * 2
            
            if scaledHeight > defaultSize.height {
                let aspectRatio = defaultSize.height / defaultSize.width
                return CGSize(width: scaledHeight / aspectRatio, height: scaledHeight)
            } else {
                return defaultSize
            }
        }
        static let levelStyle       = ManenoTextStyle.paragraphBold3
        static let levelNumberStyle = Constants.levelStyle
        static let titleStyle       = ManenoTextStyle.heading4
        static let subtitleStyle    = ManenoTextStyle.subheading3
        static let topPadding       = 30.0
        static let textBlockLeading = 44.0
        static let itemSize         = CGSize(width: 327.0, height: 338.0)
    }
    
    enum ConstantsPhone {
        static let topPadding       = 12.0
        static let textBlockLeading = 12.0
        static let itemSize         = CGSize(width: 123.0, height: 202.0)
    }
    
    private let flowLayouts: UICollectionViewFlowLayout
    
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: CGRect(origin: .zero,
                                                            size: bounds.size),
                                              collectionViewLayout: flowLayouts)
        return collectionView
    }()
    
    
    public weak var manenoDelegate: PopupEmbededCollectionViewDelegate?
    public weak var manenoDataSource: PopupEmbededCollectionViewDataSource?
    
    public var items: [UIView]? {
        didSet {
            collectionView.reloadData()
            move(to: IndexPath(row: 0, section: 0))
        }
    }
    
    public var bgImage: UIImage? {
        set { bgImageView.image = newValue }
        get { bgImageView.image }
    }
    
    public var levelText: String? {
        set { levelLabel.text = newValue }
        get { levelLabel.text }
    }
    
    public var title: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public var subtitleText: String? {
        set { subtitleLabel.text = newValue }
        get { subtitleLabel.text }
    }

    public required init?(coder: NSCoder) {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 0.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0)
        layout.itemSize                = isPhone ? ConstantsPhone.itemSize : Constants.itemSize
        self.flowLayouts = layout
        super.init(coder: coder)
        setup()
    }
    
    public init(frame: CGRect, isPhone: Bool) {
        self.isPhone = isPhone
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 0.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0)
        layout.itemSize                = isPhone ? ConstantsPhone.itemSize : Constants.itemSize
        self.flowLayouts = layout
        super.init(frame: frame)
        
        setup()
    }
    
    public override var intrinsicContentSize: CGSize {
        let topOffset   : CGFloat = isPhone ? ConstantsPhone.topPadding : Constants.topPadding
        let bottomOffset: CGFloat = isPhone ? ConstantsPhone.topPadding : Constants.topPadding
        let heightIpad = topOffset + Constants.heartSize.height + titleLabel.font.lineHeight + subtitleLabel.font.lineHeight + flowLayouts.itemSize.height + bottomOffset
        let heightIphone = topOffset + flowLayouts.itemSize.height + bottomOffset
        let height = isPhone ? heightIphone : heightIpad
        let width = flowLayouts.itemSize.width + 60 * 2
        return CGSize(width: width, height: height)
    }
    
    public func register(_ cellClass: AnyClass?, forCellWithReuseIdentifier identifier: String) {
        collectionView.register(cellClass, forCellWithReuseIdentifier: identifier)
    }
    
    private func setup() {
        setupBgImageView()
        setupCollectionView()
        setupStackView()
        setupLevelView()
        setupUI()
        setupButtons()
        setupPageControl()
        move(to: IndexPath(row: 0, section: 0))
        
        // hide coming elements
        hideComingElements()
    }
    
    private func hideComingElements() {
        headerStackView.isHidden = true
        headerStackView.subviews.forEach { view in
            view.isHidden = true
        }
        nextButton.isHidden = true
        previousButton.isHidden = true
        pageControl.isHidden = true
    }
    
    private func setupLevelView() {
        let img                     = UIImage.Others.manenoHeart?.withRenderingMode(.alwaysTemplate)
        let imgLevelImageView       = UIImageView(image: img)
        imgLevelImageView.tintColor = .v2_manenoWhite
        headerStackView.addArrangedSubview(imgLevelImageView)
        imgLevelImageView.translatesAutoresizingMaskIntoConstraints = false
        imgLevelImageView.widthAnchor.constraint(equalToConstant: Constants.heartSize.width).isActive = true
        imgLevelImageView.heightAnchor.constraint(equalToConstant: Constants.heartSize.height).isActive = true
        
        levelLabel.textColor = .v2_manenoRed
        levelLabel.font = Constants.levelNumberStyle.font
        imgLevelImageView.addSubview(levelLabel)
        levelLabel.translatesAutoresizingMaskIntoConstraints = false
        levelLabel.centerYAnchor.constraint(equalTo: imgLevelImageView.centerYAnchor).isActive = true
        levelLabel.centerXAnchor.constraint(equalTo: imgLevelImageView.centerXAnchor).isActive = true
    }
    
    private func setupBgImageView() {
        bgImageView.image = .Popup.background
        addSubview(bgImageView)
        bgImageView.translatesAutoresizingMaskIntoConstraints = false
        if let superview = bgImageView.superview {
            bgImageView.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
            bgImageView.setContentHuggingPriority(.defaultLow, for: .vertical)
            bgImageView.topAnchor.constraint(equalTo: superview.topAnchor).isActive = true
            bgImageView.leftAnchor.constraint(equalTo: superview.leftAnchor).isActive = true
            bgImageView.rightAnchor.constraint(equalTo: superview.rightAnchor).isActive = true
            bgImageView.heightAnchor.constraint(equalTo: superview.heightAnchor).isActive = true
        }
    }
    
    private func setupUI() {
        backgroundColor = .clear
        
        titleLabel.textColor = .v2_manenoWhite
        titleLabel.font = Constants.titleStyle.font
        headerStackView.addArrangedSubview(titleLabel)
        
        subtitleLabel.textColor = .v2_manenoWhite
        subtitleLabel.font = Constants.subtitleStyle.font
        headerStackView.addArrangedSubview(subtitleLabel)
        
        addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false

        collectionView.widthAnchor.constraint(equalToConstant: flowLayouts.itemSize.width).isActive = true
        collectionView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        collectionView.topAnchor.constraint(equalTo: headerStackView.bottomAnchor, constant: 3.0).isActive = true
        let bottomConstraint = isPhone ? ConstantsPhone.topPadding : Constants.topPadding
        collectionView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -bottomConstraint).isActive = true
    }
    
    private func setupStackView() {
        headerStackView.axis = .vertical
        headerStackView.spacing = 0.0
        headerStackView.alignment = .center
        addSubview(headerStackView)
        headerStackView.translatesAutoresizingMaskIntoConstraints = false
        let topConstraint = isPhone ? ConstantsPhone.topPadding : Constants.topPadding
        headerStackView.topAnchor.constraint(equalTo: topAnchor, constant: topConstraint).isActive = true
        let leftConstraint = isPhone ? ConstantsPhone.textBlockLeading : Constants.textBlockLeading
        headerStackView.leftAnchor.constraint(equalTo: leftAnchor, constant: leftConstraint).isActive = true
        headerStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }
    
    private func setupCollectionView() {
        collectionView.backgroundColor = .clear
        collectionView.clipsToBounds = false
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.isUserInteractionEnabled = false
        register(SipmleViewCell.self, forCellWithReuseIdentifier: "cell")
    }
    
    private func setupButtons() {
        nextButton.setBackgroundImage(.Fill.manenoButtonNext, for: .normal)
        nextButton.addTarget(self, action: #selector(onNextButton(_:)), for: .touchUpInside)
        addSubview(nextButton)
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        nextButton.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        nextButton.heightAnchor.constraint(equalTo: nextButton.widthAnchor).isActive = true
        nextButton.widthAnchor.constraint(equalToConstant: 44.0).isActive = true
        nextButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16.0).isActive = true
        
        previousButton.setBackgroundImage(.Fill.manenoButtonPrev, for: .normal)
        previousButton.addTarget(self, action: #selector(onPrevButton(_:)), for: .touchUpInside)
        addSubview(previousButton)
        previousButton.translatesAutoresizingMaskIntoConstraints = false
        previousButton.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        previousButton.heightAnchor.constraint(equalTo: previousButton.widthAnchor).isActive = true
        previousButton.widthAnchor.constraint(equalToConstant: 44.0).isActive = true
        previousButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16.0).isActive = true
    }
    
    private func setupPageControl() {
        pageControl.isUserInteractionEnabled      = false
        pageControl.pageIndicatorTintColor        = .v2_manenoBlueLight
        pageControl.currentPageIndicatorTintColor = .v2_manenoBlueDark
        
        addSubview(pageControl)
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        pageControl.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        pageControl.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -21.0).isActive = true
    }
    
    @objc private func onNextButton(_ button: UIButton) {
        let nextIndex = IndexPath(row: selectedIndex.row + 1, section: selectedIndex.section)
        move(to: nextIndex)
    }
    
    @objc private func onPrevButton(_ button: UIButton) {
        let prevIndex = IndexPath(row: selectedIndex.row - 1, section: selectedIndex.section)
        move(to: prevIndex)
    }
    
    @objc private func move(to index: IndexPath) {
        guard index.row >= 0 else { return }
        let numberOfItems = items?.count ?? manenoDataSource?.collectionView(self, numberOfItemsInSection: index.section) ?? nil
        guard let maxNumberOfItems = numberOfItems, index.row < maxNumberOfItems else { return }
        let animation = selectedIndex.row < index.row ? UICollectionView.ScrollPosition.left : UICollectionView.ScrollPosition.right
        collectionView.scrollToItem(at: index, at: animation, animated: true)
        selectedIndex = index
        
        pageControl.numberOfPages = numberOfItems ?? 0
        pageControl.currentPage = selectedIndex.row
    }
}

extension PopupEmbededCollectionView: UICollectionViewDelegate {
}

extension PopupEmbededCollectionView: UICollectionViewDataSource {
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if let delegate = manenoDataSource {
            return delegate.collectionView(self, numberOfItemsInSection: section)
        } else {
            return items?.count ?? 0
        }
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let delegate = manenoDataSource {
            return delegate.collectionView(self, cellForItemAt: indexPath)
        } else {
            let collectionCell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! SipmleViewCell
            if let contentSubview = self.items?[indexPath.row] {
                collectionCell.embeddedView = contentSubview
            }
            
            return collectionCell
        }
    }
}
