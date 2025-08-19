//
//  LibraryHeaderNode.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 31.03.2023.
//

import Foundation
import AsyncDisplayKit

public protocol PolymorphBackgroundBuilder {
    func makePolymorphView() -> UIView
}

enum LibraryHeaderState {
    case normal, collapsed
}

public class LibraryHeaderNode: ASCellNode {
    var state: LibraryHeaderState = .normal
    lazy var polymorphBackground: ASDisplayNode = {
        let background = ASDisplayNode(viewBlock: { [weak self] () -> UIView in
            return self?.polymorphBuilder.makePolymorphView() ?? UIView()
        })
        return background
    }()
    private let badgeNode: HeadingBookBadgeNode
    private let bookNameNode = ASTextNode()
    private let authorNameNode = ASTextNode()
    private let booksCountNode = ASTextNode()
    private let imageNode = ASNetworkImageNode()
    private let bookNode = ManenoBookNetworkPreviewNode(animationDirection: .bottomToTop, style: .fixedRotation)
    private let ratingBadge: BookRatingBadge
    private let polymorphBuilder: PolymorphBackgroundBuilder
    private let pageProgressNode = ASTextNode()
    private let progressSuffixNode = ASTextNode()
    private let progress = ManenoBookProgressNode()
    lazy var buttonNode: ASDisplayNode = {
        let button = ASDisplayNode(viewBlock: { [weak self] () -> UIView in
            return self?.ctaButton ?? UIView()
        })
        return button
    }()
    lazy var ctaButton: PrimaryButtonSmall = {
        var config = BaseShapeButtonConfiguration.v2_default
        config.preferredFont = viewModel.isIphone ? ManenoTextStyle.button2.font: ManenoTextStyle.button1.font
        let btn = PrimaryButtonSmall(frame: .zero, configuration: config)
        btn.addTarget(self, action: #selector(onButtonAction), for: .touchUpInside)
        btn.setTitle(viewModel.buttonTitle, for: .normal)
        return btn
    }()
    private let cloudImageNode = ASImageNode()

    let viewModel: LibraryHeaderViewModel
    public var onButtonTap: (() -> Void)?

    public enum Constants: Equatable {
        case device(iphone: Bool)

        var titleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.subheading1.font : ManenoTextStyle.heading4.font
        }

        var authorFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraph5.font : ManenoTextStyle.paragraphBold3.font
        }

        var pagesFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraphBold3.font : ManenoTextStyle.subheading4.font
        }

        var pagesSuffixFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraph5.font : ManenoTextStyle.paragraph4.font
        }

        static var defaultButtonSize: CGSize {
            return CGSize(width: 223.0, height: 55.0)
        }

        static var progressSize: CGSize {
            return CGSize(width: 138.0, height: 4.0)
        }
        var cloudImageHeight: CGFloat {
            return self == .device(iphone: true) ? 60.0 : 80.0
        }
        var mainStackSpacing: CGFloat {
            return self == .device(iphone: true) ? 5.0 : 62.0
        }
        static var bookAspectRatio: CGFloat = 1.66

        var bookHeight: CGFloat {
            return self == .device(iphone: true) ? 200.0 : 270.0
        }
        var descriptionStackSpacing: CGFloat {
            return self == .device(iphone: true) ? 8.0 : 20.0
        }
        var titleStackSpacing: CGFloat {
            return self == .device(iphone: true) ? 3.0 : 9.0
        }

        var inset: UIEdgeInsets {
            return self == .device(iphone: true) ? UIEdgeInsets(top: 20.0, left: 20.0, bottom: 60.0, right: 20.0) : UIEdgeInsets(top: 70.0, left: 100.0, bottom: 70.0, right: 100.0)
        }
        var buttonInset: UIEdgeInsets {
            return self == .device(iphone: true) ? UIEdgeInsets(top: 20.0, left: 0.0, bottom: 30.0, right: 0.0) : UIEdgeInsets(top: 30.0, left: 0.0, bottom: 40.0, right: 0.0)
        }
        var titleWidthMultiplier: CGFloat {
            return self == .device(iphone: true) ? 0.8 : 0.5
        }
        static var pagesStackSpacing: CGFloat = 4.0

        public static var height = 550.0
        public static var collapsedHeight = 120.0
    }

    public init(viewModel: LibraryHeaderViewModel, polymorphBuilder: PolymorphBackgroundBuilder) {
        self.state = viewModel.collapsed ? .collapsed : .normal
        self.viewModel = viewModel
        let hideRating = viewModel.averageRating == nil
        self.ratingBadge = BookRatingBadge(
            sizeStyle: viewModel.isIphone ? .compact : .normal    
        )
        self.ratingBadge.isHidden = hideRating
        let hideProgress = viewModel.percentComplete == nil
        self.progress.isHidden = hideProgress
        self.polymorphBuilder = polymorphBuilder
        self.badgeNode = HeadingBookBadgeNode(text: viewModel.badgeTitle, isPhone: viewModel.isIphone)
        super.init()

        rotateBadge()
        bookNameNode.maximumNumberOfLines = 0
        automaticallyManagesSubnodes = true
        updateContent()
        cloudImageNode.image = viewModel.cloudImage
        cloudImageNode.contentMode = viewModel.isIphone ? .scaleAspectFill : .scaleToFill
    }

    func rotateBadge() {
        let angle: CGFloat = -12
        badgeNode.transform = CATransform3DMakeRotation(angle * .pi/180, 0, 0, 1)
    }

    func updateContent() {
        updateBookName()
        updateAuthorName()
        updateProgressLabel()
        updateProgressSuffix()
        bookNode.url = URL(string: viewModel.bookThumnailLink)
        let hideRating = viewModel.averageRating == nil
        ratingBadge.updateImages(with: Int(viewModel.averageRating ?? 0))
        let hideProgress = viewModel.percentComplete == nil
        if let percentCompleted = viewModel.percentComplete {
            progress.setProgress(CGFloat(percentCompleted) / 100.0, animated: false)
            progress.isHidden = false
        } else {
            progress.isHidden = true
        }
        progress.isHidden = hideProgress
        ratingBadge.isHidden = hideRating
        badgeNode.updateText(with: viewModel.badgeTitle)
        ctaButton.setTitle(viewModel.buttonTitle, for: .normal)
    }

    private func makeTextAttributes(with font: UIFont) -> [NSAttributedString.Key: Any] {
        let color = UIColor.v2_manenoWhite
        let paragraph = NSMutableParagraphStyle()
        paragraph.alignment = viewModel.isIphone ? .center : .left
        paragraph.lineBreakMode = .byWordWrapping

        let textAttributes = [
            NSAttributedString.Key.foregroundColor: color,
            NSAttributedString.Key.font: font,
            NSAttributedString.Key.paragraphStyle: paragraph
        ] as [NSAttributedString.Key: Any]
        return textAttributes
    }

    private func updateBookName() {
        let textAttributes = makeTextAttributes(with: Constants.device(iphone: viewModel.isIphone).titleFont)
        bookNameNode.attributedText = NSMutableAttributedString(string: viewModel.bookTitle, attributes: textAttributes)
    }

    private func updateAuthorName() {
        if let authorName = viewModel.bookAuthor {
            let textAttributes = makeTextAttributes(with: Constants.device(iphone: viewModel.isIphone).authorFont)
            authorNameNode.attributedText = NSMutableAttributedString(string: authorName, attributes: textAttributes)
            authorNameNode.isHidden = true
        } else {
            authorNameNode.isHidden = true
        }
    }

    private func updateProgressLabel() {
        if let currentProgress = viewModel.percentComplete {
            let totalProgress = 100
            let textAttributes = makeTextAttributes(with: Constants.device(iphone: viewModel.isIphone).pagesFont)
            let text = "\(currentProgress) / \(totalProgress)"
            pageProgressNode.attributedText = NSMutableAttributedString(string: text, attributes: textAttributes)
            pageProgressNode.isHidden = false
            progressSuffixNode.isHidden = false
        } else {
            pageProgressNode.isHidden = true
            progressSuffixNode.isHidden = true
        }
    }

    private func updateProgressSuffix() {
        let textAttributes = makeTextAttributes(with: Constants.device(iphone: viewModel.isIphone).pagesSuffixFont)
        progressSuffixNode.attributedText = NSMutableAttributedString(string: viewModel.pagesSuffix, attributes: textAttributes)
    }

    @objc func onButtonAction() {
        onButtonTap?()
    }

    public override func didEnterVisibleState() {
        super.didEnterVisibleState()
        progress.showComponents(true)
        bookNode.showComponents(false)
    }

    func collapsedLayoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        cloudImageNode.style.width = ASDimensionMake(constrainedSize.max.width)
        cloudImageNode.style.height = ASDimensionMake(Constants.device(iphone: viewModel.isIphone).cloudImageHeight)
        let cloudPosition = ASCenterLayoutSpec(horizontalPosition: .center, verticalPosition: .end, sizingOption: .minimumHeight, child: cloudImageNode)
        let cloudOverlayStack = ASOverlayLayoutSpec(child: polymorphBackground, overlay: cloudPosition)
        return cloudOverlayStack
    }

    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        guard state == .normal else {
            return collapsedLayoutSpecThatFits(constrainedSize)
        }
        buttonNode.style.preferredSize = Constants.defaultButtonSize
        let mainStack = viewModel.isIphone ?  ASStackLayoutSpec.vertical() : ASStackLayoutSpec.horizontal()
        mainStack.spacing = Constants.device(iphone: viewModel.isIphone).mainStackSpacing
        mainStack.alignItems = .center
        mainStack.verticalAlignment = viewModel.isIphone ? .top : .center
        mainStack.alignContent = viewModel.isIphone ? .start : .center
        var ratio = ASRatioLayoutSpec(ratio: Constants.bookAspectRatio, child: bookNode)
        if let dimensionWidth = viewModel.dimensionWidth, let dimensionHeight = viewModel.dimensionHeight {
            ratio = ASRatioLayoutSpec(ratio: CGFloat(dimensionHeight) / CGFloat(dimensionWidth), child: bookNode)
        }
        ratio.style.height = ASDimensionMake(Constants.device(iphone: viewModel.isIphone).bookHeight)

        let badge = ASCornerLayoutSpec(child: ratio, corner: badgeNode, location: .topLeft)

        let descriptionStack = ASStackLayoutSpec.vertical()
        descriptionStack.spacing = Constants.device(iphone: viewModel.isIphone).descriptionStackSpacing
        descriptionStack.alignItems = viewModel.isIphone ? .center : .start
        let bookTitleAndAuthorStack = ASStackLayoutSpec.vertical()
        bookTitleAndAuthorStack.spacing = Constants.device(iphone: viewModel.isIphone).titleStackSpacing
        bookTitleAndAuthorStack.children = [bookNameNode, authorNameNode]
        authorNameNode.style.height = ASDimensionMake(1.0)
        bookNameNode.style.width = ASDimensionMake(constrainedSize.max.width * Constants.device(iphone: viewModel.isIphone).titleWidthMultiplier)
        var descriptionContent: [ASLayoutElement] = []
        descriptionContent.append(ratingBadge)
        descriptionContent.append(bookTitleAndAuthorStack)

        let pagesStack = ASStackLayoutSpec.vertical()
        pagesStack.spacing = Constants.pagesStackSpacing

        var pagesContent: [ASLayoutElement] = []
        let pages = ASRelativeLayoutSpec(
            horizontalPosition: .start,
            verticalPosition: .start,
            sizingOption: .minimumSize,
            child: pageProgressNode
        )
        let pagesSuffix = ASRelativeLayoutSpec(
            horizontalPosition: .end,
            verticalPosition: .end,
            sizingOption: .minimumSize,
            child: progressSuffixNode
        )
        let progressTextStack = ASStackLayoutSpec.horizontal()
        let spacer = ASLayoutSpec()
        spacer.style.flexGrow = 1.0
        progressTextStack.children = [pages, spacer, pagesSuffix]
        pagesContent.append(progressTextStack)

        progress.style.preferredSize = Constants.progressSize
        pagesContent.append(progress)
        pagesStack.children = pagesContent

        descriptionContent.append(pagesStack)
        let buttonInsetSpec = ASInsetLayoutSpec(insets: Constants.device(iphone: viewModel.isIphone).buttonInset, child: buttonNode)
        descriptionContent.append(buttonInsetSpec)
        descriptionStack.children = descriptionContent

        mainStack.children = [badge, descriptionStack]
        let insetStack = ASInsetLayoutSpec(insets: Constants.device(iphone: viewModel.isIphone).inset, child: mainStack)
        cloudImageNode.style.width = ASDimensionMake(constrainedSize.max.width)
        cloudImageNode.style.height = ASDimensionMake(Constants.device(iphone: viewModel.isIphone).cloudImageHeight)
        let cloudPosition = ASCenterLayoutSpec(horizontalPosition: .center, verticalPosition: .end, sizingOption: .minimumHeight, child: cloudImageNode)

        let centeredContentStack = ASCenterLayoutSpec(
            horizontalPosition: .center,
            verticalPosition: .center,
            sizingOption: .minimumSize,
            child: insetStack
        )

        let polymorhpBackgroundStack = ASBackgroundLayoutSpec(child: centeredContentStack, background: polymorphBackground)
        let cloudOverlayStack = ASOverlayLayoutSpec(child: polymorhpBackgroundStack, overlay: cloudPosition)
        return cloudOverlayStack
    }
}
