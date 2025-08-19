//
//  TopHeaderNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 13.05.2021.
//

import Foundation
import AsyncDisplayKit
import ManenoAccessibility

class TopHeaderNode: ManenoAnimationDisplayNode {
    private let rateTextNode  = ASTextNode2()
    private let rateImageNode = ASImageNode()
    
    public override var contentSubnodes: [(ASDisplayNode, Double, Double)] {
        return [(rateImageNode, 0.4, 0),
                (rateTextNode, 0.4, 0.05)]
    }
    
    var textStyle: ManenoTextStyle = ManenoTextStyle.paragraphBold4 {
        didSet {
            updateText()
        }
    }
    
    var rate: Double? {
        didSet {
            updateText()
        }
    }
    
    private func updateText() {
        guard let rate = rate else { return }
        rateTextNode.attributedText = NSAttributedString.attributedString(string: String(rate), style: textStyle)
    }
    
    override init() {
        super.init()
        backgroundColor = .clear
        animationType = .simpleFade
        rateImageNode.image = .manenoStar
        automaticallyManagesSubnodes = true
        rateTextNode.alpha = 0
        rateImageNode.alpha = 0
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        rateImageNode.style.width  = ASDimensionMake(12 * FontMetrics.scaler)
        rateImageNode.style.height = ASDimensionMake(12 * FontMetrics.scaler)

        let ratingStack = ASStackLayoutSpec.horizontal()
        ratingStack.spacing = 5.0
        ratingStack.verticalAlignment = .center
        ratingStack.children = [rateImageNode, rateTextNode]
        return ratingStack
    }
}
