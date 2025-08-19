//
//  ManenoTabNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 13.06.2021.
//

import Foundation
import AsyncDisplayKit

public enum TabState {
    case normal
    case selected
}
public enum TabTitleState {
    case visible
    case hidden
}

public class ManenoTabNode: ASCellNode {
    public static var circleHeight = 40.0

    private let closeButton = ASButtonNode()
    private let button      = ASButtonNode()
    private var imageNodes: [ASDisplayNode] = []
    private var titleTextNodes = [ASTextNode]()
    
    private let selectedStyle: ManenoTextStyle
    private let normalStyle  : ManenoTextStyle
    
    let imageNode = ASNetworkImageNode()
    private let selectedBgColor: UIColor
    private let normalBgColor  : UIColor
    let tabStyle: TabStyle
    let tabType: TabType
    
    public enum TabType {
        case equalWidth
        case compact
        case prefferedHeight(height: CGFloat)
    }

    public enum TabStyle {
        case leftIcon
        case rightIcon
        case leftNetworkIcon
        case rightNetworkIcon
        case iconsOnOff
        case tab
        case outline
        case circle

        func textStyle() -> (normal: ManenoTextStyle, selected: ManenoTextStyle) {
            switch self {
            case .leftIcon, .rightIcon, .rightNetworkIcon, .leftNetworkIcon, .iconsOnOff, .circle:
                let selected = ManenoTextStyle.custom(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite,
                                                      font: ManenoTextStyle.paragraphBold1.font)
                let normal = ManenoTextStyle.custom(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoBlueLight,
                                                    font: ManenoTextStyle.paragraphBold1.font)
                return (normal, selected)
                
            case .tab:
                let selected = ManenoTextStyle.custom(lightColor: .v2_manenoTextPrimary, darkColor: .v2_manenoWhite,
                                                      font: ManenoTextStyle.paragraph4.font)
                let normal = ManenoTextStyle.custom(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite,
                                                    font: ManenoTextStyle.paragraph4.font)
                return (normal, selected)
                
            case .outline:
                let normal = ManenoTextStyle.custom(lightColor: .v2_manenoTextPrimary, darkColor: .v2_manenoWhite,
                                                    font: ManenoTextStyle.paragraphBold1.font)
                return (normal, normal)
            }
        }
        
        func backgroundColor() -> (normal: UIColor, selected: UIColor) {
            switch self {
            case .leftIcon, .rightIcon, .rightNetworkIcon, .leftNetworkIcon, .iconsOnOff, .circle:
                let normalColor = UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark)
                let selectedColor = UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoBlueLight)
                return (normalColor, selectedColor)
                
            case .tab:
                let normalColor   = UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoBlueLight)
                let selectedColor = UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark)
                return (normalColor, selectedColor)

            case .outline:
                return (UIColor.clear, UIColor.clear)
            }
        }
        
        func outlineColor() -> UIColor {
            switch self {
            case .leftIcon, .rightIcon, .rightNetworkIcon, .leftNetworkIcon, .tab, .iconsOnOff, .circle:
                return UIColor.clear

            case .outline:
                return UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoBlueLight)
            }
        }
    }
    
    var didAnimate = false

    public var state: TabState = .normal {
        didSet {
            button.isSelected = state == .selected
            updateState()
        }
    }
    
    public var titleState: TabTitleState = .visible {
        didSet {
            guard oldValue != titleState else { return }
            updateTitleState()
        }
    }
    
    
    public var title: String? {
        didSet {
            setupTitle()
        }
    }
    
    public var imageURL: URL? {
        didSet {
            addImageByURL(imageURL)
        }
    }
    public var imageName: String? {
        didSet {
            addImage(UIImage(named: (imageName ?? "") + "_off"))
        }
    }
    

    public var isClosedEnable: Bool {
        set { closeButton.isHidden = !newValue}
        get { !closeButton.isHidden }
    }
        
    public var insets = UIEdgeInsets(top: 9.0, left: 15.0, bottom: 9.0, right: 15.0)
    public var networkImageSize = CGSize(width: 24, height: 24)


    public init(style: TabStyle, type: TabType) {
        self.tabStyle = style
        self.tabType = type
        self.normalStyle     = style.textStyle().normal
        self.selectedStyle   = style.textStyle().selected
        self.selectedBgColor = style.backgroundColor().selected
        self.normalBgColor   = style.backgroundColor().normal
        super.init()
        isClosedEnable = false
        closeButton.isHidden = true
        closeButton.setImage(UIImage.Dashboard.manenoClose?.withRenderingMode(.alwaysTemplate), for: .normal)
        button.setTitle("", with: nil, with: nil, for: .normal)
        automaticallyManagesSubnodes = true
        borderColor = style.outlineColor().cgColor
        borderWidth = 2.0
        clipsToBounds = false
        updateState()
    }
    
    public func addImage(_ img: UIImage?) {
        guard let img = img else { return }
        let imageNode = ASImageNode()
        let tintImg = img.withRenderingMode(.alwaysTemplate)
        imageNode.image = tintImg
        imageNodes.append(imageNode)
        updateState()
    }
    
    
   public func addImageByURL(_ url: URL?) {
        guard let url = url else { return }
        imageNode.url = url
        imageNode.contentMode = .scaleAspectFill
   }
    
    private func updateState() {
        let style = button.isSelected ? selectedStyle : normalStyle
        if tabStyle == .iconsOnOff, let imageName = imageName {
            let postfix = button.isSelected ? "_on" : "_off"
            (imageNodes.first as? ASImageNode)?.image = UIImage(named: imageName + postfix)
        } else {
            for imageNode in imageNodes {
                imageNode.tintColor   = style.color
                closeButton.tintColor = style.color
            }
        }

        for textNode in titleTextNodes {
            let title = textNode.attributedText?.string
            textNode.makeLine(with: title, font: style.font, textColor: style.color, numberOfLines: 1)
        }
        
        if button.isSelected {
            backgroundColor = selectedBgColor
        } else {
            backgroundColor = normalBgColor
        }
    }
    
    func updateTitleState() {
        if !imageNodes.isEmpty {
            if titleState == .hidden {
                titleTextNodes.removeAll()
            } else {
                setupTitle()
            }
        }
    }
    
    
    private func setupTitle() {
        titleTextNodes.removeAll()
        guard let title = title else { return }
        titleTextNodes = title.map { (character) -> ASTextNode in
            let textNode = ASTextNode()
            if state == .selected {
                textNode.makeLine(with: String(character), font: selectedStyle.font,
                                  textColor: selectedStyle.color, numberOfLines: 1)
            } else {
                textNode.makeLine(with: String(character), font: normalStyle.font,
                                  textColor: normalStyle.color, numberOfLines: 1)
            }
            return textNode
        }
    }
    
    public func addTarget(_ target: Any?, action: Selector, for controlEvents: ASControlNodeEvent) {
        button.addTarget(target, action: action, forControlEvents: controlEvents)
    }
    
    public func addCloseTarget(_ target: Any?, action: Selector, for controlEvents: ASControlNodeEvent) {
        closeButton.addTarget(target, action: action, forControlEvents: controlEvents)
    }
        
    public override func layoutDidFinish() {
        super.layoutDidFinish()
        cornerRadius = bounds.height / 2
    }
        
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        if didAnimate {
            let titleStack = ASStackLayoutSpec.horizontal()
            titleStack.verticalAlignment = .center
            titleStack.horizontalAlignment = tabStyle == .circle ? .middle : .left
            titleStack.children = titleTextNodes
            
            let contentStack = ASStackLayoutSpec.horizontal()
            contentStack.verticalAlignment = .center
            contentStack.horizontalAlignment = .left
            contentStack.spacing = titleTextNodes.isEmpty ? 0.0 : 6.0
            switch tabStyle {
                
            case .leftIcon, .tab, .outline, .iconsOnOff:
                contentStack.children = imageNodes + [titleStack]
            case .rightIcon:
                contentStack.children = [titleStack] + imageNodes
            case .leftNetworkIcon:
                imageNode.style.width = ASDimensionMake(networkImageSize.width)
                imageNode.style.height = ASDimensionMake(networkImageSize.height)
                contentStack.children = [imageNode, titleStack]
            case .rightNetworkIcon:
                imageNode.style.width = ASDimensionMake(networkImageSize.width)
                imageNode.style.height = ASDimensionMake(networkImageSize.height)
                contentStack.children = [titleStack, imageNode]
            case .circle:
                titleStack.style.minWidth = ASDimensionMake(ManenoTabNode.circleHeight)
                titleStack.style.minHeight = ASDimensionMake(ManenoTabNode.circleHeight)
                let square = ASRatioLayoutSpec(ratio: 1.0, child: titleStack)
                contentStack.spacing = 0.0
                contentStack.children = [square]
            }
           
            let overlaySpec = ASOverlayLayoutSpec(child: contentStack, overlay: button)
            let finalSpec: ASInsetLayoutSpec
            if isClosedEnable {
                let contentStack2 = ASStackLayoutSpec.horizontal()
                contentStack2.verticalAlignment = .center
                contentStack2.horizontalAlignment = .left
                contentStack2.spacing = 6.0
                contentStack2.children = [overlaySpec, closeButton]

                finalSpec = ASInsetLayoutSpec(insets: insets, child: contentStack2)
            } else if tabStyle == .circle {
                finalSpec = ASInsetLayoutSpec(insets: UIEdgeInsets.zero, child: overlaySpec)
            } else {
                finalSpec = ASInsetLayoutSpec(insets: insets, child: overlaySpec)
            }
            switch tabType {
            case .prefferedHeight(let height):
                contentStack.style.minHeight = ASDimensionMake(height)
            case .equalWidth:
                titleStack.style.flexGrow = 1.0
                contentStack.style.width = ASDimensionMakeWithFraction(1.0)
            default:
                break
            }
            return finalSpec
        } else {
            let fakeStack = ASStackLayoutSpec.vertical()
            fakeStack.style.minWidth  = ASDimensionMakeWithPoints(1.0)
            fakeStack.style.minHeight = ASDimensionMakeWithPoints(max(selectedStyle.font.lineHeight, normalStyle.font.lineHeight))

            return fakeStack
        }
    }
    
    public override func animateLayoutTransition(_ context: ASContextTransitioning) {
           guard context.isAnimated() else {
               super.animateLayoutTransition(context)
               return
           }
        var allItems: [ASDisplayNode?] = imageNodes
        allItems.append(contentsOf: titleTextNodes)
        
        var delay = 0.0
        let duration = animationDuration / Double(allItems.count)

        _ = allItems.map { (displayNode) -> Void in
            guard let displayNode = displayNode else { return }
            let finalFrame = context.finalFrame(for: displayNode)
            
            displayNode.frame = CGRect(origin: CGPoint(x: finalFrame.origin.x, y: finalFrame.origin.y), size: finalFrame.size)
            displayNode.alpha = 0
            displayNode.transform = CATransform3DMakeScale(0.1, 0.1, 1)
            
            UIView.animate(withDuration: duration, delay: delay, options: .curveEaseInOut, animations: {
                displayNode.alpha = 1
                displayNode.transform = CATransform3DMakeScale(1, 1, 1)
                
            }) { (_) in
            }
            delay += duration
        }
        let deadlineTime = DispatchTime.time(for: delay)
        DispatchQueue.main.asyncAfter(deadline: deadlineTime) {
            context.completeTransition(true)
        }
    }
}

extension ManenoTabNode: ManenoShowAnimatedProtocol {
    public var animationDuration: Double {
        return 0.4
    }
    
    public func showComponents(_ animated: Bool) {
        didAnimate = true
        transitionLayout(withAnimation: animated, shouldMeasureAsync: true)
    }
}
