//
//  ManenoBookNetworkPreviewNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 24.07.2020.
//

import Foundation
import AsyncDisplayKit
public enum ManenoBookNetworkPreviewStyle {
    case fixedRotation
    case dynamicRotation
}
public class ManenoBookNetworkPreviewNode: ASDisplayNode {
    private let imageNode = ASNetworkImageNode()
    var didAnimate = false
    
    public var url: URL? {
        set { imageNode.url = newValue }
        get { return imageNode.url }
    }
    public var image: UIImage? {
        set { imageNode.image = newValue }
        get { return imageNode.image }
    }

    public enum AnimationDirection {
        case rightToLeft
        case bottomToTop
    }

    let animationDirection: AnimationDirection
    
    public init(
        animationDirection: AnimationDirection,
        style: ManenoBookNetworkPreviewStyle = .dynamicRotation
    ) {
        self.animationDirection = animationDirection
        super.init()
        
        imageNode.alpha = 0.0
        var randomDouble = CGFloat.random(in: -7...7)
        switch style {
            
        case .fixedRotation:
            randomDouble = -6.0
            didAnimate = true
        case .dynamicRotation:
            break
        }
        imageNode.transform = CATransform3DMakeRotation(randomDouble * .pi/180, 0, 0, 1)
        imageNode.cornerRadius = 4.0
        
        shadowOpacity = 0.9
        shadowRadius  = 4.0
        shadowOffset = CGSize(width: 2, height: 10)
        shadowColor  = UIColor.black.withAlphaComponent(0.2).cgColor
        
        addSubnode(imageNode)
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            return ASCenterLayoutSpec(centeringOptions: .XY, sizingOptions: [], child: imageNode)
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
                let margin: CGFloat = finalFrame.height * 1.2
                imageNode.frame = CGRect(origin: CGPoint(x: finalFrame.origin.x, y: finalFrame.origin.y + margin), size: finalFrame.size)
                let finalTransform = self.imageNode.transform
                imageNode.transform = CATransform3DMakeRotation(90 * .pi/180, 0, 0, 1)
                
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

extension ManenoBookNetworkPreviewNode: ManenoShowAnimatedProtocol {
    public var animationDuration: Double {
        switch self.animationDirection {
        case .rightToLeft:
            return 1.0
            
        default:
            return 0.8
        }
    }
    
    public func showComponents(_ animated: Bool) {
        didAnimate = true
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
