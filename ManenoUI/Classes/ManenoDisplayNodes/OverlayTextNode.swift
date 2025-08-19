//
//  OverlayTextNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 18.05.2021.
//

import Foundation
import AsyncDisplayKit
import ManenoAccessibility

class OverlayTextNode: ManenoAnimationDisplayNode {
    private let backgroundNode = ASDisplayNode()
    private let textNode       = ASTextNode()
    private var insets = UIEdgeInsets(top: 0.0, left: 10.0, bottom: 0.0, right: 10.0)

    public var text: String? {
        didSet {
            guard let text = text else { return }
            textNode.makeLine(with: text, font: textStyle.font, textColor: textStyle.color, numberOfLines: 3)
        }
    }

    public var textStyle: ManenoTextStyle = ManenoTextStyle.captionBold1 {
        didSet {
            guard let text = text else { return }
            textNode.makeLine(with: text, font: textStyle.font, textColor: textStyle.color, numberOfLines: 3)
        }
    }
    
    enum Constraints {
        static var defaultHeight: CGFloat { 36.0 * FontMetrics.scaler }
    }
    
    //3 change data here to change animation duration, animation delay
    public override var contentSubnodes: [(ASDisplayNode, Double, Double)] {
        return [(backgroundNode, 0.3, 0),
                (textNode, 0.3, 0)]
    }

    
    override init() {
        super.init()
        backgroundColor = .clear
        backgroundNode.backgroundColor = .manenoBgSolitude
        animationType = .pulse(0.65)
        
        textStyle = ManenoTextStyle.captionBold1
        automaticallyManagesSubnodes = true
    }
    
    override func layoutDidFinish() {
        super.layoutDidFinish()
        backgroundNode.cornerRadius = Constraints.defaultHeight / 2
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        backgroundNode.cornerRadius = Constraints.defaultHeight / 2
        let minHeight = text?.height(with: textStyle, width: constrainedSize.max.width) ?? 0
        let calculatedHeight = max(Constraints.defaultHeight, minHeight + insets.top + insets.bottom)
        
        style.height = ASDimensionMake(calculatedHeight)
        textNode.style.width = ASDimensionMake(constrainedSize.max.width)

        if didAnimate {
            let stack = ASStackLayoutSpec()
            stack.verticalAlignment = .center
            stack.children = [textNode]

            let insetsStack = ASInsetLayoutSpec(insets: insets, child: stack)
            let overlayStack = ASOverlayLayoutSpec(child: backgroundNode, overlay: insetsStack)
            
            return overlayStack
        } else {
            return ASLayoutSpec()
        }
    }
    
    private func calculateTextWidth() -> CGFloat {
        let lvlWidth = text?.width(with: textStyle) ?? 0
        return lvlWidth + insets.left + insets.right
    }
}
