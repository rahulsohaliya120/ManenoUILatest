//
//  ManenoRateNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 06.09.2020.
//

import Foundation
import AsyncDisplayKit


public class ManenoRateNode: ManenoAnimationDisplayNode {
    private let starsNodes: [ASImageNode]
    
    public var rate: Int = 0 {
        didSet {
            setupColor()
        }
    }
    
    public var highlightColor: UIColor = .manenoBgSaffron {
        didSet {
            setupColor()
        }
    }
    
    public var defaultColor: UIColor = .manenoBgGrayChateau {
        didSet {
            setupColor()
        }
    }
    
    public override var contentSubnodes: [(ASDisplayNode, Double, Double)] {
        var counter = 0.0
        return starsNodes.map { (imgNode) -> (ASDisplayNode, Double, Double) in
            counter += 1
            return (imgNode, 0.3, counter * 0.03)
        }
    }
        
    init(maxNumber: Int) {
        self.starsNodes = (0..<maxNumber).map { (_) -> ASImageNode in
            return ASImageNode()
        }
        super.init()
        animationType = .fade
        automaticallyManagesSubnodes = true
    }
    
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        _ = starsNodes.map { (imgNode) -> Void in
            let starHeight = constrainedSize.max.height
            imgNode.style.width = ASDimensionMake(starHeight)
            imgNode.style.height = ASDimensionMake(starHeight)
        }
        let stack = ASStackLayoutSpec.horizontal()
        stack.spacing = 3
        stack.children = starsNodes
        stack.alignContent = .start
        return stack
    }
    
    private func setupColor() {
        DispatchQueue.executeInMainThread {
            for (index, imgNode) in self.starsNodes.enumerated() {
                let img = UIImage.manenoStar?.withRenderingMode(.alwaysTemplate)
                let imgColor = index <= self.rate ? self.highlightColor : self.defaultColor
                
                imgNode.image = img
                imgNode.contentMode = .scaleAspectFit
                imgNode.tintColor = imgColor
            }
        }
    }
}
