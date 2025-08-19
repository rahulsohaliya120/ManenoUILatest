//
//  ManenoIconButtonNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 12.09.2020.
//

import Foundation
import AsyncDisplayKit

public class ManenoIconButtonNode: ASDisplayNode {
    private var imageNode: ASDisplayNode?
    private var titleTextNodes = [ASTextNode]()
    private var counterTextNodes = [ASTextNode]()
    
    var didAnimate = false
    enum Constants {
        static let iconWidth: CGFloat  = 30.0
        static let iconHeight: CGFloat = 30.0
    }
    
    public var title: String? {
        didSet {
            setupTitle()
        }
    }
    
    public var count: String? {
        didSet {
            setupCounter()
        }
    }
    
    public var titleStyle: ManenoTextStyle = ManenoTextStyle.CellText.title2.style() {
        didSet {
            setupTitle()
        }
    }
    
    public var counterStyle: ManenoTextStyle = ManenoTextStyle.CellText.counter.style() {
        didSet {
            setupCounter()
        }
    }
    
    public var insets = UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0)

    public override init() {
        super.init()
        automaticallyManagesSubnodes = true
        clipsToBounds = false
    }
    
    public func setImage(_ img: UIImage?, color: UIColor? = nil) {
        imageNode = ASDisplayNode(viewBlock: { () -> UIView in
            let circleButton = CircleButton(frame: CGRect(x: 0, y: 0, width: 1, height: 1))
            var tintImg = img
            if let tintColor = color {
                tintImg = img?.withRenderingMode(.alwaysTemplate)
                circleButton.tintColor = tintColor
            }
            circleButton.setImage(tintImg, for: .normal)
            return circleButton
        })
    }
    
    private func setupTitle() {
        titleTextNodes.removeAll()
        guard let title = title else { return }
        titleTextNodes = title.map { (character) -> ASTextNode in
            let textNode = ASTextNode()
            textNode.makeLine(with: String(character), font: titleStyle.font, textColor: titleStyle.color, numberOfLines: 1)
            return textNode
        }
    }
    
    private func setupCounter() {
        counterTextNodes.removeAll()
        guard let count = count else { return }
        counterTextNodes = count.map { (character) -> ASTextNode in
            let textNode = ASTextNode()
            textNode.makeLine(with: String(character), font: counterStyle.font, textColor: counterStyle.color, numberOfLines: 1)
            return textNode
        }
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            
            let titleStack = ASStackLayoutSpec.horizontal()
            titleStack.verticalAlignment = .center
            titleStack.horizontalAlignment = .left
            titleStack.children = titleTextNodes
            
            let counterStack = ASStackLayoutSpec.horizontal()
            counterStack.verticalAlignment = .center
            counterStack.horizontalAlignment = .left
            counterStack.children = counterTextNodes
            
            let contentStack = ASStackLayoutSpec.horizontal()
            contentStack.verticalAlignment = .center
            contentStack.horizontalAlignment = .left
            contentStack.spacing = 6.0
            if let imageNode = imageNode {
                imageNode.style.height = ASDimensionMake(Constants.iconHeight)
                imageNode.style.width = ASDimensionMake(Constants.iconWidth)
                contentStack.children = [imageNode, titleStack, counterStack]
            } else {
                contentStack.children = [titleStack, counterStack]
            }
            
            return ASInsetLayoutSpec(insets: insets, child: contentStack)
        } else {
            let fakeStack = ASStackLayoutSpec.vertical()
            fakeStack.style.minWidth  = ASDimensionMakeWithPoints(1.0)
            fakeStack.style.minHeight = ASDimensionMakeWithPoints(max(titleStyle.font.lineHeight, counterStyle.font.lineHeight, Constants.iconHeight))

            return fakeStack
        }
    }
    
    public override func animateLayoutTransition(_ context: ASContextTransitioning) {
           guard context.isAnimated() else {
               super.animateLayoutTransition(context)
               return
           }
        var allItems: [ASDisplayNode?] = [imageNode]
        allItems.append(contentsOf: titleTextNodes + counterTextNodes)
        
        var delay = 0.0
        let duration = animationDuration / Double(allItems.count)

        _ = allItems.map { (displayNode) -> Void in
            guard let displayNode = displayNode else { return }
            let finalFrame = context.finalFrame(for: displayNode)
            
            displayNode.frame = CGRect(origin: CGPoint(x: finalFrame.origin.x, y: finalFrame.origin.y), size: finalFrame.size)
            displayNode.alpha = 0
            displayNode.transform = CATransform3DMakeScale(0.1, 0.1, 1)
            
            UIView.animate(withDuration: duration, delay: delay, options: .curveEaseInOut, animations: {
                displayNode.alpha = 1
                displayNode.transform = CATransform3DMakeScale(1, 1, 1)
                
            }) { (_) in
            }
            delay += duration
        }
        let deadlineTime = DispatchTime.time(for: delay)
        DispatchQueue.main.asyncAfter(deadline: deadlineTime) {
            context.completeTransition(true)
        }
    }
}

extension ManenoIconButtonNode: ManenoShowAnimatedProtocol {
    public var animationDuration: Double {
        return 0.4
    }
    
    public func showComponents(_ animated: Bool) {
        didAnimate = true
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
