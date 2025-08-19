//
//  HeadingBookBadgeNode.swift
//  lottie-ios
//
//  Created by Yura Zabolotin on 30.03.2023.
//

import Foundation
import AsyncDisplayKit

enum BookBadgeType {
case readingNow
}

class HeadingBookBadgeNode: ASDisplayNode {
    let isPhone: Bool
    private let textNode = ASTextNode()
    private let imageNode = ASImageNode()

    init(text: String, isPhone: Bool) {
        self.isPhone = isPhone
        super.init()
        imageNode.image = UIImage.image(named: "ic_badge_container")
        updateText(with: text)
        automaticallyManagesSubnodes = true
    }

    func updateText(with string: String) {
        textNode.maximumNumberOfLines = 0
        let color = UIColor.v2_manenoVioletDark
        let paragraph = NSMutableParagraphStyle()
        paragraph.alignment = .right
        paragraph.lineBreakMode = .byWordWrapping
        paragraph.lineHeightMultiple = 0.75
        let font = isPhone ? ManenoTextStyle.subheading5.font : ManenoTextStyle.subheading3.font

        let textAttributes = [
            NSAttributedString.Key.foregroundColor: color,
            NSAttributedString.Key.font: font,
            NSAttributedString.Key.paragraphStyle: paragraph
        ] as [NSAttributedString.Key: Any]
        let attributedString = NSAttributedString(string: string, attributes: textAttributes)
        textNode.attributedText = attributedString
    }

    override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        let leftFractionOffset: CGFloat = 16.5/60.0
        let topFractionOffset: CGFloat = 16.0/36.0
        let containerRatio = 60.0 / 36.0
        let offset = 15.0
        let textSize = textNode.calculateSizeThatFits(constrainedSize.max).increase(byDx: 0, dy: offset)

        let preferredWidth = textSize.width / (1 - leftFractionOffset)
        let preferredHeight = textSize.height / (1 - topFractionOffset)

        let ratioWidth = preferredHeight * containerRatio
        let ratioHeight = preferredWidth / containerRatio

        let containerWidth: CGFloat
        let containerHeight: CGFloat
        if ratioWidth > preferredWidth {
            containerWidth = ratioWidth
            containerHeight = preferredHeight
        } else {
            containerWidth = preferredWidth
            containerHeight = ratioHeight
        }

        let leftSpacer = ASLayoutSpec()
        leftSpacer.style.width = ASDimensionMakeWithFraction(leftFractionOffset)
        let topSpacer = ASLayoutSpec()
        topSpacer.style.height = ASDimensionMakeWithFraction(topFractionOffset)

        let horizontalStack = ASStackLayoutSpec.horizontal()
        horizontalStack.style.width = ASDimensionMakeWithPoints(containerWidth)


        let relativeText = ASRelativeLayoutSpec(horizontalPosition: .center, verticalPosition: .center, sizingOption: .minimumSize, child: textNode)
        relativeText.style.flexGrow = 1.0
        relativeText.style.flexShrink = 1.0
        horizontalStack.children = [leftSpacer, relativeText]
        horizontalStack.style.flexGrow = 1.0
        horizontalStack.style.flexShrink = 1.0

        let verticalStack = ASStackLayoutSpec.vertical()
        verticalStack.children = [topSpacer, horizontalStack]
        verticalStack.style.height = ASDimensionMakeWithPoints(containerHeight)

        let background = ASBackgroundLayoutSpec(child: verticalStack, background: imageNode)
        return background
    }
}

extension CGSize {
  public func increase(byDx dx: CGFloat, dy: CGFloat) -> CGSize {
    return CGSizeMake(width + dx, height + dy)
  }
}
