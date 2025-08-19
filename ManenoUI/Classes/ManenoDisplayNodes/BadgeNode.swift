//
//  BadgeNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 03.08.2020.
//

import Foundation
import AsyncDisplayKit

@objc public class BadgeNode: ASDisplayNode {
    private let bgNode   = ASDisplayNode()
    private let textNode = ASTextNode()

    @objc public var brderColor: UIColor? {
        didSet {
            bgNode.layer.borderColor = bgColor?.cgColor
        }
    }

    @objc public var brderWidth: CGFloat = 0 {
        didSet {
            bgNode.layer.borderWidth = brderWidth
        }
    }
    @objc public var bgColor: UIColor? {
        didSet {
            bgNode.backgroundColor = bgColor
        }
    }
    
    @objc public var text: String? {
        didSet {
            guard let text = self.text else { return }
            textNode.makeLine(with: text, font: font, textColor: textColor)
        }
    }
    
    @objc public var textColor: UIColor = .color(from: "#2099D7") {
        didSet {
            guard let text = self.text else { return }
            textNode.makeLine(with: text, font: font, textColor: textColor)
        }
    }
    
    
    @objc public var font: UIFont =  UIFont.manenoBaloonOrSystem(of: 17.0) {
        didSet {
            guard let text = self.text else { return }
            textNode.makeLine(with: text, font: font, textColor: textColor)
        }
    }

    @objc public override init() {
        super.init()
        backgroundColor = .clear
        bgNode.backgroundColor = .white
        automaticallyManagesSubnodes = true
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if constrainedSize.max.width != CGFloat.infinity {
            bgNode.cornerRadius = min(constrainedSize.min.width, constrainedSize.min.height) / 2
        } else {
            let maxWidth = calculatedSize().width
            bgNode.style.width  = ASDimensionMake(maxWidth)
            bgNode.style.height = ASDimensionMake(maxWidth)
            
            bgNode.cornerRadius = maxWidth/2
        }
        bgNode.borderWidth = brderWidth
        bgNode.borderColor = brderColor?.cgColor

        let stack = ASStackLayoutSpec()
        stack.children = [textNode]
        
        let centerSpec1  = ASCenterLayoutSpec(centeringOptions: .XY, sizingOptions: [], child: stack)
        let centerSpec2  = ASCenterLayoutSpec(centeringOptions: .XY, sizingOptions: [], child: bgNode)

        let overlayStack = ASOverlayLayoutSpec(child: centerSpec2, overlay: centerSpec1)
        return overlayStack
    }
    
    func calculatedSize() -> CGSize {
        let calculatedWidth = textNode.attributedText?.width(with: font.lineHeight) ?? 0
        let maxSize = max(calculatedWidth, font.lineHeight) + 6.0
        return CGSize(width: maxSize, height: maxSize)
    }
}
