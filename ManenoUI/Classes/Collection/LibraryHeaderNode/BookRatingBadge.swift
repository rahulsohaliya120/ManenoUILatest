//
//  BookRatingBadge.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 31.03.2023.
//

import Foundation
import AsyncDisplayKit

public enum SizeStyle {
    case compact, normal
    var starHeight: CGFloat {
        switch self {
        case .compact:
            return 11.0
        case .normal:
            return 15.0
        }
    }
}

public class BookRatingBadge: ASDisplayNode {
    enum Constants {
        static var interitemSpacing = 6.0
    }
    private let ratingItems: [ASImageNode] = Array(0...4).map { _ in ASImageNode() }
    let sizeStyle: SizeStyle

    public init(sizeStyle: SizeStyle) {
        self.sizeStyle = sizeStyle
        super.init()
        automaticallyManagesSubnodes = true
    }

    public func updateImages(with rating: Int) {
        for (idx, item) in ratingItems.enumerated() {
            if idx < rating {
                item.image = .manenoStar
            } else {
                item.image = .manenoStarDeselected
            }
        }
    }

    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        ratingItems.forEach { item in
            item.style.preferredSize = CGSize(width: sizeStyle.starHeight, height: sizeStyle.starHeight)
        }
        let stack = ASStackLayoutSpec.horizontal()
        stack.spacing = Constants.interitemSpacing
        stack.alignItems = .stretch
        stack.children = ratingItems
        stack.style.height = ASDimensionMake(sizeStyle.starHeight)
        return stack
    }
}
