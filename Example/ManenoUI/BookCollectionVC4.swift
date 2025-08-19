//
//  BookCollectionVC4.swift
//  ManenoUI_Example
//
//  Created by Krystyna Afanasieva on 08.03.2023.
//  Copyright © 2023 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

class BookCollectionVC4: ASDKViewController<ASDisplayNode> {
    private lazy var collectionNode: ASCollectionNode = {
        var customlayouts = ManenoBookCollectionNode.libraryLayouts
        customlayouts.scrollDirection = .vertical
        customlayouts.itemSize = ManenoLibraryCellNode2.Constants.defaultSize
        customlayouts.minimumInteritemSpacing = 0.0
        customlayouts.minimumLineSpacing = 0.0
        customlayouts.sectionInset = UIEdgeInsets.zero
        customlayouts.sectionHeadersPinToVisibleBounds = false
        customlayouts.headerReferenceSize = CGSize(width: UIScreen.main.bounds.width, height: 300)

        return ASCollectionNode(collectionViewLayout: ManenoBookCollectionNode.libraryLayouts)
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
        collectionNode.clipsToBounds = false
        
        node.addSubnode(collectionNode)
        
        collectionNode.registerSupplementaryNode(ofKind: UICollectionView.elementKindSectionHeader)
        node.backgroundColor = .manenoButtonTextColor
        
        resetButton.setTitle("Reset", with: .manenoButton1(), with: .white, for: .normal)
        resetButton.backgroundColor = .manenoBgBlizzardBlue
        resetButton.addTarget(self, action: #selector(reset), forControlEvents: .touchUpInside)
        //node.addSubnode(resetButton)

        animateButton.setTitle("Start animation", with: .manenoButton1(), with: .white, for: .normal)
        animateButton.backgroundColor = .manenoBgBlizzardBlue
        animateButton.addTarget(self, action: #selector(animate), forControlEvents: .touchUpInside)
      //  node.addSubnode(animateButton)
        animate()
    }
    
    @objc func reset() {
    }
    
    @objc func animate() {


    }
    
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let btnWidth: CGFloat = 200.0
//        let tableHeight: CGFloat = 300.0
        let btnY: CGFloat = 100.0
        resetButton.frame = CGRect(x: 10, y: btnY, width: btnWidth, height: 40)
        animateButton.frame = CGRect(x: 10 * 2 + btnWidth, y: btnY, width: btnWidth, height: 40)
        let yOrigin = btnY + resetButton.frame.height + 100.0
        collectionNode.frame = CGRect(x: 0, y: 0, width: node.frame.width, height: view.bounds.height - yOrigin)
    }
}

extension BookCollectionVC4: ASCollectionDataSource, ASCollectionDelegateFlowLayout {
    public func numberOfSections(in collectionNode: ASCollectionNode) -> Int {
        return 1
    }

    public func collectionNode(_ collectionNode: ASCollectionNode, numberOfItemsInSection section: Int) -> Int {
        return 40
    }
    public func collectionNode(_ collectionNode: ASCollectionNode, supplementaryElementKindsInSection section: Int) -> [String] {
        return [UICollectionView.elementKindSectionHeader]
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, nodeForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> ASCellNode {
        let vm = LibraryCollectionHeaderViewModel(name: "Best fantasy collection", imageURL: URL(string: "https://maneno-banners.s3.eu-central-1.amazonaws.com/collectiontest.jpg")!, booksCount: 280, booksTitle: "books", buttonTitle: "Follow collection", cloudImage: UIImage(named: "cloud")!)
        let cellNode = LibraryCollectionHeaderNode(viewModel: vm)
        cellNode.automaticallyManagesSubnodes = true
        return cellNode
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
        let node = ManenoLibraryCellNode()
        node.bookURL        = URL(string: FakeCellData.randomURL())
        node.progress       = FakeCellData.randomProgress()
        node.isAudioEnabled = true
        node.isBookTypeEnabled = true
        node.badgeCount     = String(Int.random(in: 1...6))
        node.rate           = 4.9
        node.levelText = "level"
        node.isFavoriteSelected = true
        node.isBookmarkSelected = false
        node.overlayText    = Bool.random() ? "2/4 book serie" : nil
        node.didAppearAnimation = .showAnimated
        return node
    }
}


