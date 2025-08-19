//
//  DragonItemsViewModel.swift
//  ManenoUI_Example
//
//  Created by Yura Zabolotin on 17.08.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI


class OtherElementsViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [BaseTableCellViewModel]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        self.cellViewModels = [
            TextTableCellVM(title: "Dragon items"),
            TextTableCellVM(title: "Dragon shop items"),
            TextTableCellVM(title: "Level progress"),
            TextTableCellVM(title: "Dragon selection"),
            TextTableCellVM(title: "Signup categories")
        ]
    }
}

extension OtherElementsViewModel: TableViewModelProtocol {
    var isTexture: Bool { false }
    var title: String { return name }
    
    var cellTypes: [UITableViewCell.Type] {
        return cellViewModels.map { $0.cellType }
    }
    
    func numberOfSections() -> Int {
        return 1
    }
    
    func numberOfRows(in section: Int) -> Int {
        return cellViewModels.count
    }
    
    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        return 40.0
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        return true
    }
    
    func viewModel(at indexPath: IndexPath) -> TableViewModelProtocol? {
        return nil
    }
    
    func cellViewModel(at indexPath: IndexPath) -> BaseTableCellViewModel {
        return cellViewModels[indexPath.row]
    }
    
    func titleForHeader(in section: Int) -> String? {
        return nil
    }
    
    func didSelectItem(at indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            let vc = DragonItemsVc()
            presentVC?(vc)
        case 1:
            let vc = DragonShopItemsVc()
            presentVC?(vc)
        case 2:
            let vc = ProgressVc()
            presentVC?(vc)
        case 3:
            let vc = DragonSelectionVC()
            presentVC?(vc)
        case 4:
            let vc = CategoriesVc()
            presentVC?(vc)
        default:
            break
        }
    }
}
