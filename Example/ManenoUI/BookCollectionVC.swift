//
//  BookCollectionVC1.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 25.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

class BookCollectionVC1: ASDKViewController<ASDisplayNode> {
    private lazy var collectionNode: ManenoBookCollectionNode = {
        return ManenoBookCollectionNode(frame: self.node.bounds)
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
        collectionNode.backgroundColor = .clear
        collectionNode.dataSource = self
        collectionNode.manenoDelegate   = self
        
        node.addSubnode(collectionNode)
        node.backgroundColor = .manenoBgBlizzardBlue
        
        resetButton.setTitle("Reset", with: .manenoButton1(), with: .manenoBgSaffron, for: .normal)
        resetButton.backgroundColor = .white
        resetButton.addTarget(self, action: #selector(reset), forControlEvents: .touchUpInside)
        node.addSubnode(resetButton)
        
        animateButton.setTitle("Start animation", with: .manenoButton1(), with: .manenoBgSeaPink, for: .normal)
        animateButton.backgroundColor = .white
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
        let btnY: CGFloat = node.frame.height - ManenoBookCollectionNode.defaultHeight - 100.0
        resetButton.frame = CGRect(x: 10, y: btnY, width: btnWidth, height: 40)
        animateButton.frame = CGRect(x: 10 * 2 + btnWidth, y: btnY, width: btnWidth, height: 40)
        collectionNode.frame = CGRect(x: 0, y: node.frame.height - ManenoBookCollectionNode.defaultHeight, width: node.frame.width, height: ManenoBookCollectionNode.defaultHeight)
    }
}

extension BookCollectionVC1: ASCollectionDataSource {
    public func numberOfSections(in collectionNode: ASCollectionNode) -> Int {
        return 1
    }

    public func collectionNode(_ collectionNode: ASCollectionNode, numberOfItemsInSection section: Int) -> Int {
        return 40
    }

    public func collectionNode(_ collectionNode: ASCollectionNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
        let node = ManenoBookCellNode()
        node.bookURL        = URL(string: FakeCellData.randomURL())
        node.title          = FakeCellData.randomBookName()
        node.subtitle       = FakeCellData.randomAuthor()
        node.progress       = FakeCellData.randomProgress()
        node.isAudioEnabled = FakeCellData.randomIsAudioEnabled()
        return node
    }
}

extension BookCollectionVC1: ManenoBookCollectionNodeDelegate {
    public func collectionNode(_ collectionNode: ASCollectionNode, didSelectItemAt indexPath: IndexPath) {
        collectionNode.deselectItem(at: indexPath, animated: false)
        self.dismiss(animated: true, completion: nil)
    }
}
