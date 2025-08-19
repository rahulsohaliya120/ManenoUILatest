//
//  CollectionViewAnimationTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 25.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import UIKit

class CollectionViewAnimationTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [[BaseTableCellViewModel]]
    fileprivate let isTable: Bool
    
    var presentVC: ((UIViewController) -> ())?

    init(title: String, withHeader isTable: Bool) {
        self.name = title
        self.isTable = isTable
        let animation1 = isTable ? TextTableCellVM(title: "Default animation With Header 1") : TextTableCellVM(title: "Default animation Without Header 1")
        
        let animation2 = isTable ? TextTableCellVM(title: "Default animation With Header 2") : TextTableCellVM(title: "Default animation Without Header 2")

        if isTable == false {
            let animation3 = TextTableCellVM(title: "Default animation Without Header 3")
            self.cellViewModels = [[animation1, animation2, animation3]]
        } else {
            self.cellViewModels = [[animation1, animation2]]
        }
    }
}

extension CollectionViewAnimationTableViewModel: TableViewModelProtocol {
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
            let vc = isTable ? BookTableVC1() : BookCollectionVC1()
            presentVC?(vc)
            
        case 1:
            let vc = isTable ? BookTableVC2() : BookCollectionVC2()
            presentVC?(vc)
            
        case 2:
            let vc = BookCollectionVC3()
            presentVC?(vc)
        default: break
        }
    }
}
