//
//  ManenoBookCollectionView.swift
//  ManenoUI
//
//  Created by Evgeniya on 16.07.2020.
//

import Foundation
import AsyncDisplayKit

public protocol ManenoBookCollectionNodeDelegate: ASCollectionDelegate {
}

open class ManenoBookCollectionNode: ASCollectionNode {
    private var didAppearAnimation: ManenoBookCellNodeState = .wait
    
    //setup it instead of delegate
    weak public var manenoDelegate: ManenoBookCollectionNodeDelegate?
    
    public static let defaultHeight: CGFloat = 300.0
    public var animationDelay = 0.04
    
    public static let defaultLayouts: UICollectionViewFlowLayout = {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 300.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: 6.0, bottom: 0, right: 0)
        layout.itemSize                = CGSize(width: 250, height: defaultHeight)
        return layout
    }()
    
    public static let libraryLayouts: CollectionParallaxViewFlowLayout = {
           let layout                     = CollectionParallaxViewFlowLayout()
           layout.scrollDirection         = .horizontal
           layout.minimumInteritemSpacing = 100.0
           layout.sectionInset            = UIEdgeInsets(top: 0, left: 6.0, bottom: 0, right: 0)
           layout.itemSize                = CGSize(width: 200, height: defaultHeight)
           return layout
       }()
    
    public override init(frame: CGRect, collectionViewLayout: UICollectionViewLayout = ManenoBookCollectionNode.defaultLayouts) {
        super.init(frame: frame, collectionViewLayout: collectionViewLayout, layoutFacilitator: nil)
        delegate = self
    }
    
    public func show(animated: Bool, initialDelay: Double = 0.0) {
        guard didAppearAnimation == .wait else { return }
        DispatchQueue.executeInMainThread {
            self.didAppearAnimation = animated ? .showAnimated : .forceShow
            
            let ordered = self.visibleNodes.sorted { (aCell, bCell) -> Bool in
                guard let aIndex = self.indexPath(for: aCell)?.row,
                    let bIndex = self.indexPath(for: bCell)?.row,
                 let aSectionIndex = self.indexPath(for: aCell)?.section,
                 let bSectionIndex = self.indexPath(for: bCell)?.section else { return false }
                return (aIndex + aSectionIndex) < (bIndex + bSectionIndex)
            }
            for (index, cellNode) in ordered.enumerated() {
                guard var manenoBookCell = cellNode as? ManenoDisplayProtocol else { return }
                manenoBookCell.didAppearAnimation = self.didAppearAnimation
                //6
                let delay = self.animationDelay * Double(index) + initialDelay
                print("Index \(index) delay \(delay)")
                manenoBookCell.willDisplay(with: delay)
            }
            self.didAppearAnimation = .forceShow
        }
    }
    
    public func reset() {
        didAppearAnimation = .wait
        DispatchQueue.executeInMainThread {
            self.reloadData()
        }
    }
}

extension ManenoBookCollectionNode: ASCollectionDelegate {
    public func collectionNode(_ collectionNode: ASCollectionNode, willDisplayItemWith node: ASCellNode) {
        guard var manenoBookCell = node as? ManenoDisplayProtocol else { return }
        manenoBookCell.didAppearAnimation = didAppearAnimation
        var delay = 0.0
        if didAppearAnimation == .showAnimated, let index = collectionNode.indexPath(for: node)?.row {
            //6
            delay = self.animationDelay * Double(index)
        }
        manenoBookCell.willDisplay(with: delay)
        manenoDelegate?.collectionNode?(collectionNode, willDisplayItemWith: node)
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, didSelectItemAt indexPath: IndexPath) {
        manenoDelegate?.collectionNode?(collectionNode, didSelectItemAt: indexPath)
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, didDeselectItemAt indexPath: IndexPath) {
        manenoDelegate?.collectionNode?(collectionNode, didDeselectItemAt: indexPath)
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, didHighlightItemAt indexPath: IndexPath) {
        manenoDelegate?.collectionNode?(collectionNode, didHighlightItemAt: indexPath)
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, didEndDisplayingItemWith node: ASCellNode) {
        manenoDelegate?.collectionNode?(collectionNode, didEndDisplayingItemWith: node)
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, didUnhighlightItemAt indexPath: IndexPath) {
        manenoDelegate?.collectionNode?(collectionNode, didUnhighlightItemAt: indexPath)
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        return manenoDelegate?.collectionNode?(collectionNode, shouldSelectItemAt: indexPath) ?? true
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, willBeginBatchFetchWith context: ASBatchContext) {
        manenoDelegate?.collectionNode?(collectionNode, willBeginBatchFetchWith: context)
    }
    
    public func shouldBatchFetch(for collectionNode: ASCollectionNode) -> Bool {
        return manenoDelegate?.shouldBatchFetch?(for: collectionNode) ?? false
    }
}
