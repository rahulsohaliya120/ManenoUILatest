//
//  DragonShopItemsVc.swift
//  ManenoUI_Example
//
//  Created by tvision251 on 12.03.22.
//  Copyright © 2022 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

class DragonShopItemModel {
    public var state: DragonShopItemState
    public var name: String
    public var type: String
    public var icon: UIImage
    public var xp: Int
    public var priceCoins: Int
    
    init(
        state: DragonShopItemState,
        name: String,
        type: String,
        icon: UIImage,
        xp: Int,
        priceCoins: Int
    ) {
        self.state = state
        self.name = name
        self.type = type
        self.icon = icon
        self.xp = xp
        self.priceCoins = priceCoins
    }
}

class DragonShopItemsVc: ASDKViewController<ASDisplayNode> {
    private lazy var collectionNode: ASCollectionNode = {
        return ASCollectionNode(frame: self.node.bounds, collectionViewLayout: DragonShopItemsVc.defaultLayouts)
    }()
    
    public static let defaultLayouts: UICollectionViewFlowLayout = {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 0.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0)
        layout.itemSize                = CGSize(width: 240.0, height: 240.0)
        return layout
    }()
    
    let resetButton   = ASButtonNode()
    let animateButton = ASButtonNode()
    
    let cellTypes = [
        DragonShopItemModel(state: .non, name: "Apple", type: "Common", icon: UIImage(named: "apple_red")!, xp: 1, priceCoins: 5),
        DragonShopItemModel(state: .normal, name: "Apple", type: "Common", icon: UIImage(named: "apple_red")!, xp: 5, priceCoins: 5),
        DragonShopItemModel(state: .equipPoints, name: "Apple", type: "Common", icon: UIImage(named: "apple_red")!, xp: 5, priceCoins: 5),
        DragonShopItemModel(state: .purchased, name: "Apple", type: "Common", icon: UIImage(named: "apple_red")!, xp: 5, priceCoins: 5),]
    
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
        let identifier = String(describing: DragonShopItemCell.self)
        let bundle = Bundle(for: ManenoUI.self)
        bundle.loadNibNamed(identifier, owner: self, options: nil)
        collectionNode.view.register(UINib(nibName: identifier, bundle: bundle), forCellWithReuseIdentifier: "DragonShopItemCell")
        collectionNode.layoutInspector = self
        
        node.addSubnode(collectionNode)
        node.backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)
    }
    
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        collectionNode.frame = CGRect(x: 0, y: 100.0, width: node.frame.width, height: 240)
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
extension DragonShopItemsVc: ASCollectionDataSource, ASCollectionDataSourceInterop, ASCollectionViewLayoutInspecting {
    func collectionView(_ collectionView: ASCollectionView, constrainedSizeForNodeAt indexPath: IndexPath) -> ASSizeRange {
        return ASSizeRange(min: CGSize(width: 240, height: 240), max: CGSize(width: 240, height: 240))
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
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DragonShopItemCell", for: indexPath) as! DragonShopItemCell
        let type = cellTypes[indexPath.row]
        cell.setup(with: type.state, name: type.name, type: type.type, qty: type.priceCoins, xp: type.xp, style: .normal)
        cell.itemImageView.image = type.icon
        return cell
    }
}

extension DragonShopItemsVc: ManenoBookCollectionNodeDelegate {
    public func collectionNode(_ collectionNode: ASCollectionNode, didSelectItemAt indexPath: IndexPath) {
        collectionNode.deselectItem(at: indexPath, animated: false)
        self.dismiss(animated: true, completion: nil)
    }
}
