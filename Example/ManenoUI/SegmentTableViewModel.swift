//
//  SegmentTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 11.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit

class SegmentTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [BaseTableCellViewModel]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        let segmentVM1 = SegmentTableCellVM(items: ["Dragons", "Island", "Filter"], styleType: .clean)
        let segmentVM2 = SegmentTableCellVM(items: ["Dragons", "Island"], styleType: .darkBlue)
        let quizViewVM = ViewTableCellVM()

        self.cellViewModels = [segmentVM1, segmentVM2, quizViewVM]
    }
}

extension SegmentTableViewModel: TableViewModelProtocol {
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
        return 100.0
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
