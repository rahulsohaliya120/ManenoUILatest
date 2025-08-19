//
//  ManenoHeaderBookTableNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 31.07.2020.
//

import Foundation
import AsyncDisplayKit

/**
 Use **ManenoHeaderTableNodeDataSource** instead of **ASTableDataSource** directly
 **/

public protocol ManenoHeaderTableNodeDataSource: ASTableDataSource {
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, titleForHeaderIn section: Int) -> (String?, String?)?
    
    /** will never call if you **titleForHeaderIn** returns not nil value. Nodes conformed to **ManenoDisplayProtocol** will be shown animated **/
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, nodesForHeaderIn section: Int) -> [ASDisplayNode]?
    func manenoTableNode(in tableNode: ManenoHeaderBookTableNode, constrainedSizeForHaedrIn section: Int) -> ASSizeRange

    
    func manenoNumberOfSections(in tableNode: ManenoHeaderBookTableNode) -> Int
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, numberOfItemsInSection section: Int) -> Int
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode
}

public protocol ManenoHeaderTableNodeDelegate: ASTableDelegate {
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, didSelectItemAt indexPath: IndexPath)
}

public class ManenoHeaderBookTableNode: ASTableNode {
    private var didAppearAnimation: ManenoBookCellNodeState = .wait
    private let collectionLayouts: UICollectionViewFlowLayout
    
    public weak var manenoDelegate: ManenoHeaderTableNodeDelegate?
    public weak var manenoDataSource: ManenoHeaderTableNodeDataSource?
    
    public init(style: UITableView.Style, collectionLayouts: UICollectionViewFlowLayout = ManenoBookCollectionNode.defaultLayouts) {
        self.collectionLayouts = collectionLayouts
        super.init(style: style)
        self.dataSource = self
        self.delegate   = self
        self.view.separatorStyle = .none
    }
    
    public func show(animated: Bool) {
        guard didAppearAnimation == .wait else { return }
        DispatchQueue.executeInMainThread {
            self.didAppearAnimation = animated ? .showAnimated : .forceShow
            
            let ordered = self.visibleNodes.sorted { (aCell, bCell) -> Bool in
                guard let aIndex = self.indexPath(for: aCell)?.row,
                    let bIndex = self.indexPath(for: bCell)?.row  else { return false }
                return aIndex < bIndex
            }
            for (index , cellNode) in ordered.enumerated() {
                guard let indexPath = self.indexPath(for: cellNode) else { continue }
                
                if indexPath.row == 0 {
                    guard var manenoHeaderCell = cellNode as? ManenoDisplayProtocol else { return }
                    manenoHeaderCell.didAppearAnimation = self.didAppearAnimation

                    let delay = 0.04 * Double(index)
                    manenoHeaderCell.willDisplay(with: delay)
                } else {
                    guard let manenoBookCell = cellNode as? ManenoCollectionCellNode else { return }
                    let delay = Double(manenoBookCell.collectionNode.visibleNodes.count) * 0.04 * Double(indexPath.section)
                    manenoBookCell.show(animated: animated, initialDelay: max(delay, 0.1))
                }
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

extension ManenoHeaderBookTableNode: ASTableDataSource {
    public func tableNode(_ tableNode: ASTableNode, nodeForRowAt indexPath: IndexPath) -> ASCellNode {
        if indexPath.row == 0 {
            let leftCellInset = (collectionLayouts.itemSize.width - ManenoBookCellNode.Constants.bookSize.width) / 2
            let insets = UIEdgeInsets(top: 0, left: collectionLayouts.sectionInset.left + leftCellInset,
                                             bottom: 0, right: collectionLayouts.sectionInset.right)
            
            if let headerNodes = self.manenoDataSource?.manenoTableNode(in: self, nodesForHeaderIn: indexPath.section) {
                let stackHeaderNode = ManenoHeaderStackCellNode(nodes: headerNodes)
                stackHeaderNode.insets = insets
                return stackHeaderNode
            } else {
                let headerNode = ManenoHeaderTitleCellNode()
                if let (title, count) = self.manenoDataSource?.manenoTableNode(in: self, titleForHeaderIn: indexPath.section) {
                    headerNode.count = count
                    headerNode.title = title
                }
                
                headerNode.insets = insets
                return headerNode
            }
        } else {
            let nodeVM = ManenoCollectionCellNodeVM(section: indexPath.section)
            nodeVM.delegate = self
            let node = ManenoCollectionCellNode(nodeVM, collectionLayouts: collectionLayouts)
            return node
        }
    }
    
    public func numberOfSections(in tableNode: ASTableNode) -> Int {
        return manenoDataSource?.manenoNumberOfSections(in: self) ?? 0
    }
    
    public func tableNode(_ tableNode: ASTableNode, numberOfRowsInSection section: Int) -> Int {
        return 2
    }
}

extension ManenoHeaderBookTableNode: ASTableDelegate {
    public func tableNode(_ tableNode: ASTableNode, constrainedSizeForRowAt indexPath: IndexPath) -> ASSizeRange {
        if indexPath.row == 0 {
            if let size = self.manenoDataSource?.manenoTableNode(in: self, constrainedSizeForHaedrIn: indexPath.section) {
                return size
            } else {
                let size = CGSize(width: tableNode.bounds.width, height: 40.0)
                return ASSizeRange(min: size, max: size)
            }
        } else {
            let size = CGSize(width: tableNode.bounds.width, height: ManenoBookCollectionNode.defaultHeight)
            return ASSizeRange(min: size, max: size)
        }
    }
}

extension ManenoHeaderBookTableNode: ManenoCollectionCellNodeVMDelegate {
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, numberOfItemsInSection section: Int) -> Int {
        return manenoDataSource?.manenoCollectionNode(collectionNode, numberOfItemsInSection: section) ?? 0
    }
    
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
        guard let manenoDataSource = self.manenoDataSource else {
            fatalError("Needs to setup data source")
        }
        return manenoDataSource.manenoCollectionNode(collectionNode, nodeForItemAt: indexPath)
    }
    
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, didSelectItemAt indexPath: IndexPath) {
        manenoDelegate?.manenoCollectionNode(collectionNode, didSelectItemAt: indexPath)
    }
}
