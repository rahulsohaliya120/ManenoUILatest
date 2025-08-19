//
//  CategoriesVc.swift
//  ManenoUI_Example
//
//  Created by Yura Zabolotin on 07.12.2022.
//  Copyright © 2022 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

struct CategorieItemModel {
    let title: String
    let image: UIImage
}

class CategoriesVc: ASDKViewController<ASDisplayNode> {
    private lazy var collectionNode: ASCollectionNode = {
        return ASCollectionNode(frame: self.node.bounds, collectionViewLayout: CategoriesVc.defaultLayouts)
    }()

    public static let defaultLayouts: UICollectionViewFlowLayout = {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 0.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0)
        layout.itemSize                = CGSize(width: 212.0, height: 75.0)
        return layout
    }()

    let resetButton   = ASButtonNode()
    let animateButton = ASButtonNode()
    let cellTypes = [CategorieItemModel(title: "Animals", image: UIImage(named: "category")!)]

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
        let identifier = String(describing: CategoryCollectionViewCell.self)
        let nib = UINib(nibName: identifier, bundle: .main)
        collectionNode.view.register(nib, forCellWithReuseIdentifier: "cell")
        collectionNode.layoutInspector = self

        node.addSubnode(collectionNode)
        node.backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)
    }

    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        collectionNode.frame = CGRect(x: 0, y: 100.0, width: node.frame.width, height: 110.0)
    }
}

extension CategoriesVc: ASCollectionDataSource, ASCollectionDataSourceInterop, ASCollectionViewLayoutInspecting {
    func collectionView(_ collectionView: ASCollectionView, constrainedSizeForNodeAt indexPath: IndexPath) -> ASSizeRange {
        return ASSizeRange(min: CGSize(width: 212.0, height: 75.0), max: CGSize(width: 212.0, height: 75.0))
    }

    func scrollableDirections() -> ASScrollDirection {
        return [.left, .right]
    }


    public func numberOfSections(in collectionNode: ASCollectionNode) -> Int {
        return 1
    }

    public func collectionNode(_ collectionNode: ASCollectionNode, numberOfItemsInSection section: Int) -> Int {
        return cellTypes.count
    }

    func collectionNode(_ collectionNode: ASCollectionNode,
                            nodeBlockForItemAt indexPath: IndexPath) -> ASCellNodeBlock! {
        let optionalCellBlockNode: ASCellNodeBlock? = nil
        return optionalCellBlockNode
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CategoryCollectionViewCell
        let type = cellTypes[indexPath.row]
        cell.setupCell(with: type.title, image: type.image)
        return cell
    }
}

extension CategoriesVc: ManenoBookCollectionNodeDelegate {
    public func collectionNode(_ collectionNode: ASCollectionNode, didSelectItemAt indexPath: IndexPath) {
        collectionNode.deselectItem(at: indexPath, animated: false)
        self.dismiss(animated: true, completion: nil)
    }
}
