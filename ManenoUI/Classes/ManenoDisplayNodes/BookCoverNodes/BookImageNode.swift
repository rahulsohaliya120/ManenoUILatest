//
//  BookImageNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 11.05.2021.
//

import UIKit
import AsyncDisplayKit

class BookImageNode: ASDisplayNode {
    private let imageNode = ASNetworkImageNode()

    private let bumpNodeTop     = ASImageNode()
    private let bumpNodeBottom  = ASImageNode()
    private let bumpNodePattern = ASImageNode()
    
    public var url: URL? {
        set { self.imageNode.url = newValue }
        get { return self.imageNode.url }
    }
    
    public var defaultImage: UIImage? {
        set { imageNode.defaultImage = newValue }
        get { imageNode.defaultImage }
    }
    
    override init() {
        super.init()
        shadowOpacity = 0.9
        shadowRadius  = 6.0
        shadowColor   = UIColor.black.withAlphaComponent(0.4).cgColor

        imageNode.contentMode  = .scaleToFill
        imageNode.defaultImage = UIImage.image(named: "manenoUI_book_default_cover")
        addSubnode(imageNode)
        
        bumpNodeTop.image = UIImage.image(named: "manenoUI_book_top_bump")
        bumpNodeTop.contentMode = .scaleToFill
        addSubnode(bumpNodeTop)

        bumpNodePattern.image = UIImage.image(named: "manenoUI_book_pattern_bump")
        bumpNodePattern.contentMode = .scaleToFill
        addSubnode(bumpNodePattern)
        
        bumpNodeBottom.image = UIImage.image(named: "manenoUI_book_bottom_bump")
        bumpNodeBottom.contentMode = .scaleToFill
        addSubnode(bumpNodeBottom)
    }
    
    override func layoutDidFinish() {
        let shadowInsets = UIEdgeInsets(top: 10, left: 15, bottom: -5, right: 15)
        layer.shadowPath = UIBezierPath(roundedRect: bounds.inset(by: shadowInsets), cornerRadius: 10).cgPath
        setupCoverMask()
    }
    
    private func setupCoverMask() {
        let pathTop    = UIBezierPath.buttonPath(for: bounds.size, type: .bookTop).cgPath
        let pathBottom = UIBezierPath.buttonPath(for: bounds.size, type: .bookBottom).cgPath

        let topHeight    = pathTop.boundingBox.height
        let bottomHeight = pathBottom.boundingBox.height
        let contentPath = UIBezierPath(rect: CGRect(x: 0, y: topHeight - 2,
                                                    width: bounds.width, height: bounds.height - topHeight - bottomHeight + 4))
        let maskLayer  = CAShapeLayer()
        maskLayer.path = pathTop
        
        let maskLayer2   = CAShapeLayer()
        maskLayer2.frame = CGRect(origin: CGPoint(x: 0, y: bounds.height - bottomHeight),
                                  size: pathBottom.boundingBox.size)
        maskLayer2.path = pathBottom
        
        let maskLayer3  = CAShapeLayer()
        maskLayer3.path = contentPath.cgPath
        
        let maskLayer4 = CAShapeLayer()
        maskLayer4.addSublayer(maskLayer)
        maskLayer4.addSublayer(maskLayer2)
        maskLayer4.addSublayer(maskLayer3)
        
        imageNode.layer.mask = maskLayer4
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        let aspectRatioTop   : CGFloat = 7/137
        let aspectRatioBottom: CGFloat = 8/137
        let topRatioStack    = ASRatioLayoutSpec(ratio: aspectRatioTop, child: bumpNodeTop)
        let bottomRatioStack = ASRatioLayoutSpec(ratio: aspectRatioBottom, child: bumpNodeBottom)
        
        let bumpStack = ASStackLayoutSpec.vertical()
        bumpStack.children = [topRatioStack, bumpNodePattern, bottomRatioStack]
        
        bumpNodePattern.style.height = ASDimensionMake(constrainedSize.max.height - (constrainedSize.max.width * (aspectRatioTop + aspectRatioBottom)))
        bumpNodePattern.style.width  = ASDimensionMake(constrainedSize.max.width)
        
        imageNode.style.width  = ASDimensionMake(constrainedSize.max.width)
        imageNode.style.height = ASDimensionMake(constrainedSize.max.height)
        let overrideStack = ASOverlayLayoutSpec(child: bumpStack, overlay: imageNode)
        return overrideStack
    }
}
