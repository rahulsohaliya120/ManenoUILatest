//
//  TabDisplayNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 08.06.2021.
//

import UIKit
import AsyncDisplayKit

public class TabDisplayNode: ASDisplayNode {
    private let maskType: UIBezierPath.CategoriesType
    private var customNode: ASDisplayNode?
    private let titleNode = ASTextNode2()

    private let shapeMask  = CAShapeLayer()
    private let sizeOptions: SizeOptions
    
    private var _viewSize: CGSize? {
        didSet {
            updateSize()
        }
    }
    
    var size: CGSize? {
        switch sizeOptions {
        case .small:
            return CGSize(width: 170, height: 75)
            
        case .large:
            return CGSize(width: 227, height: 111)
            
        case .custom(let customSize, _):
            return customSize
            
        case .none:
            return _viewSize
        }
    }
    
    public var text: String? {
        set {
            let textStyle: ManenoTextStyle
            
            switch self.sizeOptions {
            case .custom(_, let style):
                textStyle = style
                
            case .small:
                textStyle = ManenoTextStyle.custom(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite,
                                                   font:  ManenoTextStyle.subheading4.font)

            default:
                textStyle = ManenoTextStyle.custom(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite,
                                                   font:  ManenoTextStyle.subheading1.font)

            }
            titleNode.attributedText = NSAttributedString.attributedString(string: newValue, style: textStyle)
        }
        get { return titleNode.attributedText?.string }
    }
    
    public enum SizeOptions {
        case small
        case large
        case custom(CGSize, ManenoTextStyle)
        case none
    }

    public init(withBlock block: @escaping ASDisplayNodeViewBlock,
                type: UIBezierPath.CategoriesType = .categories1,
                sizeOptions: SizeOptions = .none) {
        self.maskType    = type
        self.sizeOptions = sizeOptions
        super.init()
        customNode = ASDisplayNode(viewBlock: { () -> UIView in
            let view = block()
            self._viewSize = view.bounds.size
            return view
        })
        setup()
    }
    
    private func setup() {
        backgroundColor = .clear
        customNode?.layer.mask = shapeMask
        
        addSubnode(customNode!)
        addSubnode(titleNode)
    }
    
    private func updateSize() {
        if let viewSize = size {
            self.style.width  = ASDimensionMake(viewSize.width)
            self.style.height = ASDimensionMake(viewSize.height)
            
            self.customNode?.style.width  = ASDimensionMake(viewSize.width)
            self.customNode?.style.height = ASDimensionMake(viewSize.height)

            
            DispatchQueue.executeInMainThread {
                let bezierPath = UIBezierPath.categoriesPath(for: viewSize, type: self.maskType)
                self.shapeMask.path = bezierPath.cgPath
                self.shapeMask.frame = CGRect(origin: .zero, size: viewSize)
            }
        }
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        updateSize()
        if size == nil {
            _viewSize = constrainedSize.max
        }
 
        let verticalStack = ASStackLayoutSpec.vertical()
        verticalStack.horizontalAlignment = .middle
        verticalStack.verticalAlignment = .center
        verticalStack.child = titleNode
        
        return ASOverlayLayoutSpec(child: customNode!, overlay: verticalStack)
    }
}
