//
//  ManenoBookCounterNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 03.08.2020.
//

import Foundation
import AsyncDisplayKit


class ManenoBookCounterNode: ASDisplayNode {
    private let titleTextNode = ASTextNode()
    private let badgeNode = BadgeNode()
    
    private var animateText = false

    var insets = UIEdgeInsets(top: 0, left: 6.0, bottom: 0, right: 0)
    let badgeHorizontalInset: CGFloat = 6.0
    let badgeVerticalInset: CGFloat = 2.0
    
    var title: String? {
        didSet {
            titleTextNode.makeLine(with: title, font: textStyle.font, textColor: textStyle.color)
        }
    }
    
    var badgeCount: String? {
        set {
            badgeNode.text     = newValue
            badgeNode.isHidden = newValue == nil
        }
        get { return badgeNode.text }
    }
    
    let textStyle: ManenoTextStyle = ManenoTextStyle.custom(lightColor: .white, darkColor: .white,
                                                                   font: UIFont.manenoBaloonOrSystem(of: 17.0))
    
    override init() {
        super.init()
        badgeNode.isHidden = true
        automaticallyManagesSubnodes = true
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if animateText {
            let textWidth   = badgeCount?.width(with: badgeNode.font.lineHeight, font: badgeNode.font) ?? 0.0
            let badgeHeight = max((badgeNode.font.lineHeight + badgeVerticalInset * 2), 23)
            let badgeWidth  = max((textWidth + badgeHorizontalInset * 2), badgeHeight)
            badgeNode.style.width  = ASDimensionMake(badgeWidth)
            badgeNode.style.height = ASDimensionMake(badgeHeight)

            let textStack = ASStackLayoutSpec.horizontal()
            textStack.verticalAlignment = .center
            textStack.horizontalAlignment = .left
            textStack.spacing = 7.0
            textStack.children = [titleTextNode, badgeNode]
            
            let insetsStack = ASInsetLayoutSpec(insets: insets, child: textStack)
            return insetsStack
        } else {
            let fakeStack = ASStackLayoutSpec.vertical()
            fakeStack.style.minWidth  = ASDimensionMakeWithPoints(1.0)
            fakeStack.style.minHeight = ASDimensionMakeWithPoints(textStyle.font.lineHeight * 2 + badgeNode.font.lineHeight)
            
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
            
            badgeNode.alpha = 0
            badgeNode.transform = CATransform3DMakeScale(0.1, 0.1, 1)
            
            //2
            UIView.animate(withDuration: animationDuration, delay: 0, options: .curveEaseInOut, animations: {
                self.titleTextNode.frame = titleFinalFrame
                self.titleTextNode.alpha = 1
                
                self.badgeNode.transform = CATransform3DMakeScale(1, 1, 1)
                self.badgeNode.alpha = 1
            }){ context.completeTransition($0) }
            
        } else {
            super.animateLayoutTransition(context)
        }
    }
}

extension ManenoBookCounterNode: ManenoShowAnimatedProtocol {
    var animationDuration: Double {
        return 0.16
    }
    
    func showComponents(_ animated: Bool) {
        animateText = true
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
