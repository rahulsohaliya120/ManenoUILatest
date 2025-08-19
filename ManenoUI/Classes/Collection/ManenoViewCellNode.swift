//
//  ManenoViewCellNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 06.09.2020.
//

import Foundation
import AsyncDisplayKit
import UIKit

//use this cell for lottie animation

public class ManenoViewCellNode: ASCellNode {
    private let contentView: UIView?
    private let insets: UIEdgeInsets
    private let contentNode: ASDisplayNode
    private var _didAppearAnimation: ManenoBookCellNodeState = .wait

    
    public init(view: UIView, insets: UIEdgeInsets) {
        self.insets = insets
        self.contentView   = view
        self.contentNode = ASDisplayNode(viewBlock: { () -> UIView in
            return view
        })
        super.init()
        automaticallyManagesSubnodes = true
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        return ASInsetLayoutSpec(insets: insets, child: contentNode)
    }
}

extension ManenoViewCellNode: ManenoDisplayProtocol {
    private var displayView: ManenoDisplayProtocol? {
        return contentView as? ManenoDisplayProtocol
    }

    public var didAppearAnimation: ManenoBookCellNodeState {
        set {
            guard var view = displayView else { return }
            view.didAppearAnimation = newValue
        }
        get { return displayView?.didAppearAnimation ?? .wait }
    }
    
    public func willDisplay(with delay: Double) {
        displayView?.willDisplay(with: delay)
    }
    
    public func didEndDisplay() {
        displayView?.didEndDisplay()
    }
}




