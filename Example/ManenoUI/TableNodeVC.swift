//
//  TableNodeVC.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 09.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import AsyncDisplayKit
import ManenoUI

class TableNodeVC: ASDKViewController<ASDisplayNode> {
    private var tableNode: ASTableNode {
        return node as! ASTableNode
    }
    var viewModel: TableViewModelProtocol!
    
    public override init() {
        let tableNode = ASTableNode()
        super.init(node: tableNode)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)
        viewModel.presentVC = { [weak self] vc in
            self?.navigationController?.pushViewController(vc, animated: true)
        }

        setupTableView()
        setupUI()
    }
    
    private func setupUI() {
        title = viewModel.title
        self.navigationController?.navigationBar.titleTextAttributes =
            [NSAttributedString.Key.foregroundColor: UIColor.black,
             NSAttributedString.Key.font: UIFont.manenoBaloonRegularFont(of: 16.0)!]
    }
    
    private func setupTableView() {
        node.addSubnode(tableNode)
        self.tableNode.delegate = self
        self.tableNode.dataSource = self
    }
}

extension TableNodeVC: ASTableDelegate {
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return viewModel.titleForHeader(in: section)
    }

    func numberOfSections(in tableNode: ASTableNode) -> Int {
        viewModel.numberOfSections()
    }
    
    func tableNode(_ tableNode: ASTableNode, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfRows(in: section)
    }

    func tableNode(_ tableNode: ASTableNode, constrainedSizeForRowAt indexPath: IndexPath) -> ASSizeRange {
        let height = viewModel.heightForRow(at: indexPath)
        let width = tableNode.bounds.width
        let cellSize = CGSize(width: width, height: height)
        return ASSizeRange(min: cellSize, max: cellSize)
    }

    func tableNode(_ tableNode: ASTableNode, nodeForRowAt indexPath: IndexPath) -> ASCellNode {
        let cellViewModel = self.viewModel.cellViewModel(at: indexPath)
        guard let type = cellViewModel.nodeType else { return ASCellNode() }
        let cell = type.init()
        if let cellWithVM = cell as? BaseCellProtocol {
            cellWithVM.viewModel = cellViewModel
        }
        return cell
    }
}

extension TableNodeVC: ASTableDataSource {
    func tableNode(_ tableNode: ASTableNode, didSelectRowAt indexPath: IndexPath) {
        tableNode.deselectRow(at: indexPath, animated: true)
        if let nextViewModel = self.viewModel.viewModel(at: indexPath) {
            let vc = TableVC.tableVC()
            vc.viewModel = nextViewModel
            navigationController?.pushViewController(vc, animated: true)
        } else {
            self.viewModel.didSelectItem(at: indexPath)
        }
    }
    
    func tableNode(_ tableNode: ASTableNode, shouldHighlightRowAt indexPath: IndexPath) -> Bool {
        return self.viewModel.shouldHighlightRow(at: indexPath)
    }
}
