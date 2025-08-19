//
//  CreateCustomPlanVC.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 23.12.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI

class CreateCustomPlanVM {
    fileprivate let name: String
    fileprivate let cellViewModels: [CustomPlanCellVM]
    var presentVC: ((UIViewController) -> ())?
    
    init(title: String) {
        self.name = title
        let mondayVM = CustomPlanCellVM(title: "Monday", isSelected: false, viewSize: CGSize(width: 579.0, height: 68.0))
        let tuesdayVM = CustomPlanCellVM(title: "Tuesday", isSelected: false, viewSize: CGSize(width: 579.0, height: 68.0))
        let wednesdayVM = CustomPlanCellVM(title: "Wednesday", isSelected: false, viewSize: CGSize(width: 579.0, height: 68.0))
        let thursdayVM = CustomPlanCellVM(title: "Thursday", isSelected: false, viewSize: CGSize(width: 579.0, height: 68.0))
        let fridayVM = CustomPlanCellVM(title: "Friday", isSelected: false, viewSize: CGSize(width: 579.0, height: 68.0))
        let saturdayVM = CustomPlanCellVM(title: "Saturday", isSelected: false, viewSize: CGSize(width: 579.0, height: 68.0))
        let sundayVM = CustomPlanCellVM(title: "Sunday", isSelected: false, viewSize: CGSize(width: 579.0, height: 68.0))

        self.cellViewModels = [mondayVM, tuesdayVM, wednesdayVM, thursdayVM, fridayVM, saturdayVM, sundayVM]
    }
}

extension CreateCustomPlanVM: TableViewModelProtocol {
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
        return 88.0
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        return false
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
    }
}
