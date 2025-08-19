//
//  ManenoImageNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 23.07.2020.
//

import Foundation
import AsyncDisplayKit
import ManenoAccessibility

public class ManenoImageNode: ManenoAnimationDisplayNode {
    private let backgroundNode = ASDisplayNode()
    private let imageNode      = ASImageNode()
    private let button         = ASButtonNode()
    
    enum Constants {
        static var heartWidth: CGFloat  { 15.0 * FontMetrics.scaler }
        static var heartHeight: CGFloat { 15.0 * FontMetrics.scaler }
        //3
        static let animationDuration: TimeInterval = 0.3
    }
    
    //3 change data here to change animation duration, animation delay
    public override var contentSubnodes: [(ASDisplayNode, Double, Double)] {
        
        switch self.animationType {
        case .bottomMoveAndFade:
            return [(backgroundNode, Constants.animationDuration, 0),
                    (imageNode, Constants.animationDuration, 0)]
        default:
            return [(backgroundNode, Constants.animationDuration, 0),
                    (imageNode, Constants.animationDuration, Constants.animationDuration)]
        }
    }
    
    var image: UIImage? {
        didSet {
            updateState()
        }
    }
    
    var selectedImage: UIImage? {
        didSet {
            updateState()
        }
    }
    
    var isSelected: Bool {
        set {
            button.isSelected = newValue
            updateState()
        }
        get { button.isSelected }
    }
    
    var color: UIColor? {
        didSet {
            backgroundNode.backgroundColor = color
        }
    }

    public override var shadowOpacity: CGFloat {
        set { backgroundNode.shadowOpacity = newValue }
        get { backgroundNode.shadowOpacity }
    }
    
    public override var shadowRadius: CGFloat {
        set { backgroundNode.shadowRadius = newValue }
        get { backgroundNode.shadowRadius }
    }
    
    public override var shadowColor: CGColor? {
        set { backgroundNode.shadowColor = newValue }
        get { backgroundNode.shadowColor }
    }
    
    public override var shadowOffset: CGSize {
        set { backgroundNode.shadowOffset = newValue }
        get { backgroundNode.shadowOffset }
    }
    
    init(size: CGSize, withShadow: Bool = true) {
        super.init()
        backgroundColor = .clear
        backgroundNode.backgroundColor = .white
            
        if withShadow {
            backgroundNode.shadowOpacity = 0.9
            backgroundNode.shadowRadius  = 10.0
            backgroundNode.shadowColor   = UIColor.manenoArapawaColor.cgColor
        }

        imageNode.contentMode = .scaleAspectFit
        automaticallyManagesSubnodes = true
    }
    
    private func updateState() {
        imageNode.image = isSelected ? selectedImage : image
    }
    
    public override func layoutDidFinish() {
        super.layoutDidFinish()
        backgroundNode.cornerRadius = backgroundNode.bounds.width / 2
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            imageNode.style.width  = ASDimensionMake(Constants.heartWidth)
            imageNode.style.height = ASDimensionMake(Constants.heartHeight)
            let stack = ASStackLayoutSpec()
            stack.children = [imageNode]

            let centerSpec = ASCenterLayoutSpec(centeringOptions: .XY, sizingOptions: [], child: stack)
            let overlayStack = ASOverlayLayoutSpec(child: backgroundNode, overlay: centerSpec)
            let buttonOverlayStack = ASOverlayLayoutSpec(child: overlayStack, overlay: button)
            
            return buttonOverlayStack
        } else {
            return ASLayoutSpec()
        }
    }
    
    func addTarget(_ target: Any?, action: Selector, for controlEvents: ASControlNodeEvent) {
        button.addTarget(target, action: action, forControlEvents: controlEvents)
    }
}
