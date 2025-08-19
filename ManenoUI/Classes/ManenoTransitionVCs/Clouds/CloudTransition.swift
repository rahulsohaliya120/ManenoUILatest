//
//  CloudTransition.swift
//  ManenoUI
//
//  Created by Denis Ryzhkov on 16.11.2022.
//

import UIKit

public class CloudTransition: NSObject, UIViewControllerAnimatedTransitioning, UINavigationControllerDelegate {
    
    enum CloudsPosition {
        case top
        case bottom
    }
    
    public struct AnimationConfig {
        public let oneTimeTransition: Bool
        public let transitionDuration: Double
        public let fadeDelayFactor: Double
        
        public var showTopViewDelayFactor: Double { fadeDelayFactor - 0.01 }
        public static func makeOneTimeShort() -> AnimationConfig {
            AnimationConfig(oneTimeTransition: true, transitionDuration: 1.0, fadeDelayFactor: 0.8)
        }

        public static func makeOneTimeLongWithFade() -> AnimationConfig {
            AnimationConfig(oneTimeTransition: true, transitionDuration: 1.7, fadeDelayFactor: 0.8)
        }
    }
    
    public var config: AnimationConfig = AnimationConfig.makeOneTimeLongWithFade()
    
    private var operation = UINavigationController.Operation.push
    private weak var navigationController: UINavigationController?
    
    private let cloudsConstructor: CloudTransitionViewsConstructor
    
    public init(cloudsConstructor: CloudTransitionViewsConstructor = CloudTransitionViewsConstructorImpl()) {
        self.cloudsConstructor = cloudsConstructor
    }
    
    // MARK: - UINavigationControllerDelegate
    public func navigationController(
        _ navigationController: UINavigationController, animationControllerFor operation: UINavigationController.Operation,
        from fromVC: UIViewController,
        to toVC: UIViewController) -> UIViewControllerAnimatedTransitioning? {
            
            self.operation = operation
            self.navigationController = navigationController
            if operation == .push {
                return self
            }
            
            return nil
        }
    
    // MARK: - UIViewControllerAnimatedTransitioning
    public func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        return config.transitionDuration
    }
    
    public func animateTransition(using transitionContext: UIViewControllerContextTransitioning) {
        switch operation {
        case .push:
            presentViewController(using: transitionContext)
        case .pop:
            break
        default:
            break
        }
    }
    
    
    func presentViewController(using transitionContext: UIViewControllerContextTransitioning) {
        guard let toView = transitionContext.view(forKey: .to) else {
            return
        }
        
        let containerView = transitionContext.containerView
        
        containerView.addSubview(toView)
        toView.alpha = 0
        
        cloudsConstructor.addClouds(to: containerView)

        let animator = UIViewPropertyAnimator(duration: config.transitionDuration, curve: .linear) { [weak self] in
            guard let self = self else { return }
            
            let topCloudsViews = self.cloudsConstructor.topCloudsViews
            let bottomCloudsViews = self.cloudsConstructor.bottomCloudsViews
            
            let screenHeight = containerView.frame.height
            
            let topCloudsContainerRatio = self.cloudsConstructor.cloudsContainerRatio
            let topCloudsHeight = containerView.frame.width / topCloudsContainerRatio + screenHeight
            topCloudsViews.forEach({ $0.transform = CGAffineTransform(translationX: 0, y: topCloudsHeight) })
            
            let bottomCloudsContainerRatio = self.cloudsConstructor.cloudsContainerRatio
            let bottomCloudsHeight = containerView.frame.width / bottomCloudsContainerRatio + screenHeight
            bottomCloudsViews.forEach({ $0.transform = CGAffineTransform(translationX: 0, y: -bottomCloudsHeight) })
        }
        
        animator.addAnimations({ [weak self] in
            self?.cloudsConstructor.fade()
        }, delayFactor: config.fadeDelayFactor)
        
        animator.addCompletion { [weak self] _ in
            guard let self = self else { return }
            
            self.cloudsConstructor.removeClouds()
            transitionContext.completeTransition(!transitionContext.transitionWasCancelled)
            if self.config.oneTimeTransition {
                self.navigationController?.delegate = nil
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + config.transitionDuration * config.showTopViewDelayFactor) {
            toView.alpha = 1
        }
        
        animator.startAnimation()
    }
}
