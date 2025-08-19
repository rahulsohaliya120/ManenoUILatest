//
//  ManenoAnimatedNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 12.09.2020.
//

import Foundation
import AsyncDisplayKit

public class ManenoAnimatedNode: ASDisplayNode {
    private let contentNode: ASDisplayNode
    private let insets: UIEdgeInsets
    private let size: CGSize
    var didAnimate = false

    public init(view: UIView, insets: UIEdgeInsets) {
        self.insets = insets
        self.size = view.frame.size
        self.contentNode = ASDisplayNode(viewBlock: { () -> UIView in
            return view
        })
        super.init()
        automaticallyManagesSubnodes = true
        clipsToBounds = false
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            contentNode.style.width = ASDimensionMake(size.width)
            contentNode.style.height = ASDimensionMake(size.height)
            return ASInsetLayoutSpec(insets: insets, child: contentNode)
        } else {
            let fakeStack = ASStackLayoutSpec.vertical()
            fakeStack.style.minWidth  = ASDimensionMakeWithPoints(size.width + insets.right + insets.left)
            fakeStack.style.minHeight = ASDimensionMakeWithPoints(size.height + insets.top + insets.bottom)
            return fakeStack
        }
    }
    
    public override func animateLayoutTransition(_ context: ASContextTransitioning) {
        guard context.isAnimated() else {
            super.animateLayoutTransition(context)
            return
        }
        
        contentNode.alpha = 0
        contentNode.transform = CATransform3DMakeScale(0.1, 0.1, 1)
        contentNode.anchorPoint = CGPoint(x: 0, y: 0.5)
        
        UIView.animate(withDuration: animationDuration, delay: 0, options: .curveEaseInOut, animations: {
            self.contentNode.alpha = 1
            self.contentNode.transform = CATransform3DMakeScale(1, 1, 1)
        }) { context.completeTransition($0) }
    }
    
}

extension ManenoAnimatedNode: ManenoShowAnimatedProtocol {
    public var animationDuration: Double {
        return 0.2
    }
    
    public func showComponents(_ animated: Bool) {
        didAnimate = true
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
