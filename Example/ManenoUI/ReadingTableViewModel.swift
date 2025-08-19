//
//  File.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 06.07.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class ReadingTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [[ReadingTableCellVM]]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
    
        let readingVM1 = ReadingTableCellVM(configuration: .custom)
        let readingVM2 = ReadingTableCellVM(configuration: .default)
        let readingVM3 = ReadingTableCellVM(configuration: .clockIndicator)
        self.cellViewModels = [[readingVM1, readingVM2, readingVM3]]

        readingVM1.showUserList = { [weak self](sourceView) in
            self?.presentPopover(from: sourceView)
        }
        
        readingVM2.showUserList = { [weak self](sourceView) in
            self?.presentPopover(from: sourceView)
        }
    }
    
    private func presentPopover(from sourceView: UIView) {
        let vc = NarrationUserListVC()
        vc.modalPresentationStyle = .popover
        vc.preferredContentSize = CGSize(width: 403, height: 303)

        let popoverVC = vc.popoverPresentationController
//        popoverVC?.permittedArrowDirections = .up
        popoverVC?.sourceView = sourceView
        self.presentVC?(vc)
    }
}

extension ReadingTableViewModel: TableViewModelProtocol {
    var isTexture: Bool { false }
    var title: String { return name }
    
    var cellTypes: [UITableViewCell.Type] {
        return cellViewModels.first!.map { $0.cellType }
    }
    
    func numberOfSections() -> Int {
        return 1
    }
    
    func numberOfRows(in section: Int) -> Int {
        return cellViewModels[section].count
    }
    
    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 2 {
            return 150.0
        } else {
            return 120.0
        }
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        false
    }
    
    func viewModel(at indexPath: IndexPath) -> TableViewModelProtocol? {
        return nil
    }
    
    func cellViewModel(at indexPath: IndexPath) -> BaseTableCellViewModel {
        return cellViewModels[indexPath.section][indexPath.row]
    }
    
    func titleForHeader(in section: Int) -> String? {
        return nil
    }
    
    func didSelectItem(at indexPath: IndexPath) { }
}
