//
//  ManenoAnimationDisplayNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 25.07.2020.
//

import Foundation
import AsyncDisplayKit

public class ManenoAnimationDisplayNode: ASDisplayNode, ManenoShowAnimatedProtocol {
    var didAnimate = false
    
    public enum AnimationType {
        case pulse(CGFloat)
        case fade
        case simpleFade
        case bottomMoveAndFade
    }

    public var animationType: AnimationType = .pulse(0.5)
    
    //animated node, animation duration, animation delay
    public var contentSubnodes: [(ASDisplayNode, Double, Double)] {
        return []
    }
    
    public override func animateLayoutTransition(_ context: ASContextTransitioning) {
        guard context.isAnimated() else {
            super.animateLayoutTransition(context)
            return
        }
        //todo: change to scale ManenoBookCounterNode
        if didAnimate {
            var maxAnimationDuration = 0.0
            _ = contentSubnodes.map { (displayNode, duration, delay) -> Void in
                let animDuration = duration + delay
                if animDuration > maxAnimationDuration {
                    maxAnimationDuration = animDuration
                }
                
                switch animationType {
                case .pulse(let damping):
                    UIView.animate(withDuration: duration, delay: delay, usingSpringWithDamping: damping, initialSpringVelocity: 5, options: .curveEaseInOut, animations: {
                        displayNode.alpha     = 1
                        displayNode.frame     = context.finalFrame(for: displayNode)
                        displayNode.transform = CATransform3DMakeScale(1, 1, 1)

                    }) { (_) in
                    }

                case .fade:
                    UIView.animate(withDuration: duration, delay: delay,animations: {
                        displayNode.alpha     = 1
                        displayNode.frame     = context.finalFrame(for: displayNode)
                        displayNode.transform = CATransform3DMakeScale(1, 1, 1)
                    }) { (_) in
                    }
                    
                case .simpleFade:
                    displayNode.frame     = context.finalFrame(for: displayNode)
                    displayNode.transform = CATransform3DMakeScale(1, 1, 1)
                    displayNode.alpha     = 0
                    UIView.animate(withDuration: duration, delay: delay,animations: {
                        displayNode.alpha = 1
                    }) { (_) in
                    }
                    
                case .bottomMoveAndFade:
                    let finalFrame      = context.finalFrame(for: displayNode)
                    let margin: CGFloat = 10.0
                    displayNode.frame   = CGRect(origin: CGPoint(x: finalFrame.origin.x,
                                                                 y: finalFrame.origin.y + margin),
                                                 size: finalFrame.size)
                    displayNode.transform = CATransform3DMakeScale(1, 1, 1)
                    displayNode.alpha     = 0
                    UIView.animate(withDuration: duration, delay: delay,animations: {
                        displayNode.alpha = 1
                        displayNode.frame = context.finalFrame(for: displayNode)
                    }) { (_) in
                    }
                }
            }
            let roundedValue = maxAnimationDuration.rounded(.up)
            let deadlineTime = DispatchTime.now() + .seconds(Int(roundedValue))
            DispatchQueue.main.asyncAfter(deadline: deadlineTime) {
                context.completeTransition(true)
            }
        } else {
            super.animateLayoutTransition(context)
        }
    }
    public var animationDuration: Double {
        var maxAnimationDuration = 0.0
        _ = contentSubnodes.map { (displayNode, duration, delay) -> Void in
            let animDuration = duration + delay
            if animDuration > maxAnimationDuration {
                maxAnimationDuration = animDuration
            }
        }
        return maxAnimationDuration.rounded(.up)
    }
    
    public func showComponents(_ animated: Bool) {
        didAnimate = true
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
