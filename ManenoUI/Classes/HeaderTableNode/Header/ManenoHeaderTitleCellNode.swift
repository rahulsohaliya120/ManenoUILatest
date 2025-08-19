//
//  ManenoHeaderTitleCellNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 31.07.2020.
//

import Foundation
import AsyncDisplayKit

class ManenoHeaderTitleCellNode: ASCellNode {
    fileprivate let titleNode = ManenoBookCounterNode()
    private var _didAppearAnimation: ManenoBookCellNodeState = .wait
    
    public var title: String? {
        set { titleNode.title = newValue }
        get { return titleNode.title }
    }
    
    public var count: String? {
        set { titleNode.badgeCount = newValue }
        get { return titleNode.badgeCount }
    }
    
    public var insets: UIEdgeInsets {
        set { titleNode.insets = newValue }
        get { return titleNode.insets }
    }
    
    override init() {
        super.init()
        addSubnode(titleNode)
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        return ASWrapperLayoutSpec(layoutElement: titleNode)
    }
}

extension ManenoHeaderTitleCellNode: ManenoDisplayProtocol {
    public var didAppearAnimation: ManenoBookCellNodeState {
        set { _didAppearAnimation = newValue }
        get { return _didAppearAnimation }
    }
    
    public func willDisplay(with delay: Double) {
        switch didAppearAnimation {
        case .wait: break
            
        case .showAnimated:
            //2 - add delay if needed
            titleNode.showComponents(true)
            
        case .forceShow:
            titleNode.showComponents(false)
        }
    }
    
    public func didEndDisplay() { }
}

