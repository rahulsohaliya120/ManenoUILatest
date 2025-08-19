//
//  ViewTransitionAnimator.swift
//  ManenoUI
//
//  Created by Evgeniya on 28.09.2020.
//

import Foundation
import UIKit

public protocol ManenoViewTransitionAnimatorProtocol {
    var animatedView: UIView { get }
}

protocol ManenoViewTransitionAnimatorDelegate: AnyObject {
    func completeTransition(_ didComplete: Bool)
}

public class ManenoViewTransitionAnimator: NSObject, UIViewControllerAnimatedTransitioning {
    public var duration = 0.8
    public var rotationOffset: CGFloat = 8.0

    public var presenting = true
    weak var delegate: ManenoViewTransitionAnimatorDelegate?
    
    public func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        return duration
    }
    
    public func animateTransition(using transitionContext: UIViewControllerContextTransitioning) {
        guard let transitionFromVC = transitionContext.viewController(forKey: .from) as? ManenoViewTransitionAnimatorProtocol,
              let transitionToVC = transitionContext.viewController(forKey: .to) as? ManenoViewTransitionAnimatorProtocol,
              let fromContentView = transitionContext.view(forKey: .from),
              let toContentView = transitionContext.view(forKey: .to) else { return }
        
        let bigView   = presenting ? transitionFromVC.animatedView : transitionToVC.animatedView
        let smallView = presenting ? transitionToVC.animatedView : transitionFromVC.animatedView
        
        guard let fakeBigImageView = bigView.copy() as? UIView else {
            fatalError("Needs to comform NSCopying protocol")
        }
        
        let initialFrame = bigView.bounds
        let finalFrame   = smallView.bounds
        
        let xScaleFactor = finalFrame.width / initialFrame.width
        let yScaleFactor = finalFrame.height / initialFrame.height
        
        let containerView = transitionContext.containerView
        containerView.addSubview(toContentView)
        containerView.addSubview(fakeBigImageView)
        
        smallView.isHidden = true
        bigView.isHidden   = true
        
        let smallViewCenterPoint = toContentView.convert(smallView.center, to: containerView)
        let bigViewCenterPoint = toContentView.convert(bigView.center, to: containerView)
        let rotateTransform = CATransform3DMakeRotation( -rotationOffset * .pi/180, 0, 0, 1)

        let rotateAndMoveAnimation = { [weak self] in
            guard let s = self else { return }
            let scaleTransform = CATransform3DMakeScale(xScaleFactor * 0.8, yScaleFactor * 0.8, 1)
            let concat = CATransform3DConcat(scaleTransform, rotateTransform)
            
            fakeBigImageView.layer.transform = CATransform3DConcat(concat, smallView.layer.transform)
            fakeBigImageView.center = CGPoint(x: smallViewCenterPoint.x, y: smallViewCenterPoint.y - s.rotationOffset * 2)
        }
        
        let scaleAnimation = {
            let scaleTransform = CATransform3DMakeScale(xScaleFactor, yScaleFactor, 1)
            fakeBigImageView.layer.transform = CATransform3DConcat(scaleTransform, smallView.layer.transform)
            fakeBigImageView.center = smallViewCenterPoint
        }
        
        if presenting {
            fakeBigImageView.center = bigView.center
            containerView.bringSubviewToFront(fromContentView)
            containerView.bringSubviewToFront(fakeBigImageView)
        } else {
            fakeBigImageView.center = smallView.center
            containerView.bringSubviewToFront(toContentView)
            containerView.bringSubviewToFront(fakeBigImageView)
            scaleAnimation()
        }

        let moveAnimationDuration  = duration * 0.6
        let scaleAnimationDuration = duration * 0.4
        
        if presenting {
            UIView.animate(withDuration: moveAnimationDuration, delay: 0, options: [.curveLinear]) {
                rotateAndMoveAnimation()
            } completion: { (_) in
                UIView.animate(withDuration: scaleAnimationDuration, delay: 0, options: [.curveEaseOut], animations: {
                    scaleAnimation()
                }, completion: { (_) in
                    bigView.isHidden = false
                    smallView.isHidden = false
                    fakeBigImageView.removeFromSuperview()
                    transitionContext.completeTransition(true)
                })
            }
        } else {
            UIView.animate(withDuration: scaleAnimationDuration, delay: 0, options: [.curveLinear]) {
                rotateAndMoveAnimation()
            } completion: { (_) in
                UIView.animate(withDuration: moveAnimationDuration, delay: 0, options: [.curveEaseOut], animations: {
                    fakeBigImageView.transform = bigView.transform
                    fakeBigImageView.center = bigViewCenterPoint
                    
                }, completion: { (_) in
                    bigView.isHidden = false
                    smallView.isHidden = false
                    fakeBigImageView.removeFromSuperview()

                    if let delegate = self.delegate {
                        delegate.completeTransition(true)
                    }
                    transitionContext.completeTransition(true)
                })
            }
        }
    }
}

