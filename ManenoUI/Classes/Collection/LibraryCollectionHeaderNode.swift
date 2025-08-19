//
//  LibraryCollectionHeaderNode.swift
//  ManenoUI
//
//  Created by Krystyna Afanasieva on 08.03.2023.
//

import UIKit
import AsyncDisplayKit

public class LibraryCollectionHeaderNode: ASCellNode {

    private let nameNode = ASTextNode()
    private let booksCountNode = ASTextNode()
    private let imageNode = ASNetworkImageNode()
    private let cloudImageNode = ASImageNode()
    
    lazy var buttonNode: ASDisplayNode = {
        let button = ASDisplayNode(viewBlock: { [weak self] () -> UIView in
            return self?.followButton ?? UIView()
        })
        return button
    }()
    
    lazy var followButton: PrimaryButtonSmall = {
        var config = BaseShapeButtonConfiguration.v2_default
        config.preferredFont = isPhone ? ManenoTextStyle.button2.font: ManenoTextStyle.button1.font
        let btn = PrimaryButtonSmall(frame: .zero, configuration: config)
        btn.addTarget(self, action: #selector(onButtonAction), for: .touchUpInside)
        if let buttonTitle = viewModel.buttonTitle {
            btn.setTitle(buttonTitle, for: .normal)
        }
        return btn
    } ()
    
    private let viewModel: LibraryCollectionHeaderViewModel

    var isPhone = UIDevice.current.userInterfaceIdiom == .phone

    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var titleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.heading4.font : ManenoTextStyle.heading1.font
        }
        
        var subtitleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.subheading5.font : ManenoTextStyle.heading6.font
        }
        
        static var defaultButtonSize: CGSize {
            return CGSize(width: 223.0, height: 55.0)
        }

        var inset: UIEdgeInsets {
            return .zero
        }
        var textInset: UIEdgeInsets {
            return self == .device(iphone: true) ? UIEdgeInsets(top: 20.0, left: 20.0, bottom: 20.0, right: 20.0) : UIEdgeInsets(top: 40.0, left: 40.0, bottom: 40.0, right: 40.0)
        }
        var stackSpacing: CGFloat {
            return self == .device(iphone: true) ? 20.0 : 40.0
        }
        
        var cloudImageHeight: CGFloat {
            return self == .device(iphone: true) ? 70.0 : 100.0
        }
    }
    
    @objc func onButtonAction() {
    }
    
    public init(viewModel: LibraryCollectionHeaderViewModel) {
        self.viewModel = viewModel
        super.init()
        imageNode.url = viewModel.imageURL
        imageNode.contentMode = .scaleAspectFill
        cloudImageNode.image = viewModel.cloudImage
        cloudImageNode.contentMode = isPhone ? .scaleAspectFill : .scaleToFill
        let color = UIColor.v2_manenoWhite
        let paragraph = NSMutableParagraphStyle()
        paragraph.alignment = .center
        paragraph.lineBreakMode = .byWordWrapping

        let strokeColor: UIColor = .black.withAlphaComponent(0.2)
        let textAttributes = [
            NSAttributedString.Key.strokeColor: strokeColor,
            NSAttributedString.Key.foregroundColor: color,
            NSAttributedString.Key.strokeWidth: -2.0,
            NSAttributedString.Key.font: Constants.device(iphone: isPhone).titleFont,
            NSAttributedString.Key.paragraphStyle: paragraph
        ] as [NSAttributedString.Key: Any]
        nameNode.attributedText = NSMutableAttributedString(string: viewModel.name, attributes: textAttributes)

        if let booksCount = viewModel.booksCount {
          updateBookCount(booksCount)
        }
        automaticallyManagesSubnodes = true
        imageNode.imageModificationBlock = { image, _ in
            return self.imageWithGradient(img: image)
        }
    }
    
    public func updateBookCount(_ count: Int) {
        let color = UIColor.v2_manenoWhite
        let paragraph = NSMutableParagraphStyle()
        paragraph.alignment = .center
        paragraph.lineBreakMode = .byWordWrapping
        let booksText = "\(String(count)) " + viewModel.booksTitle
        booksCountNode.attributedText = NSAttributedString(
            string: booksText,
            attributes: [
                NSAttributedString.Key.font: Constants.device(iphone: isPhone).subtitleFont,
                NSAttributedString.Key.foregroundColor: color,
                NSAttributedString.Key.paragraphStyle: paragraph
            ]
        )
    }

    func imageWithGradient(img: UIImage) -> UIImage {
        return img.applyGradientOverlay()
    }

    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        buttonNode.style.height = ASDimensionMake(Constants.defaultButtonSize.height)
        let width: CGFloat = UIScreen.main.bounds.width
        cloudImageNode.style.width = ASDimensionMake(width)
        buttonNode.style.width = ASDimensionMake(Constants.defaultButtonSize.width)
        cloudImageNode.style.height = ASDimensionMake(Constants.device(iphone: isPhone).cloudImageHeight)
        let childrenStackSpec = ASStackLayoutSpec.vertical()
        childrenStackSpec.spacing = Constants.device(iphone: isPhone).stackSpacing
        childrenStackSpec.horizontalAlignment = .middle
        childrenStackSpec.verticalAlignment = .center
        childrenStackSpec.children = [nameNode, booksCountNode]
        if viewModel.buttonTitle != nil {
            childrenStackSpec.children = [nameNode, booksCountNode, buttonNode]
        }
        
        let stackInsetSpec = ASInsetLayoutSpec(insets: Constants.device(iphone: isPhone).textInset, child: childrenStackSpec)
        let commonStack = ASStackLayoutSpec.vertical()
        commonStack.spacing = 0.0
        commonStack.horizontalAlignment = .middle
        commonStack.verticalAlignment = .bottom
        commonStack.children = [stackInsetSpec, cloudImageNode]
        let backgroundSpec = ASBackgroundLayoutSpec(child: commonStack, background: imageNode)
        let insetSpec = ASInsetLayoutSpec(insets: Constants.device(iphone: isPhone).inset, child: backgroundSpec)

        imageNode.setNeedsDisplay()
        cloudImageNode.setNeedsDisplay()
        
        return insetSpec
    }
}

public struct LibraryCollectionHeaderViewModel {
    let name: String
    let imageURL: URL?
    let booksCount: Int?
    let booksTitle: String
    let buttonTitle: String?
    let cloudImage: UIImage

    public init(name: String, imageURL: URL?, booksCount: Int?, booksTitle: String, buttonTitle: String?, cloudImage: UIImage) {
        self.name = name
        self.imageURL = imageURL
        self.booksCount = booksCount
        self.booksTitle = booksTitle
        self.buttonTitle = buttonTitle
        self.cloudImage = cloudImage
    }
}


public extension UIImage {
    func applyGradientOverlay(clippingPath: UIBezierPath? = nil) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: self.size)
        let newImage = renderer.image { ctx in
            let bounds = ctx.format.bounds
            if let path = clippingPath {
                path.addClip()
                path.fill()
            }
            self.draw(in: bounds)

            let colorSpace = CGColorSpaceCreateDeviceRGB()
            let locations: [CGFloat] = [0.2, 1.0]

            let bottom = UIColor.black.withAlphaComponent(0.51).cgColor
            let top = UIColor.clear.cgColor

            let colors = [top, bottom] as CFArray

            guard let gradient = CGGradient(
                colorsSpace: colorSpace,
                colors: colors,
                locations: locations
            ) else { return }

            let startPoint = CGPoint(x: self.size.width / 2, y: 0)
            let endPoint = CGPoint(x: self.size.width / 2, y: self.size.height)

            ctx.cgContext.drawLinearGradient(gradient, start: startPoint, end: endPoint, options: .drawsBeforeStartLocation)
        }

        return newImage
    }
}
