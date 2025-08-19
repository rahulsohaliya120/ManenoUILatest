//
//  ManenoCollectionCellNodeVM.swift
//  ManenoUI
//
//  Created by Evgeniya on 31.07.2020.
//

import Foundation
import AsyncDisplayKit

protocol ManenoCollectionCellNodeVMDelegate: AnyObject {
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, numberOfItemsInSection section: Int) -> Int
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode
    func manenoCollectionNode(_ collectionNode: ManenoCollectionCellNode, didSelectItemAt indexPath: IndexPath)
}

public class ManenoCollectionCellNodeVM {
    let section: Int
    var allowsSelection: Bool {
        didSet {
            guard oldValue != allowsSelection else { return }
            reloadCell?()
        }
    }
    
    var reloadCell: (() -> ())?
    weak var delegate: ManenoCollectionCellNodeVMDelegate?
    
    init(section: Int) {
        self.section = section
        allowsSelection = false
    }
    
    func numberOfItemsInSection(_ collectionNode: ManenoCollectionCellNode, section: Int) -> Int {
        return delegate?.manenoCollectionNode(collectionNode, numberOfItemsInSection: self.section) ?? 0
    }
    
    func collectionNode(_ collectionNode: ManenoCollectionCellNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
        guard let delegate = self.delegate else {
            fatalError("Needs to setup data source")
        }
        return delegate.manenoCollectionNode(collectionNode, nodeForItemAt: correctedIndexPath(indexPath))
    }
    
    func collectionNode(_ collectionNode: ManenoCollectionCellNode, didSelectItemAt indexPath: IndexPath) {
        delegate?.manenoCollectionNode(collectionNode, didSelectItemAt: correctedIndexPath(indexPath))
    }
    
    private func correctedIndexPath(_ oldIndexPath: IndexPath) -> IndexPath {
        return IndexPath(row: oldIndexPath.row, section: self.section)
    }
}
