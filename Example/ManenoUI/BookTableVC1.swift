//
//  BookTableVC1.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 31.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

class BookTableVC1: ASDKViewController<ASDisplayNode> {
    private lazy var tableNode: ManenoHeaderBookTableNode = {
        return ManenoHeaderBookTableNode(style: UITableView.Style.plain)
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
        tableNode.reset()
    }
    
    @objc func animate() {
        tableNode.show(animated: true)
    }
    
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let btnWidth: CGFloat = 200.0
        let btnY: CGFloat = node.frame.height - ManenoBookCollectionNode.defaultHeight - 100.0
        resetButton.frame = CGRect(x: 10, y: btnY, width: btnWidth, height: 40)
        animateButton.frame = CGRect(x: 10 * 2 + btnWidth, y: btnY, width: btnWidth, height: 40)
        tableNode.frame = CGRect(x: 0, y: node.frame.height - ManenoBookCollectionNode.defaultHeight, width: node.frame.width, height: ManenoBookCollectionNode.defaultHeight)
    }
    
}


extension BookTableVC1: ManenoHeaderTableNodeDelegate {
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, didSelectItemAt indexPath: IndexPath) {
        print("didSelectItemAt \(indexPath)")
    }
}

extension BookTableVC1: ManenoHeaderTableNodeDataSource {
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, titleForHeaderIn section: Int) -> (String?, String?)? {
        return ("MY SHELF", "8")
    }
    
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, nodesForHeaderIn section: Int) -> [ASDisplayNode]? {
        return nil
    }
    
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, constrainedSizeForHaedrIn section: Int) -> ASSizeRange {
        let size = CGSize(width: tableNode.bounds.width, height: 40.0)
        return ASSizeRange(min: size, max: size)
    }
    
    func manenoNumberOfSections(in tableNode: ManenoHeaderBookTableNode) -> Int {
        return 1
    }
    
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, numberOfItemsInSection section: Int) -> Int {
        return 40
    }
    
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
        let node = ManenoBookCellNode()
        node.bookURL        = URL(string: FakeCellData.randomURL())
        node.title          = FakeCellData.randomBookName()
        node.subtitle       = FakeCellData.randomAuthor()
        node.progress       = FakeCellData.randomProgress()
        node.isAudioEnabled = FakeCellData.randomIsAudioEnabled()
        return node
    }
}
