//
//  ManenoLibraryCellNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.09.2020.
//

import Foundation
import AsyncDisplayKit

public enum ManenoLibraryCellState {
    case normal
    case edit
}

open class ManenoLibraryCellNode: ASCellNode {
    private let bookNode = ManenoBookNetworkPreviewNode(animationDirection: .bottomToTop)
    private let favoriteButton  = ManenoImageNode.animatedImageNode(.like)
    private let bookmarkButton  = ManenoImageNode.animatedImageNode(.bookmark)
    private let textNode = ManenoBookTitleNode()
    private let progressNode = ManenoBookProgressNode()
    private let audioNode = ManenoImageNode(size: Constants.audioSize, withShadow: false)
    private let bookTypeNode = ManenoImageNode(size: Constants.audioSize, withShadow: false)
    private let accessibleNode = ManenoImageNode(size: Constants.audioSize, withShadow: false)
    private let levelNode = ManenoCounterNode()
    private let rateNode  = TopHeaderNode()
    private let overlayTypeNode = OverlayTextNode()
    
    private var _didAppearAnimation: ManenoBookCellNodeState = .wait
    private var didAnimate = false
    
    public var favoriteDidSelect: ((Int, Bool) -> ())?
    public var bookmarkDidSelect: (() -> ())?
    public var deleteDidTaped: ((Int) -> ())?
    
    var isPhone = UIDevice.current.userInterfaceIdiom == .phone
    
    enum Constants: Equatable {
        case device(iphone: Bool)
        static let bookSize = CGSize(width: 94.0, height: 130.0)
        static let audioSize = CGSize(width: 16.0, height: 16.0)
        static let textAnimationDuration: TimeInterval = 0.8
        static let maxRateStar = 5
        static let spacing = 20.0
        static let circleButtonsSpacing = 8.0
        static let circleButtonsTrailing = 15.0
        static let animationDelay = 0.04
        static var bookAspectRatio: CGFloat = 1.46
        
        var contentSpacing: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 15.0
        }
        var bookHeight: CGFloat {
            return self == .device(iphone: true) ? 150.0 : 170.0
        }
    }
    
    private lazy var backgroundBlur: UIView = {
        let bgView = UIView()
        bgView.backgroundColor = .v2_manenoBackgroundLight
        bgView.alpha = 0.7
        return bgView
    }()
    
    lazy var backgroundNode: ASDisplayNode = {
        let button = ASDisplayNode(viewBlock: { [weak self] () -> UIView in
            return self?.backgroundBlur ?? UIView()
        })
        return button
    }()
    
    lazy var closeBtnUIKit = UIButton.manenoButton(with: .closeWhite)
    
    lazy var closeButton: ASDisplayNode = {
        let button = ASDisplayNode { [weak self] in
            return self?.closeBtnUIKit ?? UIView()
        } didLoad: { [weak self] _ in
            self?.closeBtnUIKit.addTarget(self, action: #selector(self?.deleteDidTapped(_:)), for: .touchUpInside)
        }
        return button
    }()
    
    //MARK: - public properties
    var state: ManenoLibraryCellState {
        didSet {
            guard oldValue != state else { return }
            transitionLayout(withAnimation: true, shouldMeasureAsync: false)
        }
    }
    
    public var bookURL: URL? {
        set { bookNode.url = newValue }
        get { return bookNode.url }
    }
    public var bookImage: UIImage? {
        set { bookNode.image = newValue }
        get { return bookNode.image }
    }
    public var dimensionWidth: Int?
    public var dimensionHeight: Int?
    
    public var title: String? {
        set { textNode.title = newValue }
        get { return textNode.title }
    }
    
    public var subtitle: String? {
        set { textNode.subtitle = newValue }
        get { return textNode.subtitle }
    }
    
    public var progress: CGFloat {
        set { progressNode.progress = newValue }
        get { return progressNode.progress }
    }
    
    public var isAudioEnabled: Bool = false {
        didSet {
            audioNode.isHidden = !isAudioEnabled
        }
    }
    
    public var isBookmarkSelected: Bool? {
        set {
            guard let newValue = newValue else {
                bookmarkButton.isHidden = true
                return
            }
            bookmarkButton.isSelected = newValue
        }
        get { bookmarkButton.isSelected }
    }
    
    public var isFavoriteSelected: Bool {
        set { favoriteButton.isSelected = newValue }
        get { favoriteButton.isSelected }
    }
    
    public var isBookTypeEnabled: Bool = false {
        didSet {
            bookTypeNode.isHidden = !isBookTypeEnabled
        }
    }

    public var isAccessibleEnabled: Bool = false {
        didSet {
            accessibleNode.isHidden = !isAccessibleEnabled
        }
    }
    
    public var overlayText: String? {
        set {
            if let text = newValue, !text.isEmpty {
                overlayTypeNode.text = newValue
                overlayTypeNode.isHidden = false
            } else {
                overlayTypeNode.isHidden = true
            }
        }
        get { overlayTypeNode.text }
    }
    
    public var rate: Double? {
        set { rateNode.rate = newValue }
        get { return rateNode.rate }
    }
    
    public var levelText: String? {
        set { levelNode.text = newValue }
        get { return levelNode.text }
    }
    
    public var isLevelHidden: Bool = false {
        didSet {
            levelNode.alpha = isLevelHidden ? 0.0 : 1.0
        }
    }
    
    public var badgeCount: String? {
        set { levelNode.count = newValue }
        get { return levelNode.count }
    }
    
    public var badgeColor: UIColor? {
        set { levelNode.badgeColor = newValue }
        get { return levelNode.badgeColor }
    }

    public var hasAdditionalData: Bool = false {
        didSet {
            showAdditionalDataIfNeeded()
        }
    }
    
    public func updateState(_ state: ManenoLibraryCellState) {
        self.state = state
    }
    
    public init(state: ManenoLibraryCellState) {
        self.state = state
        super.init()
        backgroundColor = .clear
        clipsToBounds = false
        
        progressNode.progressStyle = .blue
        
        audioNode.image = .manenoAudio
        audioNode.color = .clear
        bookTypeNode.image = .manenoBook
        bookTypeNode.color = .clear
        accessibleNode.image = .manenoAccessible
        accessibleNode.color = .clear
        
        textNode.numberOfTitleLines = 1
        textNode.titleStyle = ManenoTextStyle.CellText.title2.style()
        textNode.subtitleStyle = ManenoTextStyle.CellText.subtitle2.style()
        favoriteButton.addTarget(self, action: #selector(favoriteDidTapped(_:)), for: .touchUpInside)
        bookmarkButton.addTarget(self, action: #selector(bookmarkDidTapped(_:)), for: .touchUpInside)
        automaticallyManagesSubnodes = true
        updateVisibility()
    }
    
    @objc private func favoriteDidTapped(_ sender: UIButton) {
        isFavoriteSelected = !isFavoriteSelected
        favoriteDidSelect?(indexPath?.row ?? 0, isFavoriteSelected)
    }
    
    @objc private func bookmarkDidTapped(_ sender: UIButton) {
        guard let isBookmarkSelected = isBookmarkSelected else { return }
        self.isBookmarkSelected = !isBookmarkSelected
        bookmarkDidSelect?()
    }
    
    @objc private func deleteDidTapped(_ sender: UIButton) {
        deleteDidTaped?(indexPath?.row ?? 0)
    }
    
    public func animateLevelNode(completion: ((Bool) -> Void)?) {
        self.levelNode.animateBadgeNode(completion: completion)
    }
    
    private func updateVisibility() {
        if state != .edit {
            backgroundNode.isHidden = true
            closeButton.isHidden = true
        }
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        var ratio = ASRatioLayoutSpec(ratio: Constants.bookAspectRatio, child: bookNode)
        if let dimensionWidth = dimensionWidth, let dimensionHeight = dimensionHeight {
            ratio = ASRatioLayoutSpec(ratio: CGFloat(dimensionHeight) / CGFloat(dimensionWidth), child: bookNode)
        }
        ratio.style.height = ASDimensionMake(constrainedSize.max.height * 0.7)
        
        let bookWidth = Constants.device(iphone: isPhone).bookHeight / ratio.ratio
        
        progressNode.style.width  = ASDimensionMake(bookWidth * 0.5)
        progressNode.style.height = ASDimensionMake(5.0)
        
        
        textNode.style.width  = ASDimensionMake(constrainedSize.max.height / ratio.ratio)
        
        audioNode.style.height = ASDimensionMake(Constants.audioSize.width)
        audioNode.style.width = ASDimensionMake(Constants.audioSize.width)
        
        bookTypeNode.style.height = ASDimensionMake(Constants.audioSize.width)
        bookTypeNode.style.width = ASDimensionMake(Constants.audioSize.width)

        accessibleNode.style.height = ASDimensionMake(Constants.audioSize.width)
        accessibleNode.style.width = ASDimensionMake(Constants.audioSize.width)

        overlayTypeNode.style.width  = ASDimensionMake(constrainedSize.max.width)
        
        favoriteButton.style.height = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        favoriteButton.style.width  = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        
        bookmarkButton.style.height = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        bookmarkButton.style.width  = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        let levelSize = levelNode.nodeSize()
        levelNode.style.width = ASDimensionMake(levelSize.width)
        levelNode.style.height = ASDimensionMake(levelSize.height)
        
        let height = max(levelSize.height, Constants.audioSize.width)
        
        let typesStack = ASStackLayoutSpec.horizontal()
        typesStack.spacing = 5.0
        typesStack.horizontalAlignment = .middle
        typesStack.verticalAlignment = .center
        if isAccessibleEnabled {
            typesStack.children = [accessibleNode, bookTypeNode, audioNode]
        } else {
            typesStack.children = [bookTypeNode, audioNode]
        }
        typesStack.style.height = ASDimensionMake(height)
        
        
        let bottomStack = ASStackLayoutSpec.horizontal()
        bottomStack.spacing = Constants.spacing
        bottomStack.horizontalAlignment = .middle
        bottomStack.verticalAlignment = .center
        bottomStack.children = [levelNode, typesStack]
        bottomStack.style.height = ASDimensionMake(height)

        rateNode.style.height = ASDimensionMake(bookWidth/CGFloat(Constants.maxRateStar))
        let progressStack               = ASStackLayoutSpec.horizontal()
        progressStack.spacing = Constants.spacing
        progressStack.horizontalAlignment = .middle
        progressStack.verticalAlignment = .center
        if rate == nil {
            progressStack.children = [progressNode]
        } else {
            progressStack.children = [rateNode, progressNode]
        }

        let contentStack               = ASStackLayoutSpec.vertical()
        contentStack.spacing           = Constants.device(iphone: isPhone).contentSpacing
        contentStack.verticalAlignment = .top
        contentStack.horizontalAlignment = .middle

        
        let circleButtonsStack      = ASStackLayoutSpec.vertical()
        circleButtonsStack.spacing  = Constants.circleButtonsSpacing
        circleButtonsStack.children = [favoriteButton, bookmarkButton]

        let relatedStack = ASRelativeLayoutSpec(horizontalPosition: .end, verticalPosition: .start, sizingOption: [], child: circleButtonsStack)
        let insetButtonsStack = ASInsetLayoutSpec(insets: UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right:-Constants.circleButtonsTrailing), child: relatedStack)
        let bookLayoutSpec = ASOverlayLayoutSpec(child: ratio, overlay: insetButtonsStack)
        let bookInsetOverlayLayoutSpec = ASRelativeLayoutSpec(horizontalPosition: .end,
                                                              verticalPosition: .end, sizingOption: [],
                                                              child: overlayTypeNode)
        let insetOverlayStack = ASInsetLayoutSpec(insets: UIEdgeInsets(top: 0, left: Constants.spacing, bottom: 0, right:-Constants.spacing), child: bookInsetOverlayLayoutSpec)
        let bookOverlayLayoutSpec = ASOverlayLayoutSpec(child: bookLayoutSpec,
                                                        overlay: insetOverlayStack)
        contentStack.children = [progressStack, bookOverlayLayoutSpec, bottomStack]
        
        let insetBackgroundStack = ASInsetLayoutSpec(insets: UIEdgeInsets(top: -Constants.spacing, left: -Constants.spacing/2, bottom: -Constants.spacing, right:-Constants.spacing/2), child: backgroundNode)
        let mainStack = ASOverlayLayoutSpec(child: contentStack, overlay: insetBackgroundStack)
        let relatedDeleteStack = ASRelativeLayoutSpec(horizontalPosition: .end, verticalPosition: .start, sizingOption: [], child: closeButton)
        closeButton.style.height = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        closeButton.style.width  = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        let insetEditButtonsStack = ASInsetLayoutSpec(insets: UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0), child: relatedDeleteStack)
        
        let deleteLayoutSpec = ASOverlayLayoutSpec(child: mainStack, overlay: insetEditButtonsStack)

        let mainCenterSpec = ASCenterLayoutSpec(horizontalPosition: .center, verticalPosition: .center, sizingOption: [], child: deleteLayoutSpec)

        mainCenterSpec.style.width = ASDimensionMake(constrainedSize.max.width)
        return mainCenterSpec
    }

    func showAdditionalDataIfNeeded() {
        guard isVisible else { return }
        DispatchQueue.main.async { [weak self] in
            if self?.hasAdditionalData == true, self?.favoriteButton.didAnimate == false {
                self?.favoriteButton.showComponents(true)
            }
            if self?.hasAdditionalData == true, self?.progressNode.didAnimateAppearence == false {
                self?.progressNode.showComponents(true)
            }
        }
    }
    
    open override func didEnterVisibleState() {
        super.didEnterVisibleState()
        var delay = 0.0
        var delayMultiplier: Double = 0.0
        if let attributes = layoutAttributes,
           let collection = owningNode as? ASCollectionNode,
           attributes.center.y < collection.bounds.height,
           let indexPath = indexPath
        {
            delayMultiplier = Double(indexPath.row)
        }
        if didAppearAnimation == .showAnimated {
            delay = Constants.animationDelay * Double(delayMultiplier)
        }
        willDisplay(with: delay)
    }
}

extension ManenoLibraryCellNode: ManenoDisplayProtocol {
    public var didAppearAnimation: ManenoBookCellNodeState {
        set { _didAppearAnimation = newValue }
        get { return _didAppearAnimation }
    }
    
    public func willDisplay(with delay: Double) {
        guard !didAnimate else { return }
        didAnimate = true
        switch didAppearAnimation {
        case .wait: break
            
        case .showAnimated:
            let startTime = DispatchTime.now() + .milliseconds(Int(delay * 1000))
            DispatchQueue.main.asyncAfter(deadline: startTime) { [weak self] in
                self?.bookNode.showComponents(true)
            }
            
            //3
            let progressDeadlineTime = startTime + .milliseconds(380)
            DispatchQueue.main.asyncAfter(deadline: progressDeadlineTime) { [weak self] in
                if self?.hasAdditionalData == true {
                    self?.progressNode.showComponents(true)
                }
            }
            
            //4
            let badgeDeadlineTime = startTime + .milliseconds(420)
            DispatchQueue.main.asyncAfter(deadline: badgeDeadlineTime) { [weak self] in
                self?.levelNode.showComponents(true)
            }
            
            let audioDeadlineTime = startTime + .milliseconds(525)
            DispatchQueue.main.asyncAfter(deadline: audioDeadlineTime) { [weak self] in
                self?.bookmarkButton.showComponents(true)
                self?.overlayTypeNode.showComponents(true)
                self?.audioNode.showComponents(true)
                self?.bookTypeNode.showComponents(true)
                self?.accessibleNode.showComponents(true)
                if self?.hasAdditionalData == true {
                    self?.favoriteButton.showComponents(true)
                }
            }
            
            //5
            let deadlineTime = startTime + .milliseconds(595)
            DispatchQueue.main.asyncAfter(deadline: deadlineTime) { [weak self] in
                self?.rateNode.showComponents(true)
            }
            
        case .forceShow:
            DispatchQueue.executeInMainThread { [weak self] in
                self?.bookmarkButton.showComponents(false)
                self?.bookNode.showComponents(false)
                self?.bookTypeNode.showComponents(false)
                self?.accessibleNode.showComponents(false)
                self?.audioNode.showComponents(false)
                self?.levelNode.showComponents(false)
                self?.rateNode.showComponents(false)
                self?.overlayTypeNode.showComponents(false)
                if self?.hasAdditionalData == true {
                    self?.favoriteButton.showComponents(false)
                    self?.progressNode.showComponents(false)
                }
            }
        }
    }
    open override func animateLayoutTransition(_ context: ASContextTransitioning) {
        if state == .edit {
            backgroundNode.isHidden = false
            closeButton.isHidden = false
            backgroundNode.alpha = 0
            closeButton.alpha = 0
            UIView.animate(withDuration: 0.3) { [weak self] in
                self?.backgroundNode.alpha = 0.7
                self?.closeButton.alpha = 1
            }
        } else {
            backgroundNode.isHidden = true
            closeButton.isHidden = true
        }
    }
    
    public func didEndDisplay() { }
}




