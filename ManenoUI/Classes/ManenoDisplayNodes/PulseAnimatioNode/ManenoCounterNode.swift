//
//  ManenoCounterNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.09.2020.
//

import Foundation
import AsyncDisplayKit
import UIKit

public class ManenoCounterNode: ManenoAnimationDisplayNode {
    private let badgeNode      = BadgeNode()
    private let textNode       = ASTextNode()
    
    var insets = UIEdgeInsets(top: 5.0, left: 4.0, bottom: 5.0, right: 8.0)
    let badgeHorizontalInset: CGFloat = 6.0
    let badgeVerticalInset: CGFloat = 2.0
    let textSpacing: CGFloat = 10.0
    
    enum Constants {
        static var countFont: UIFont {
            return ManenoTextStyle.paragraphBold6.font
        }
        
        static var levelFont: UIFont {
            return ManenoTextStyle.paragraphBold7.font
        }
        static var levelTextColor: UIColor {
            return UIColor.v2_manenoTextSecondary
        }
        
        static var levelBadgeColor: UIColor {
            return UIColor.v2_manenoBlueDark
        }
    }
    var count: String? {
        didSet {
            badgeNode.text = count
        }
    }
    
    var badgeColor: UIColor? {
        didSet {
            badgeNode.bgColor = badgeColor
        }
    }

    public var text: String? {
        didSet {
            guard let text = text else { return }
            textNode.makeLine(with: text, font: Constants.levelFont, textColor: Constants.levelTextColor, numberOfLines: 1)
        }
    }
    
    //3 change data here to change animation duration, animation delay
    public override var contentSubnodes: [(ASDisplayNode, Double, Double)] {
        return [(badgeNode, 0.3, 0),
                (textNode, 0.3, 0)]
    }

    
    override init() {
        super.init()
        backgroundColor = .clear
        animationType = .pulse(0.65)
        
        badgeNode.font      = Constants.countFont
        badgeNode.textColor = UIColor.v2_manenoWhite
        badgeNode.bgColor   = badgeColor ?? Constants.levelBadgeColor

        automaticallyManagesSubnodes = true
    }
    
    public func animateBadgeNode(completion: ((Bool) -> Void)?) {
        badgeNode.view.transform = CGAffineTransform(scaleX: 0, y: 0)
        UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0, options: [.curveEaseInOut], animations: {
            self.badgeNode.view.transform = CGAffineTransform(scaleX: 2, y: 2)
        }, completion: { finished in
            if finished {
                DispatchQueue.main.asyncAfter(deadline:  DispatchTime.now() + 1, execute: {
                    UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0, options: [.curveEaseInOut], animations: {
                        self.badgeNode.view.transform = CGAffineTransform(scaleX: 1, y: 1)
                    }, completion: completion)
                })
            }
            
        })
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            let size = badgeSize()
            badgeNode.style.width  = ASDimensionMake(size.width)
            badgeNode.style.height = ASDimensionMake(size.height)
            badgeNode.cornerRadius = min(size.width, size.height) / 2

            let stack = ASStackLayoutSpec()
            stack.spacing = textSpacing
            stack.verticalAlignment = .center
            stack.children = [textNode, badgeNode]

            let insetsStack = ASInsetLayoutSpec(insets: insets, child: stack)
            
            return insetsStack
        } else {
            return ASLayoutSpec()
        }
    }
    
    func badgeSize() -> CGSize {
        let textWidth   = count?.width(with: Constants.countFont.lineHeight, font: Constants.countFont) ?? 0.0
        let badgeHeight = max((Constants.countFont.lineHeight + badgeVerticalInset), 18.0)
        let badgeWidth  = max((textWidth + badgeHorizontalInset), badgeHeight)
        return CGSize(width: badgeWidth, height: badgeHeight)
    }
    
    func nodeSize() -> CGSize {
        let calculatedBadgeSize = badgeSize()
        
        let width = text?.width(with: Constants.levelFont.lineHeight, font: Constants.levelFont) ?? 0.0
        let textWidth = calculatedBadgeSize.width + textSpacing + width + insets.left + insets.right
        
        let textHeight = max(Constants.levelFont.lineHeight, calculatedBadgeSize.height) + insets.top + insets.bottom
        
        return CGSize(width: textWidth, height: textHeight)
    }
}
