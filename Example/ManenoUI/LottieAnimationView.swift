//
//  LottieAnimationView.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 24.07.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import Lottie
import ManenoUI

class LottieAnimationView: UIView, TabBarAnimationViewProtocol {
    var animationName: String = "" {
        didSet { setupUI() }
    }
    var highlightedProgress: CGFloat?
    
    lazy var starAnimationView: AnimationView = {
        let animationView = AnimationView(name: animationName)
        animationView.animation = Animation.named(animationName)
        
        return animationView
    }()

    private func setupUI() {
        guard starAnimationView.superview == nil else { return }
        addSubview(starAnimationView)
        starAnimationView.pinToSuperview(with: 0, topInset: 0)
    }
    
    func startAnimation() {
        if let highlightedProgress = highlightedProgress {
            starAnimationView.play(toProgress: highlightedProgress)
        } else {
            starAnimationView.play()
        }
    }
    
    func stopAnimation() {
        if highlightedProgress != nil {
            starAnimationView.play()
        } else {
            starAnimationView.stop()
        }
    }
}

