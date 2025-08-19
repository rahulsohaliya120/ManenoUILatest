//
//  ManenoBookProgressNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 24.07.2020.
//

import Foundation
import AsyncDisplayKit
import ManenoAccessibility

public class ManenoBookProgressNode: ASDisplayNode {
    enum Constants {
        static var minProgressFraction = 0.02
    }
    private let progressBgNode = ASDisplayNode()
    private let progressNode = ASDisplayNode()
    private var _progress: CGFloat = 0.0
    
    var didAnimateAppearence = false
    
    public var progressStyle: ManenoProgressView.Style = .white {
        didSet {
            progressBgNode.backgroundColor = progressStyle.bgColor()
            progressNode.backgroundColor = progressStyle.tintColor()
        }
    }
    
    public var progress: CGFloat {
        set { _progress = newValue }
        get {
            if didAnimateAppearence {
                return self._progress
            } else {
                return 0.0
            }
        }
    }
    
    
    override init() {
        progressBgNode.backgroundColor = progressStyle.bgColor()
        progressBgNode.cornerRoundingType = .defaultSlowCALayer
        progressNode.backgroundColor = progressStyle.thumbColor()

        super.init()
        alpha = 0
        
        automaticallyManagesSubnodes = true
    }

    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        guard constrainedSize.max.width != CGFloat.infinity else { return ASLayoutSpec() }
        progressBgNode.style.width  = ASDimensionMake(constrainedSize.max.width)
        progressBgNode.style.height = ASDimensionMake(constrainedSize.max.height)

        let spacer = ASLayoutSpec()
        let progressFraction = max(min(progress, 1), Constants.minProgressFraction)
        spacer.style.width = ASDimensionMakeWithFraction(1 - progressFraction)
        progressNode.style.flexGrow = 1.0
        let stackNode = ASStackLayoutSpec(direction: .horizontal, spacing: 0, justifyContent: .center, alignItems: .stretch, children: [progressNode, spacer])
        let overlay = ASOverlayLayoutSpec(child: progressBgNode, overlay: stackNode)
        return overlay
    }
    
    public override func animateLayoutTransition(_ context: ASContextTransitioning) {
        guard context.isAnimated() else {
            self.alpha = 1.0
            super.animateLayoutTransition(context)
            return
        }
        if !didAnimateAppearence {
            let finalFrame = context.finalFrame(for: progressBgNode)
            progressBgNode.frame = finalFrame
            let progressWidth = Constants.minProgressFraction * finalFrame.size.width
            progressNode.frame = CGRect(
                origin: finalFrame.origin,
                size: CGSize(width: progressWidth, height: finalFrame.size.height)
            )
            UIView.animate(withDuration: animationDuration / 2) {
                self.alpha = 1.0
            } completion: { _ in
                self.didAnimateAppearence = true
                context.completeTransition(true)
            }
            let deadlineTime = DispatchTime.now() + .milliseconds(Int(animationDuration / 2 * 100))

            DispatchQueue.main.asyncAfter(deadline: deadlineTime) {
                self.setProgress(self._progress, animated: true)
            }
        } else {
            let finalFrameProgress = context.finalFrame(for: progressNode)
            UIView.animate(withDuration: animationDuration) {
                self.progressNode.frame = finalFrameProgress
            } completion: { _ in
                context.completeTransition(true)
            }
        }
    }

    public func setProgress(_ progress: CGFloat, animated: Bool) {
        self.progress = progress
        transitionLayout(withAnimation: true, shouldMeasureAsync: true)
    }

    public override func layoutDidFinish() {
        super.layoutDidFinish()
        progressBgNode.cornerRadius = progressBgNode.frame.size.height / 2
        progressNode.cornerRadius = progressNode.frame.size.height / 2
    }
}

extension ManenoBookProgressNode: ManenoShowAnimatedProtocol {
    public var animationDuration: Double {
        return 0.4
    }
    
    public func showComponents(_ animated: Bool) {
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
