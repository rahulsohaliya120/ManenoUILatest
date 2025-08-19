//
//  OpenBookTransitionVC.swift
//  ManenoUI
//
//  Created by Evgeniya on 28.09.2020.
//

import UIKit

public class BookTransitionHandler: NSObject, UIViewControllerTransitioningDelegate {
    private let transition = ManenoViewTransitionAnimator()
    private let bookView: BookAnimationView
    private let scaleAnimationDuration = 0.8
    private let bookOpenAnimationDuration = 5.5

    public init(bookView: BookAnimationView) {
        self.bookView = bookView
        super.init()
        transition.delegate = self
        reset()
    }
    
    public func appearBookAnimation(completion: @escaping (() -> ())) {
        reset()
        let bounds = bookView.superview?.bounds ?? UIScreen.main.bounds
        UIView.animate(withDuration: scaleAnimationDuration, delay: 0, options: [.curveEaseInOut]) {
            self.bookView.center = CGPoint(x: bounds.midX - self.bookView.bounds.width * 1/4, y: bounds.midY)
            self.bookView.alpha = 1.0
            self.bookView.layer.transform = CATransform3DMakeScale(1.0, 1.0, 1.0)
        } completion: { (_) in
            self.bookView.animate(duration: self.bookOpenAnimationDuration)
            let deadline = DispatchTime.time(for: 1.5)
            DispatchQueue.main.asyncAfter(deadline: deadline, execute: completion)
        }
    }
    
    public func reset() {
        let scale: CGFloat =  0.3
        let bounds = bookView.superview?.bounds ?? UIScreen.main.bounds
        bookView.center = CGPoint(x: bounds.midX - bookView.bounds.width * 1/4 * scale,
                                  y: bounds.maxY + bookView.bounds.height * 1/2 * scale)
        bookView.layer.transform = CATransform3DMakeScale(scale, scale, 1.0)
        bookView.alpha = 0.0
    }

    public func animationController(
         forPresented presented: UIViewController,
         presenting: UIViewController, source: UIViewController)
           -> UIViewControllerAnimatedTransitioning? {
        transition.presenting = true
         return transition
       }
    
    public func animationController(forDismissed dismissed: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        transition.presenting = false
        return transition
    }
}

extension BookTransitionHandler: ManenoViewTransitionAnimatorDelegate {
    func completeTransition(_ didComplete: Bool) {
        self.bookView.animate(duration: bookOpenAnimationDuration)
        let deadline = DispatchTime.time(for: 1.5)
        DispatchQueue.main.asyncAfter(deadline: deadline, execute: {
            UIView.animate(withDuration: self.scaleAnimationDuration, delay: 0, options: [.curveEaseInOut]) {
                self.reset()
            } completion: { (_) in
            }
        })
    }
}
