//
//  BottomNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 13.05.2021.
//

import Foundation
import AsyncDisplayKit
import ManenoAccessibility

class BottomNode: ManenoAnimationDisplayNode {
    private let badgeNode      = BadgeNode()
    private let levelNode      = ASTextNode2()
    private let audioButton    = ASButtonNode()
    private let bookTypeButton = ASButtonNode()
    
    public enum Constants {
        static var buttonWidth       : CGFloat { 15.0 * FontMetrics.scaler }
        static let animationDuration : Double  = 0.3
        static let topMargin         : CGFloat = 20.0
        static let buttonSpace       : CGFloat = 10.0
        
        static func calculateButtonsWidth() -> CGFloat {
            return buttonSpace + buttonWidth * 2
        }
    }
    
    public override var contentSubnodes: [(ASDisplayNode, Double, Double)] {
        return [(levelNode, Constants.animationDuration, 0),
                (badgeNode, Constants.animationDuration, 0.004),
                (audioButton, Constants.animationDuration, 0.08),
                (bookTypeButton, Constants.animationDuration, 0.1)]
    }
    
    
    public var levelText: String? {
        didSet {
            levelNode.attributedText = NSAttributedString.attributedString(string: levelText, style: textStyle)
        }
    }
    
    public var textStyle: ManenoTextStyle = ManenoTextStyle.captionBold1 {
        didSet {
            levelNode.attributedText = NSAttributedString.attributedString(string: levelText, style: textStyle)
            audioButton.tintColor    = textStyle.color
            bookTypeButton.tintColor = textStyle.color
        }
    }
    
    public var badgeStyle: ManenoTextStyle = ManenoTextStyle.CellText.libraryBadge.style() {
        didSet {
            badgeNode.font    = badgeStyle.font
            badgeNode.bgColor = badgeStyle.color
        }
    }
    
    public var badgeCount: String? {
        didSet {
            badgeNode.text = badgeCount
        }
    }
    
    public override init() {
        super.init()
        backgroundColor = .clear//.purple
        animationType = .bottomMoveAndFade

        audioButton.tintColor    = textStyle.color
        audioButton.style.width  = ASDimensionMake(Constants.buttonWidth)
        audioButton.style.height = ASDimensionMake(Constants.buttonWidth)
        let audioImg = UIImage.manenoAudio?.withRenderingMode(.alwaysTemplate)
        audioButton.setBackgroundImage(audioImg, for: .normal)
        
        bookTypeButton.tintColor    = textStyle.color
        bookTypeButton.style.width  = ASDimensionMake(Constants.buttonWidth)
        bookTypeButton.style.height = ASDimensionMake(Constants.buttonWidth)
        let bookImg = UIImage.manenoBook?.withRenderingMode(.alwaysTemplate)
        bookTypeButton.setBackgroundImage(bookImg, for: .normal)
        
        badgeNode.font      = badgeStyle.font
        badgeNode.textColor = .white
        badgeNode.bgColor   = badgeStyle.color
    }

    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            let badgeStack               = ASStackLayoutSpec.horizontal()
            badgeStack.spacing           = Constants.buttonSpace
            badgeStack.verticalAlignment = .center
            badgeStack.children          = [levelNode, badgeNode]
            
            let buttonStack               = ASStackLayoutSpec.horizontal()
            buttonStack.spacing           = Constants.buttonSpace
            buttonStack.verticalAlignment = .center
            buttonStack.children          = [bookTypeButton, audioButton]
            
            let isVertical = (self.calculateTextWidth() + Constants.calculateButtonsWidth()) >= constrainedSize.max.width
            let bottomStack            = ASStackLayoutSpec()
            bottomStack.direction      = isVertical ? .vertical : .horizontal
            bottomStack.justifyContent = .spaceBetween
            bottomStack.children       = [badgeStack, buttonStack]
            return ASInsetLayoutSpec(insets: UIEdgeInsets(top: Constants.topMargin, left: 0, bottom: 0, right: 0), child: bottomStack)
        } else {
            return ASLayoutSpec()
        }
    }
    
    private func calculateTextWidth() -> CGFloat {
        let lvlWidth = levelText?.width(with: textStyle) ?? 0
        return lvlWidth + Constants.buttonSpace + badgeNode.calculatedSize().width
    }
}
