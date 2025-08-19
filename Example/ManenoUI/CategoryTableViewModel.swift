//
//  CategoryTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 09.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class CategoryTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [BaseTableCellViewModel]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        let categoriesVM1 = CategoryTableCellVM(maskType: .categories1, text: "Adventures", size: .small)
        let categoriesVM2 = CategoryTableCellVM(maskType: .categories2, text: "Animals", size: .large)
        let categoriesVM3 = CategoryTableCellVM(maskType: .categories3, text: "Mystery &\nDetective", size: .none)
        
        let filterButton = FilterButtonCellVM()
        
        self.cellViewModels = [categoriesVM1, categoriesVM2, categoriesVM3, filterButton]
    }
}

extension CategoryTableViewModel: TableViewModelProtocol {
    var isTexture: Bool { true }
    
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
        if indexPath.row == 3 {
            return 400.0
        } else {
            return 200.0
        }
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        false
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
    func didSelectItem(at indexPath: IndexPath) { }
}
