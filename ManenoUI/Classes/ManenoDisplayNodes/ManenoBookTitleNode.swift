//
//  ManenoBookTitleNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 23.07.2020.
//

import Foundation
import AsyncDisplayKit

class ManenoBookTitleNode: ASDisplayNode {
    private let titleTextNode    = ASTextNode()
    private let subtitleTextNode = ASTextNode()
    
    private var animateText = false

    var title: String? {
        didSet {
            titleTextNode.makeLine(with: title, font: titleStyle.font, textColor: titleStyle.color, numberOfLines: numberOfTitleLines)
        }
    }
    
    var subtitle: String? {
        didSet {
            subtitleTextNode.makeLine(with: subtitle, font: subtitleStyle.font, textColor: subtitleStyle.color, numberOfLines: 1)
        }
    }
    public var numberOfTitleLines: UInt = 2
    
    public var titleStyle: ManenoTextStyle = ManenoTextStyle.CellText.title1.style() {
        didSet {
            titleTextNode.makeLine(with: title, font: titleStyle.font, textColor: titleStyle.color, numberOfLines: numberOfTitleLines)
        }
    }
    
    public var subtitleStyle: ManenoTextStyle = ManenoTextStyle.CellText.subtitle1.style() {
        didSet {
            subtitleTextNode.makeLine(with: subtitle, font: subtitleStyle.font, textColor: subtitleStyle.color, numberOfLines: 1)
        }
    }
    
    
    override init() {
        super.init()
        automaticallyManagesSubnodes = true
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if animateText {
            let textStack = ASStackLayoutSpec.vertical()
            textStack.verticalAlignment = .center
            textStack.horizontalAlignment = .left
            textStack.children = [titleTextNode, subtitleTextNode]
            
            return textStack
        } else {
            let fakeStack = ASStackLayoutSpec.vertical()
            fakeStack.style.minWidth  = ASDimensionMakeWithPoints(1.0)
            fakeStack.style.minHeight = ASDimensionMakeWithPoints(titleStyle.font.lineHeight * 2 + subtitleStyle.font.lineHeight)
            
            return fakeStack
        }
    }
    
    public override func animateLayoutTransition(_ context: ASContextTransitioning) {
        guard context.isAnimated() else {
            super.animateLayoutTransition(context)
            return
        }
        if animateText {
            let supernodeHeight = supernode?.bounds.height ?? 0
            
            let titleFinalFrame = context.finalFrame(for: titleTextNode)
            let titleYInitialOrigin = supernodeHeight - self.convert(self.bounds.origin, to: supernode).y
            titleTextNode.frame = CGRect(origin: CGPoint(x: titleFinalFrame.origin.x, y: titleYInitialOrigin), size: titleFinalFrame.size)
            titleTextNode.alpha = 0
            
            let subtitleFinalFrame = context.finalFrame(for: subtitleTextNode)
            let subtitleYInitialOrigin = titleYInitialOrigin + subtitleStyle.font.lineHeight
            subtitleTextNode.frame = CGRect(origin: CGPoint(x: subtitleFinalFrame.origin.x, y: subtitleYInitialOrigin), size: subtitleFinalFrame.size)
            subtitleTextNode.alpha = 0
            
            UIView.animate(withDuration: animationDuration, delay: 0, options: .curveEaseInOut, animations: {
                self.titleTextNode.frame = titleFinalFrame
                self.titleTextNode.alpha = 1
                
                self.subtitleTextNode.frame = subtitleFinalFrame
                self.subtitleTextNode.alpha = 1
            }){ context.completeTransition($0) }
            
        } else {
            super.animateLayoutTransition(context)
        }
    }
}

extension ManenoBookTitleNode: ManenoShowAnimatedProtocol {
    var animationDuration: Double {
        return 0.3
    }
    
    func showComponents(_ animated: Bool) {
        animateText = true
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
