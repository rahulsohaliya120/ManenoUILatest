//
//  ControlsTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 11.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import UIKit

class ControlsTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [[BaseTableCellViewModel]]
    var presentVC: ((UIViewController) -> ())?

    
    init(title: String) {
        self.name = title
        let cellVM = SliderTableCellVM()
        let progress1 = ProgressTableCellVM(style: .white)
        let progress2 = ProgressTableCellVM(style: .blue)
        
        let labels = LabelTableCellVM()
        self.cellViewModels = [[cellVM], [progress1, progress2], [labels]]
    }
}

extension ControlsTableViewModel: TableViewModelProtocol {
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
        return 90.0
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
        switch section {
        case 0:
            return "Slider"
            
        case 1:
            return "Progress bar"
            
        case 2:
            return "Labels"
            
        default:
            return nil
        }
    }
    func didSelectItem(at indexPath: IndexPath) { }
}
