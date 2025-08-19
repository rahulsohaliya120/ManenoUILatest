//
//  LibraryDetailsCollectionViewTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Krystyna Afanasieva on 08.03.2023.
//  Copyright © 2023 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI

class LibraryDetailsCollectionViewTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [[BaseTableCellViewModel]]
    
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        let example1 = TextTableCellVM(title: "Collection with ManenoLibraryCellNode")
        let example2 = TextTableCellVM(title: "Collection with LibraryHeader")
        self.cellViewModels = [[example1, example2]]
    }
}

extension LibraryDetailsCollectionViewTableViewModel: TableViewModelProtocol {
    var isTexture: Bool { false }
    var title: String { return name }
    
    var cellTypes: [UITableViewCell.Type] {
        var temp = [UITableViewCell.Type]()
        _ = cellViewModels.compactMap({ $0.compactMap({ temp.append( $0.cellType) }) })
        return temp
    }
    
    func numberOfSections() -> Int {
        return cellViewModels.count
    }
    
    func numberOfRows(in section: Int) -> Int {
        return cellViewModels[section].count
    }
    
    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        return 40.0
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        true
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
    
    func didSelectItem(at indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            let vc = BookCollectionVC4()
            presentVC?(vc)
        case 1:
            let vc = LibraryWithHeader()
            presentVC?(vc)
        default: break
        }
    }
}
