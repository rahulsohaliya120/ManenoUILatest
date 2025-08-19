//
//  ManenoLibraryCellNode2.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.05.2021.
//

import Foundation
import AsyncDisplayKit
import ManenoAccessibility

public class ManenoLibraryCellNode2: ASCellNode {
    private let favoriteButton  = ManenoImageNode.animatedImageNode(.like)
    private let bookmarkButton  = ManenoImageNode.animatedImageNode(.bookmark)
    private let progressNode    = ManenoBookProgressNode()
    private let bookNode        = ManenoBookNetworkBookNode(animationDirection: .bottomToTop)
    private let overlayTypeNode = OverlayTextNode()
    
    
    private let topNode      = TopHeaderNode()
    private let middleNode   = ASDisplayNode()
    private let bottomNode   = BottomNode()
    
    private var _didAppearAnimation: ManenoBookCellNodeState = .wait
    
    //MARK: - public properties
    public var badgeStyle: ManenoTextStyle {
        set { bottomNode.badgeStyle = newValue }
        get { bottomNode.badgeStyle }
    }
    
    public enum Constants {
        public static var defaultSize: CGSize {
            let scaleFactor = FontMetrics.scaler
            let cellWidth = 176 + leadingMargin + trailingMargin
            return CGSize(width: cellWidth * scaleFactor, height: 349 * scaleFactor)
        }
        public static let appearAnimationDelay = 0.08
        static var leadingMargin : CGFloat { 0 * FontMetrics.scaler }
        static var trailingMargin: CGFloat { 0 * FontMetrics.scaler }
    }
    
    public var bookURL: URL? {
        set { bookNode.url = newValue }
        get { bookNode.url }
    }
    
    public var progress: CGFloat {
        set { progressNode.progress = newValue }
        get { progressNode.progress }
    }
    
    public var rate: Double? {
        set { topNode.rate = newValue }
        get { topNode.rate }
    }
    
    public var levelText: String? {
        set { bottomNode.levelText = newValue }
        get { bottomNode.levelText }
    }
    
    public var badgeCount: String? {
        set { bottomNode.badgeCount = newValue }
        get { bottomNode.badgeCount }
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
    
    public var isBookmarkSelected: Bool {
        set { bookmarkButton.isSelected = newValue }
        get { bookmarkButton.isSelected }
    }
    
    public var isFavoriteSelected: Bool {
        set { favoriteButton.isSelected = newValue }
        get { favoriteButton.isSelected }
    }
    
    public var favoriteDidSelect: (() -> ())?
    public var bookmarkDidSelect: (() -> ())?
    
    public var aspectRatio: CGFloat = 1
    
    public override init() {
        super.init()
        middleNode.backgroundColor = .clear
        backgroundColor = .clear
        clipsToBounds = false

        progressNode.alpha = 0
        progressNode.progressStyle = .blue
        
        favoriteButton.addTarget(self, action: #selector(favoriteDidTapped(_:)), for: .touchUpInside)
        bookmarkButton.addTarget(self, action: #selector(bookmarkDidTapped(_:)), for: .touchUpInside)

        automaticallyManagesSubnodes = true
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        let ratioStack = ASRatioLayoutSpec(ratio: self.aspectRatio, child: bookNode)
        let cellWidth = constrainedSize.max.width - Constants.leadingMargin - Constants.trailingMargin
        let bookWidth = cellWidth * 0.82
        ratioStack.style.width = ASDimensionMake(bookWidth)

        topNode.style.height    = ASDimensionMake(0.13 * constrainedSize.max.height)
        middleNode.style.height = ASDimensionMake(0.58 * constrainedSize.max.height)
        
        favoriteButton.style.height = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        favoriteButton.style.width  = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        
        bookmarkButton.style.height = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        bookmarkButton.style.width  = ASDimensionMake(ManenoImageNode.SizeConstants.buttonWidth)
        
        let circleButtonsStack      = ASStackLayoutSpec.vertical()
        circleButtonsStack.spacing  = 8
        circleButtonsStack.children = [favoriteButton, bookmarkButton]

        let centerSpec = ASCenterLayoutSpec(centeringOptions: .XY, sizingOptions: [], child: ratioStack)
        let bookCenterSpec = ASOverlayLayoutSpec(child: middleNode, overlay: centerSpec)

        let relatedStack = ASRelativeLayoutSpec(horizontalPosition: .end, verticalPosition: .start, sizingOption: [], child: circleButtonsStack)
        let insetButtonsStack = ASInsetLayoutSpec(insets: UIEdgeInsets(top: 0, left: 0, bottom: 0, right:Constants.trailingMargin), child: relatedStack)
        let bookLayoutSpec = ASOverlayLayoutSpec(child: bookCenterSpec, overlay: insetButtonsStack)
        
        overlayTypeNode.style.width  = ASDimensionMake(bookWidth * 0.82)
        
        let bookInsetOverlayLayoutSpec = ASRelativeLayoutSpec(horizontalPosition: .end,
                                                              verticalPosition: .end, sizingOption: [],
                                                              child: overlayTypeNode)
        let bookOverlayLayoutSpec = ASOverlayLayoutSpec(child: bookLayoutSpec,
                                                        overlay: bookInsetOverlayLayoutSpec)

        
        let leadingMargin    = (cellWidth - bookWidth + 10.0) / 2
        let bookInsets       = UIEdgeInsets(top: 0, left: leadingMargin + Constants.leadingMargin,
                                            bottom: 0, right:leadingMargin + Constants.trailingMargin)
        let bottomInsetStack = ASInsetLayoutSpec(insets: bookInsets, child: bottomNode)
        
        progressNode.style.width  = ASDimensionMake(cellWidth * 0.32)
        progressNode.style.height = ASDimensionMake(10.0 * FontMetrics.scaler)
        
        let horizontalStack               = ASStackLayoutSpec.horizontal()
        horizontalStack.justifyContent    = .spaceBetween
        horizontalStack.verticalAlignment = .center
        horizontalStack.children = [topNode, progressNode]
        let topInsetStack = ASInsetLayoutSpec(insets: bookInsets, child: horizontalStack)

        let headerStack = ASStackLayoutSpec.vertical()
        headerStack.spacing = 0
        headerStack.children = [topInsetStack, bookOverlayLayoutSpec, bottomInsetStack]
        return headerStack
    }
    
    fileprivate func showProgressBarAnimation(_ animated: Bool) {
        progressNode.showComponents(animated)
        let animationDuration: TimeInterval = animated ? progressNode.animationDuration : 0
        UIView.animate(withDuration: animationDuration) {
            self.progressNode.alpha = 1.0
        }
    }
    
    @objc private func favoriteDidTapped(_ sender: UIButton) {
        isFavoriteSelected = !isFavoriteSelected
        favoriteDidSelect?()
    }
    
    @objc private func bookmarkDidTapped(_ sender: UIButton) {
        isBookmarkSelected = !isBookmarkSelected
        bookmarkDidSelect?()
    }
}

extension ManenoLibraryCellNode2: ManenoDisplayProtocol {
    public var didAppearAnimation: ManenoBookCellNodeState {
        set { _didAppearAnimation = newValue }
        get { return _didAppearAnimation }
    }
    
    public func willDisplay(with delay: Double) {
        switch didAppearAnimation {
        case .wait: break
            
        case .showAnimated:
            let time: DispatchTime
            if delay < 1 {
                time = DispatchTime.now() + .milliseconds(Int(delay * 1000))
            } else {
                time = DispatchTime.now() + .seconds(Int(delay.rounded()))
            }

            DispatchQueue.main.asyncAfter(deadline: time) { [weak self] in
                self?.bookNode.showComponents(true)
                self?.topNode.showComponents(true)
            }
            
            let progressDeadlineTime = time + .milliseconds(150)
            DispatchQueue.main.asyncAfter(deadline: progressDeadlineTime) { [weak self] in
                self?.showProgressBarAnimation(true)
            }
            
            let buttonsDeadlineTime = time + .milliseconds(170)
            DispatchQueue.main.asyncAfter(deadline: buttonsDeadlineTime) { [weak self] in
                self?.favoriteButton.showComponents(true)
                self?.bookmarkButton.showComponents(true)
                self?.overlayTypeNode.showComponents(true)
            }
            
            let bottomDeadlineTime = time + .milliseconds(200)
            DispatchQueue.main.asyncAfter(deadline: bottomDeadlineTime) { [weak self] in
                self?.bottomNode.showComponents(true)
            }

            
        case .forceShow:
            bookNode.showComponents(false)
            favoriteButton.showComponents(false)
            bookmarkButton.showComponents(false)
            topNode.showComponents(false)
            showProgressBarAnimation(false)
            bottomNode.showComponents(false)
            overlayTypeNode.showComponents(false)
        }
    }
    public func didEndDisplay() { }
}
