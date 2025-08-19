//
//  CategoryTableCellVM.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 09.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import ManenoUI
import UIKit
import AsyncDisplayKit

class CategoryTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type? { CategoryTableCell.self }
    var cellType: UITableViewCell.Type { UITableViewCell.self }
    fileprivate let maskType: UIBezierPath.CategoriesType
    fileprivate let title: String?
    fileprivate let size: TabDisplayNode.SizeOptions

    init(maskType: UIBezierPath.CategoriesType, text: String?, size: TabDisplayNode.SizeOptions) {
        self.title = text
        self.maskType = maskType
        self.size = size
    }
}

class CategoryTableCell: ASCellNode, BaseCellProtocol {
    private var contentNode: TabDisplayNode?
    private let titleNode = ASTextNode2()
    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    private func setup() {
        guard let vm = viewModel as? CategoryTableCellVM else { return }
        contentNode = TabDisplayNode(withBlock: {
            return UIImageView(image: UIImage(named:"category"))
        }, type: vm.maskType, sizeOptions: vm.size)
        
        contentNode!.text = vm.title
        addSubnode(contentNode!)
        
        var sizeStr: String = ""
        switch vm.size {
        case .none:
            sizeStr = "Custom. Image size"
            
        case .small:
            sizeStr = "Small. 170x75"
            
        case .large:
            sizeStr = "Large. 227x111"
            
        default:
            break
        }
        let attributes = [NSAttributedString.Key.foregroundColor : UIColor.v2_manenoWhite,
                          NSAttributedString.Key.font            : UIFont.systemFont(ofSize: 16.0)]
        let attributedString = NSAttributedString(string: sizeStr, attributes: attributes)

        titleNode.attributedText = attributedString
        addSubnode(titleNode)
        backgroundColor = .v2_manenoBackgroundDark
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if let contentNode = self.contentNode {
            let verticalStack = ASStackLayoutSpec.vertical()
            verticalStack.horizontalAlignment = .middle
            verticalStack.verticalAlignment = .center
            verticalStack.children = [contentNode, titleNode]

            return verticalStack
        } else {
            return ASLayoutSpec()
        }
    }
}

