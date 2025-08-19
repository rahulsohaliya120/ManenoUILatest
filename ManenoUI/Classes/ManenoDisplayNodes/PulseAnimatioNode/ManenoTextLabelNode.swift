//
//  ManenoTextLabelNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 24.07.2020.
//

import Foundation
import AsyncDisplayKit

class ManenoTextLabelNode: ManenoAnimationDisplayNode {
    private let backgroundNode = ASDisplayNode()
    private let imageNode      = ASImageNode()
    private let textNode       = ASTextNode()
    
    enum Constants {
        static let spacing: CGFloat = 6.0
        static let textFont = UIFont.manenoMontserratOrSystem(of: 13.0, weight: .semibold)
        static let animationDuration: TimeInterval = 0.3
    }
    
    var text: String? {
        didSet {
            textNode.makeLine(with: text, font: Constants.textFont, textColor: .white, numberOfLines: 1)
        }
    }
    
    var image: UIImage? {
        didSet {
            imageNode.image = image
        }
    }
    
    var color: UIColor? {
        didSet {
            backgroundNode.backgroundColor = color
        }
    }
    
    public override var contentSubnodes: [(ASDisplayNode, Double, Double)] {
        return [(backgroundNode, Constants.animationDuration, 0),
                (imageNode, Constants.animationDuration, 0),
                (textNode, Constants.animationDuration, 0)]
    }
    
    override init() {
        super.init()
        automaticallyManagesSubnodes = true
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            imageNode.style.width = ASDimensionMake(Constants.textFont.lineHeight)
            imageNode.style.height = ASDimensionMake(Constants.textFont.lineHeight)
            backgroundNode.cornerRadius = constrainedSize.min.height / 2
            
            let contentStack = ASStackLayoutSpec.horizontal()
            contentStack.spacing = Constants.spacing
            contentStack.verticalAlignment = .center
            contentStack.horizontalAlignment = .middle
            contentStack.children = [imageNode, textNode]
            
            let overlayStack = ASOverlayLayoutSpec(child: backgroundNode, overlay: contentStack)
            return overlayStack
        } else {
            return ASLayoutSpec()
        }
    }
}
