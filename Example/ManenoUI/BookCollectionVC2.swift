//
//  BookCollectionVC2.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 05.09.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

class BookCollectionVC2: ASDKViewController<ASDisplayNode> {
    private lazy var collectionNode: ManenoBookCollectionNode = {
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
        let tableHeight: CGFloat = 300.0
        let btnY: CGFloat = 100.0
        resetButton.frame = CGRect(x: 10, y: btnY, width: btnWidth, height: 40)
        animateButton.frame = CGRect(x: 10 * 2 + btnWidth, y: btnY, width: btnWidth, height: 40)
        collectionNode.frame = CGRect(x: 0, y: btnY + resetButton.frame.height + 100.0, width: node.frame.width, height: tableHeight)
    }
}

extension BookCollectionVC2: ASCollectionDataSource {
    public func numberOfSections(in collectionNode: ASCollectionNode) -> Int {
        return 1
    }

    public func collectionNode(_ collectionNode: ASCollectionNode, numberOfItemsInSection section: Int) -> Int {
        return 40
    }

    public func collectionNode(_ collectionNode: ASCollectionNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
//        if indexPath.row == 0 {
//            let lottieView = UIView()
//            lottieView.backgroundColor = .blue
//            return ManenoViewCellNode(view: lottieView, insets: UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10))
//        } else {
            let node = ManenoLibraryCellNode()
            node.bookURL        = URL(string: FakeCellData.randomURL())
            node.title          = FakeCellData.randomBookName()
            node.subtitle       = FakeCellData.randomAuthor()
            node.progress       = FakeCellData.randomProgress()
            node.isAudioEnabled = FakeCellData.randomIsAudioEnabled()
            node.badgeCount     = String(Int.random(in: 1...6))
            node.rate           = Double.random(in: 0...5)
            return node
//        }
    }
}

extension BookCollectionVC2: ManenoBookCollectionNodeDelegate {
    public func collectionNode(_ collectionNode: ASCollectionNode, didSelectItemAt indexPath: IndexPath) {
        collectionNode.deselectItem(at: indexPath, animated: false)
        self.dismiss(animated: true, completion: nil)
    }
}
