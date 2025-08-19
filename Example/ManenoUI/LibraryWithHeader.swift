//
//  LibraryWithHeader.swift
//  ManenoUI_Example
//
//  Created by Yura Zabolotin on 31.03.2023.
//  Copyright © 2023 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI
class PolymorphBuilderExample: PolymorphBackgroundBuilder {
    func makePolymorphView() -> UIView {
        let view = UIView(frame: .zero)
        view.backgroundColor = .v2_manenoBlueLight
        return view
    }
}

class LibraryWithHeader: ASDKViewController<ASDisplayNode> {
    private lazy var collectionNode: ASCollectionNode = {
        var customlayouts = ManenoBookCollectionNode.libraryLayouts
        customlayouts.scrollDirection = .vertical
        customlayouts.itemSize = ManenoLibraryCellNode2.Constants.defaultSize
        customlayouts.minimumInteritemSpacing = 0.0
        customlayouts.minimumLineSpacing = 0.0
        customlayouts.sectionInset = UIEdgeInsets.zero
        customlayouts.sectionHeadersPinToVisibleBounds = false
        customlayouts.headerReferenceSize = CGSize(width: UIScreen.main.bounds.width, height: 500)

        return ASCollectionNode(collectionViewLayout: ManenoBookCollectionNode.libraryLayouts)
    }()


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
    }

    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        collectionNode.frame = CGRect(x: 0, y: 0, width: node.frame.width, height: view.bounds.height)
    }
    
}

extension LibraryWithHeader: ASCollectionDataSource, ASCollectionDelegateFlowLayout {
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
        let isIPhone = UIDevice.current.userInterfaceIdiom == .phone

        let viewModel = LibraryHeaderViewModel(
            isIphone: isIPhone,
            bookTitle: "Animalium",
            bookAuthor: "By Katie Scott",
            bookThumnailLink: "https://maneno.blob.core.windows.net/maneno-thumbnails/34481/SmallThumbnail/small_9780192748317.jpg",
            buttonTitle: "Continue",
            currentPage: 1,
            totalPages: 120,
            progress: 0.01,
            averageRating: 4.5,
            pagesSuffix: "pages",
            cloudImage: UIImage(named: "cloud")!
        )
        let cellNode = LibraryHeaderNode(viewModel: viewModel, polymorphBuilder: PolymorphBuilderExample())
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


