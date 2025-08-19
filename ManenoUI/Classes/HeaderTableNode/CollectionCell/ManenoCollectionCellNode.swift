//
//  ManenoCollectionCellNode.swift
//  ManenoUI
//
//  Created by Evgeniya on 31.07.2020.
//

import Foundation
import AsyncDisplayKit

public class ManenoCollectionCellNode: ASCellNode {
    private(set) var collectionNode: ManenoBookCollectionNode!
    private let viewModel: ManenoCollectionCellNodeVM
    
    init(_ viewModel: ManenoCollectionCellNodeVM, collectionLayouts: UICollectionViewFlowLayout) {
        self.viewModel = viewModel
        super.init()
        self.collectionNode = ManenoBookCollectionNode(frame: self.frame, collectionViewLayout: collectionLayouts)
        self.viewModel.reloadCell = { [weak self] in
            self?.updateInfo()
        }
        collectionNode.backgroundColor = .clear
        collectionNode.dataSource      = self
        collectionNode.manenoDelegate  = self
        addSubnode(collectionNode)
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        collectionNode.style.preferredSize = constrainedSize.max
        return ASWrapperLayoutSpec(layoutElement: collectionNode)
    }
    
    private func updateInfo() {
        collectionNode.reloadData()
    }
    
    func show(animated: Bool, initialDelay: Double = 0.0) {
        collectionNode.show(animated: animated, initialDelay: initialDelay)
    }
}

extension ManenoCollectionCellNode: ASCollectionDataSource {
    public func numberOfSections(in collectionNode: ASCollectionNode) -> Int {
        return 1
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, numberOfItemsInSection section: Int) -> Int {
        return viewModel.numberOfItemsInSection(self, section: section)
    }
    
    public func collectionNode(_ collectionNode: ASCollectionNode, nodeForItemAt indexPath: IndexPath) -> ASCellNode {
        return viewModel.collectionNode(self, nodeForItemAt: indexPath)
    }
}

extension ManenoCollectionCellNode: ManenoBookCollectionNodeDelegate {
    public func collectionNode(_ collectionNode: ASCollectionNode, didSelectItemAt indexPath: IndexPath) {
        collectionNode.deselectItem(at: indexPath, animated: true)
        viewModel.collectionNode(self, didSelectItemAt: indexPath)
    }
}
