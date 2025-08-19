//
//  BookCollectionVC3.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 11.05.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

class BookCollectionVC3: ASDKViewController<ASDisplayNode> {
    private lazy var collectionNode: ManenoBookCollectionNode = {
        var customlayouts = ManenoBookCollectionNode.libraryLayouts
        customlayouts.scrollDirection = .vertical
        customlayouts.itemSize = ManenoLibraryCellNode2.Constants.defaultSize
        customlayouts.minimumInteritemSpacing = 0.0
        customlayouts.minimumLineSpacing = 0.0
        customlayouts.sectionInset = UIEdgeInsets.zero

        return ManenoBookCollectionNode(frame: self.node.bounds, collectionViewLayout: ManenoBookCollectionNode.libraryLayouts)
    }()
    
    let resetButton   = ASButtonNode()
    let animateButton = ASButtonNode()
    
    public override init() {
        let pagerNode = ASDisplayNode()
        super.init(node: pagerNode)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        collectionNode.animationDelay = ManenoLibraryCellNode2.Constants.appearAnimationDelay
        collectionNode.backgroundColor = .clear
        collectionNode.dataSource = self
        collectionNode.manenoDelegate   = self
        collectionNode.clipsToBounds = false
        
        node.addSubnode(collectionNode)
        node.backgroundColor = .manenoButtonTextColor
        
        resetButton.setTitle("Reset", with: .manenoButton1(), with: .white, for: .normal)
        resetButton.backgroundColor = .manenoBgBlizzardBlue
        resetButton.addTarget(self, action: #selector(reset), forControlEvents: .touchUpInside)
        node.addSubnode(resetButton)
        
        animateButton.setTitle("Start animation", with: .manenoButton1(), with: .white, for: .normal)
        animateButton.backgroundColor = .manenoBgBlizzardBlue
        animateButton.addTarget(self, action: #selector(animate), forControlEvents: .touchUpInside)
        node.addSubnode(animateButton)
    }
    
    @objc func reset() {
        collectionNode.reset()
    }
    
    @objc func animate() {
        collectionNode.show(animated: true)
    }
    
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let btnWidth: CGFloat = 200.0
//        let tableHeight: CGFloat = 300.0
        let btnY: CGFloat = 100.0
        resetButton.frame = CGRect(x: 10, y: btnY, width: btnWidth, height: 40)
        animateButton.frame = CGRect(x: 10 * 2 + btnWidth, y: btnY, width: btnWidth, height: 40)
        let yOrigin = btnY + resetButton.frame.height + 100.0
        collectionNode.frame = CGRect(x: 0, y: yOrigin, width: node.frame.width, height: view.bounds.height - yOrigin)
    }
}

extension BookCollectionVC3: ASCollectionDataSource {
    public func numberOfSections(in collectionNode: ASCollectionNode) -> Int {
        return 1
    }

    public func collectionNode(_ collectionNode: ASCollectionNode, numberOfItemsInSection section: Int) -> Int {
        return 40
    }

    public func collectionNode(_ collectionNode: ASCollectionNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
        let node = ManenoLibraryCellNode2()
        node.bookURL        = URL(string: FakeCellData.randomURL())
        node.progress       = FakeCellData.randomProgress()
        //            node.isAudioEnabled = FakeCellData.randomIsAudioEnabled()
        node.badgeCount     = String(Int.random(in: 1...6))
        node.rate           = 4.5
        node.levelText      = "level"
        node.aspectRatio    = Bool.random() ? 1.36 : 1 // 1.36// 1 + CGFloat.random(in: 0...0.7)
        node.overlayText    = Bool.random() ? "2/4 book serie" : nil 
        return node
    }
}

extension BookCollectionVC3: ManenoBookCollectionNodeDelegate {
    public func collectionNode(_ collectionNode: ASCollectionNode, didSelectItemAt indexPath: IndexPath) {
        collectionNode.deselectItem(at: indexPath, animated: false)
        self.dismiss(animated: true, completion: nil)
    }
}
