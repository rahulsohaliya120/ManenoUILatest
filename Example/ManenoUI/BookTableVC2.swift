//
//  BookTableVC2.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 12.09.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

class BookTableVC2: ASDKViewController<ASDisplayNode> {
    private lazy var tableNode: ManenoHeaderBookTableNode = {
        return ManenoHeaderBookTableNode(style: UITableView.Style.plain, collectionLayouts: ManenoBookCollectionNode.libraryLayouts)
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
        tableNode.backgroundColor = .clear
        tableNode.manenoDelegate = self
        tableNode.manenoDataSource   = self
        
        node.addSubnode(tableNode)
        node.backgroundColor = .manenoButtonTextColor
        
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
        tableNode.reset()
    }
    
    @objc func animate() {
        tableNode.show(animated: true)
    }
    
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let btnWidth: CGFloat = 200.0
        let btnY: CGFloat = 100.0
        resetButton.frame = CGRect(x: 10, y: btnY, width: btnWidth, height: 40)
        animateButton.frame = CGRect(x: 10 * 2 + btnWidth, y: btnY, width: btnWidth, height: 40)

        let tableHeight: CGFloat = node.bounds.height - btnY - resetButton.frame.height
        tableNode.frame = CGRect(x: 0, y: btnY + resetButton.frame.height + 10.0, width: node.frame.width, height: tableHeight)
    }
}


extension BookTableVC2: ManenoHeaderTableNodeDelegate {
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, didSelectItemAt indexPath: IndexPath) {
        print("didSelectItemAt \(indexPath)")
    }
}

extension BookTableVC2: ManenoHeaderTableNodeDataSource {
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, titleForHeaderIn section: Int) -> (String?, String?)? {
        return nil
    }
    
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, nodesForHeaderIn section: Int) -> [ASDisplayNode]? {
        if section == 0 {
            let allButton = PrimaryButton1(frame: CGRect(x: 0, y: 0, width: 109, height: 42))
            allButton.setTitle("All 100", for: .normal)
            
            let insets = UIEdgeInsets(top: 10.0, left: 0, bottom: 47.0, right: 0)
            let animatedNode = ManenoAnimatedNode(view: allButton, insets: insets)
            
            let audioNode    = ManenoIconButtonNode()
            audioNode.title  = "Audio"
            audioNode.count  = "56"
            audioNode.insets = insets
            audioNode.setImage(.manenoAudio, color: .white)
            
            let booksNode    = ManenoIconButtonNode()
            booksNode.title  = "Books"
            booksNode.count  = "44"
            booksNode.insets = insets
            booksNode.setImage(.manenoBook, color: .white)
            
            let filtersNode    = ManenoIconButtonNode()
            filtersNode.title  = "Filters"
            filtersNode.insets = insets
            filtersNode.setImage(.manenoFilter)
            
            return [animatedNode, audioNode, booksNode, filtersNode]
        } else {
            return nil
        }
    }
    
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, constrainedSizeForHaedrIn section: Int) -> ASSizeRange {
        if section == 0 {
            let size = CGSize(width: tableNode.bounds.width, height: 97.0)
            return ASSizeRange(min: size, max: size)
        } else {
            let size = CGSize(width: tableNode.bounds.width, height: 50.0)
            return ASSizeRange(min: size, max: size)
        }
    }
    
    func manenoNumberOfSections(in tableNode: ManenoHeaderBookTableNode) -> Int {
        return 2
    }
    
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, numberOfItemsInSection section: Int) -> Int {
        return 40
    }
    
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
        let node = ManenoLibraryCellNode()
        node.bookURL        = URL(string: FakeCellData.randomURL())
        node.title          = FakeCellData.randomBookName()
        node.subtitle       = FakeCellData.randomAuthor()
        node.progress       = FakeCellData.randomProgress()
        node.isAudioEnabled = FakeCellData.randomIsAudioEnabled()
        node.badgeCount     = String(Int.random(in: 1...6))
        node.rate           = Double.random(in: 0...5)
        return node
    }
}
