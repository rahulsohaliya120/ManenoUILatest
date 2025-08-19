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

class DragonItemModel {
    let state: DragonItemState
    let image: UIImage?
    let xp: Int?
    let qty: Int?
    init(state: DragonItemState, image: UIImage?, xp: Int?, qty: Int?) {
        self.state = state
        self.image = image
        self.xp = xp
        self.qty = qty
    }
}

class DragonItemsVc: ASDKViewController<ASDisplayNode> {
    private lazy var collectionNode: ASCollectionNode = {
        return ASCollectionNode(frame: self.node.bounds, collectionViewLayout: DragonItemsVc.defaultLayouts)
    }()
    
    public static let defaultLayouts: UICollectionViewFlowLayout = {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 0.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0)
        layout.itemSize                = CGSize(width: 104.0, height: 104.0)
        return layout
    }()
    
    let resetButton   = ASButtonNode()
    let animateButton = ASButtonNode()
    let cellTypes = [DragonItemModel(state: .non, image: nil, xp: nil, qty: nil),
                     DragonItemModel(state: .normal, image: UIImage.image(named: "ic_dragon_item"), xp: 0, qty: 0),
                     DragonItemModel(state: .already, image: UIImage.image(named: "ic_dragon_item"), xp: nil, qty: nil),
                     DragonItemModel(state: .normal, image: UIImage.image(named: "ic_dragon_item"), xp: 20, qty: nil),
                     DragonItemModel(state: .quantity, image: UIImage.image(named: "ic_dragon_item"), xp: nil, qty: 3)]
    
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
//        collectionNode.manenoDelegate   = self
        let identifier = String(describing: DragonItemCell.self)
        let bundle = Bundle(for: ManenoUI.self)
        bundle.loadNibNamed(identifier, owner: self, options: nil)
//        collectionNode.view.register(DragonItemCell.self, forCellWithReuseIdentifier: "cell")
        collectionNode.view.register(UINib(nibName: identifier, bundle: bundle), forCellWithReuseIdentifier: "cell")
        collectionNode.layoutInspector = self
        
        node.addSubnode(collectionNode)
        node.backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)
    }
    
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        collectionNode.frame = CGRect(x: 0, y: 100.0, width: node.frame.width, height: 110.0)
    }
}
//4. Lastly, you must implement a method to provide the size for the cell. There are two ways this is done:
//* 4a. UICollectionViewFlowLayout (incl. ASPagerNode). Implement
//collectionNode:constrainedSizeForItemAtIndexPath:.
//* 4b. Custom collection layouts. Set .layoutInspector and have it implement
//collectionView:constrainedSizeForNodeAtIndexPath:.
//*
//* For an example of using this method with all steps above (including a custom layout, 4b.),
//* see the app in examples/CustomCollectionView and enable kShowUICollectionViewCells = YES.
extension DragonItemsVc: ASCollectionDataSource, ASCollectionDataSourceInterop, ASCollectionViewLayoutInspecting {
    func collectionView(_ collectionView: ASCollectionView, constrainedSizeForNodeAt indexPath: IndexPath) -> ASSizeRange {
        return ASSizeRange(min: CGSize(width: 104.0, height: 104.0), max: CGSize(width: 104.0, height: 104.0))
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
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! DragonItemCell
        let type = cellTypes[indexPath.row]
        cell.setup(with: type.state, icon: type.image, qty: type.qty, xp: type.xp, isCompact: UIDevice.isPhone())
        return cell
    }
}

extension DragonItemsVc: ManenoBookCollectionNodeDelegate {
    public func collectionNode(_ collectionNode: ASCollectionNode, didSelectItemAt indexPath: IndexPath) {
        collectionNode.deselectItem(at: indexPath, animated: false)
        self.dismiss(animated: true, completion: nil)
    }
}
