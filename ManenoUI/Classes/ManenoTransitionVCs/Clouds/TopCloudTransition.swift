//
//  TopCloudTransition.swift
//  ManenoUI
//
//  Created by Denis Ryzhkov on 22.11.2022.
//

import UIKit

public class TopCloudTransition: NSObject, UIViewControllerAnimatedTransitioning, UINavigationControllerDelegate {
    public struct AnimationConfig {
        public let oneTimeTransition: Bool
        public let slideTransitionDuration: Double
        public let fadeTransitionDuration: Double
        public var transitionDuration: Double { slideTransitionDuration + fadeTransitionDuration }

        public static func makeOneTimeShort() -> AnimationConfig {
            AnimationConfig(oneTimeTransition: true, slideTransitionDuration: 1.3, fadeTransitionDuration: 0)
        }

        public static func makeOneTimeLongWithFade() -> AnimationConfig {
            AnimationConfig(oneTimeTransition: true, slideTransitionDuration: 1.7, fadeTransitionDuration: 0.3)
        }
    }

    public var config: AnimationConfig = AnimationConfig.makeOneTimeLongWithFade()

    private var operation = UINavigationController.Operation.push
    private weak var navigationController: UINavigationController?

    private let cloudsConstructor: TopCloudTransitionViewsConstructor

    public init(
        cloudsConstructor: TopCloudTransitionViewsConstructor = TopCloudTransitionViewsConstructorImpl(),
        config: AnimationConfig = AnimationConfig.makeOneTimeLongWithFade()
    ) {
        self.cloudsConstructor = cloudsConstructor
    }

    // MARK: - UINavigationControllerDelegate
    public func navigationController(
        _ navigationController: UINavigationController, animationControllerFor operation: UINavigationController.Operation,
        from fromVC: UIViewController,
        to toVC: UIViewController) -> UIViewControllerAnimatedTransitioning? {

            self.operation = operation
            self.navigationController = navigationController

            return self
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
            presentViewController(using: transitionContext)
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

        let springTiming = UISpringTimingParameters(dampingRatio: 1.00, initialVelocity: .zero)
        let slideAnimator = UIViewPropertyAnimator(duration: config.slideTransitionDuration, timingParameters: springTiming)
        slideAnimator.addAnimations { [weak self] in
            guard let cloudsContainer = self?.cloudsConstructor.cloudsContainer,
                  let cloudsHeight = self?.cloudsConstructor.cloudsContainerHeight else { return }

            cloudsContainer.transform = CGAffineTransform(translationX: 0, y: cloudsHeight)
        }

        let fadeAnimator = UIViewPropertyAnimator(duration: config.fadeTransitionDuration, curve: .easeInOut) { [weak self] in
            self?.cloudsConstructor.fade()
        }

        slideAnimator.addCompletion { [weak self] _ in
            toView.alpha = 1
            guard let self = self else { return }

            guard self.config.fadeTransitionDuration != 0 else {
                self.cloudsConstructor.removeClouds()
                transitionContext.completeTransition(!transitionContext.transitionWasCancelled)
                if self.config.oneTimeTransition {
                    self.navigationController?.delegate = nil
                }
                return
            }
            fadeAnimator.startAnimation()
        }

        if self.config.fadeTransitionDuration != 0 {
            fadeAnimator.addCompletion { [weak self] _ in
                guard let self = self else { return }

                self.cloudsConstructor.removeClouds()
                transitionContext.completeTransition(!transitionContext.transitionWasCancelled)
                if self.config.oneTimeTransition {
                    self.navigationController?.delegate = nil
                }

            }
        }

        slideAnimator.startAnimation()
    }
}

extension UISpringTimingParameters {
    convenience init(damping: CGFloat, response: CGFloat, initialVelocity: CGVector = .zero) {
        let stiffness = pow(2 * .pi / response, 2)
        let damp = 4 * .pi * damping / response
        self.init(mass: 1, stiffness: stiffness, damping: damp, initialVelocity: initialVelocity)
    }
}
