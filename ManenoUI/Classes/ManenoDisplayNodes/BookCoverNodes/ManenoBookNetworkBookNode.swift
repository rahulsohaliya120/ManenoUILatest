//
//  ManenoBookNetworkBookNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.05.2021.
//

import Foundation
import AsyncDisplayKit

class ManenoBookNetworkBookNode: ASDisplayNode {
    private let imageNode = BookImageNode()
    var didAnimate = false
    
    enum AnimationDirection {
        case rightToLeft
        case bottomToTop
    }
    let animationDirection: AnimationDirection

    public var url: URL? {
        set { imageNode.url = newValue }
        get { return imageNode.url }
    }
    
    init(animationDirection: AnimationDirection) {
        self.animationDirection = animationDirection
        super.init()
        imageNode.alpha = 0.0

        let randomDouble       = CGFloat.random(in: -2...2)
        imageNode.transform    = CATransform3DMakeRotation(randomDouble * .pi/180, 0, 0, 1)
        imageNode.cornerRadius = 4.0
        imageNode.anchorPoint  = CGPoint(x: 0, y: 1)
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            let centerLayout = ASCenterLayoutSpec(centeringOptions: .XY, sizingOptions: [], child: imageNode)
            return centerLayout
        } else {
            return ASLayoutSpec()
        }
    }
    
    public override func animateLayoutTransition(_ context: ASContextTransitioning) {
        let finalFrame = context.finalFrame(for: imageNode)
        guard context.isAnimated() else {
            imageNode.frame = finalFrame
            imageNode.alpha = 1
            super.animateLayoutTransition(context)
            return
        }
        if didAnimate {
            switch self.animationDirection {
            case .rightToLeft:
                let supernodeWidth = supernode?.bounds.width ?? 0
                let margin: CGFloat = finalFrame.width + supernodeWidth * 1.5
                imageNode.frame = CGRect(origin: CGPoint(x: finalFrame.origin.x + margin, y: finalFrame.origin.y), size: finalFrame.size)
                //1
                UIView.animate(withDuration: animationDuration, delay: 0.0, usingSpringWithDamping: 0.5, initialSpringVelocity: 1, options: .curveEaseInOut, animations: {
                    self.imageNode.frame = finalFrame
                    self.imageNode.alpha = 1
                }){ context.completeTransition($0) }
                
                
            default:
                let margin: CGFloat = finalFrame.height * 0.2
                imageNode.frame = CGRect(origin: CGPoint(x: finalFrame.origin.x, y: finalFrame.origin.y + margin), size: finalFrame.size)
                let finalTransform = self.imageNode.transform
                imageNode.transform = CATransform3DMakeRotation(35 * .pi/180, 0, 0, 1)
                
                //1
                UIView.animate(withDuration: animationDuration, delay: 0.0, usingSpringWithDamping: 0.9, initialSpringVelocity: 1, options: .curveEaseInOut, animations: {
                    self.imageNode.frame = finalFrame
                    self.imageNode.alpha = 1
                    self.imageNode.transform = finalTransform
                }){ context.completeTransition($0) }
            }
            
        } else {
            super.animateLayoutTransition(context)
        }
    }
}

extension ManenoBookNetworkBookNode: ManenoShowAnimatedProtocol {
    public var animationDuration: Double {
        switch self.animationDirection {
        case .rightToLeft:
            return 1.0
            
        default:
            return 0.6
        }
    }
    
    public func showComponents(_ animated: Bool) {
        didAnimate = true
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
