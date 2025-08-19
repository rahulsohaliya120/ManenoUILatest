//
//  ManenoHeaderStackCellNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 12.09.2020.
//

import Foundation
import AsyncDisplayKit

class ManenoHeaderStackCellNode: ASCellNode {
    private let nodes: [ASDisplayNode]
    private var _didAppearAnimation: ManenoBookCellNodeState = .wait
    
    var insets = UIEdgeInsets(top: 0, left: 6.0, bottom: 0, right: 0)
    var itemSpacing: CGFloat = 37.0
    
    init(nodes: [ASDisplayNode]) {
        self.nodes = nodes
        super.init()
        
        automaticallyManagesSubnodes = true
        clipsToBounds = false
    }

    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        let itemStack = ASStackLayoutSpec.horizontal()
        itemStack.spacing = itemSpacing
        itemStack.horizontalAlignment = .left
        itemStack.verticalAlignment = .center
        itemStack.children = nodes
        
        let insetsStack = ASInsetLayoutSpec(insets: insets, child: itemStack)
        return insetsStack
    }
}

extension ManenoHeaderStackCellNode: ManenoDisplayProtocol {
    public var didAppearAnimation: ManenoBookCellNodeState {
        set { _didAppearAnimation = newValue }
        get { return _didAppearAnimation }
    }
    
    public func willDisplay(with delay: Double) {
        switch didAppearAnimation {
        case .wait: break
            
        case .showAnimated:
            var nodeDelay = delay
            _ = nodes.map { node in
                if let animatedNode = node as? ManenoShowAnimatedProtocol {
                    let deadline = DispatchTime.time(for: nodeDelay)
                    DispatchQueue.main.asyncAfter(deadline: deadline) {
                        animatedNode.showComponents(true)
                    }
                    nodeDelay += animatedNode.animationDuration
                }
            }
            
        case .forceShow:
            _ = nodes.map { node in
                if let animatedNode = node as? ManenoShowAnimatedProtocol {
                    animatedNode.showComponents(false)
                }
            }
        }
    }
    
    public func didEndDisplay() { }
}
