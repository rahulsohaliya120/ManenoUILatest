//
//  TypographyTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 05.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class TypographyTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [[TypographyTableCellVM]]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        
        var balooSection = [TypographyTableCellVM]()
        balooSection.append(TypographyTableCellVM(title: "Heading 1", style: .heading1))
        balooSection.append(TypographyTableCellVM(title: "Heading 2", style: .heading2))
        balooSection.append(TypographyTableCellVM(title: "Heading 3", style: .heading3))
        balooSection.append(TypographyTableCellVM(title: "Heading 4", style: .heading4))
        balooSection.append(TypographyTableCellVM(title: "Heading 5", style: .heading5))
        balooSection.append(TypographyTableCellVM(title: "Heading 6", style: .heading6))
        
        self.cellViewModels = [balooSection]
    }
}

extension TypographyTableViewModel: TableViewModelProtocol {
    var isTexture: Bool { false }
    var title: String { return name }
    
    var cellTypes: [UITableViewCell.Type] {
        return cellViewModels.first!.map { $0.cellType }
    }
    
    func numberOfSections() -> Int {
        return cellViewModels.count
    }
    
    func numberOfRows(in section: Int) -> Int {
        return cellViewModels[section].count
    }
    
    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        let font = cellViewModels[indexPath.section][indexPath.row].titleStyle.font
        return font.lineHeight + 30.0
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
            return "Baloo Regular"
            
        case 1:
            return "Montserrat"
            
        case 2:
            return "Schoolbell"
            
        default:
            return nil
        }
    }
    func didSelectItem(at indexPath: IndexPath) { }
}
