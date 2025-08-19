//
//  ManenoBookCellNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 18.07.2020.
//

import Foundation
import AsyncDisplayKit

public class ManenoBookCellNode: ASCellNode {
    private let bookNode = ManenoBookNetworkPreviewNode(animationDirection: .rightToLeft)
    private let likeNode = ManenoImageNode.animatedImageNode(.like)
    private let textNode = ManenoBookTitleNode()
    private let progressNode = ManenoBookProgressNode()
    private let audioNode = ManenoTextLabelNode()
    
    private var _didAppearAnimation: ManenoBookCellNodeState = .wait

    enum Constants {
        static let bookSize = CGSize(width: 94.0, height: 130.0)
        static let likeSize = CGSize(width: 32.0, height: 32.0)
        static let textAnimationDuration: TimeInterval = 0.8
    }
    
    //MARK: - public properties
    
    public var bookURL: URL? {
        set { bookNode.url = newValue }
        get { return bookNode.url }
    }
    
    public var title: String? {
        set { textNode.title = newValue }
        get { return textNode.title }
    }
    
    public var subtitle: String? {
        set { textNode.subtitle = newValue }
        get { return textNode.subtitle }
    }
    
    public var progress: CGFloat {
        set { progressNode.progress = newValue }
        get { return progressNode.progress }
    }
    
    public var isAudioEnabled: Bool = false {
        didSet {
            audioNode.isHidden = isAudioEnabled
        }
    }
    
    public override init() {
        super.init()
        backgroundColor = UIColor.clear
        clipsToBounds = false
        
        audioNode.text = "AUDIO"
        audioNode.image = .manenoAudio
        audioNode.color = .manenoArapawaColor
        
        likeNode.image = UIImage.Others.manenoHeart

        automaticallyManagesSubnodes = true
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        bookNode.style.width  = ASDimensionMake(Constants.bookSize.width)
        bookNode.style.height = ASDimensionMake(Constants.bookSize.height)
        
        progressNode.style.width  = ASDimensionMake(Constants.bookSize.width * 0.8)
        progressNode.style.height = ASDimensionMake(6.0)
        
        textNode.style.width  = ASDimensionMake(Constants.bookSize.width * 1.3)

        likeNode.style.height = ASDimensionMake(Constants.likeSize.width)
        likeNode.style.width = ASDimensionMake(Constants.likeSize.width)
        let heartCornerSpec = ASCornerLayoutSpec(child: bookNode, corner: likeNode, location: .bottomRight)
        
        let textWidth = audioNode.text?.width(with: ManenoTextLabelNode.Constants.textFont.lineHeight, font: ManenoTextLabelNode.Constants.textFont) ?? 0
        let audioWidth = ManenoTextLabelNode.Constants.textFont.lineHeight + ManenoTextLabelNode.Constants.spacing * 3 + textWidth
        audioNode.style.height = ASDimensionMake(Constants.likeSize.width)
        audioNode.style.width = ASDimensionMake(audioWidth)
        
        let audioCornerSpec = ASCornerLayoutSpec(child: heartCornerSpec, corner: audioNode, location: .bottomLeft)

        let contentStack               = ASStackLayoutSpec.vertical()
        contentStack.spacing           = 19.0
        contentStack.verticalAlignment = .top
        contentStack.horizontalAlignment = .middle

        contentStack.children = [progressNode, audioCornerSpec, textNode]
        
        
        return contentStack
    }
}

extension ManenoBookCellNode: ManenoDisplayProtocol {
    public var didAppearAnimation: ManenoBookCellNodeState {
        set { _didAppearAnimation = newValue }
        get { return _didAppearAnimation }
    }
    
    public func willDisplay(with delay: Double) {
        switch didAppearAnimation {
        case .wait: break
            
        case .showAnimated:
            let time = DispatchTime.time(for: delay)
            DispatchQueue.main.asyncAfter(deadline: time) { [weak self] in
                self?.bookNode.showComponents(true)
            }
                        
            //3
            let progressDeadlineTime = DispatchTime.now() + .milliseconds(550)
            DispatchQueue.main.asyncAfter(deadline: progressDeadlineTime) { [weak self] in
                self?.progressNode.showComponents(true)
            }
            
            //4
            let badgeDeadlineTime = DispatchTime.now() + .milliseconds(600)
            DispatchQueue.main.asyncAfter(deadline: badgeDeadlineTime) { [weak self] in
                self?.likeNode.showComponents(true)
                self?.audioNode.showComponents(true)
            }
            
            //5
             let deadlineTime = DispatchTime.now() + .milliseconds(850)
             DispatchQueue.main.asyncAfter(deadline: deadlineTime) { [weak self] in
                 self?.textNode.showComponents(true)
             }

        case .forceShow:
            bookNode.showComponents(false)
            likeNode.showComponents(false)
            textNode.showComponents(false)
            progressNode.showComponents(false)
            audioNode.showComponents(false)
        }
    }
    
    public func didEndDisplay() { }
}




