//
//  QuizListViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 19.12.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit

class QuizListViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [QuizTableCellVM]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        let quizVM = QuizTableCellVM(arrowDirection: .left, title: "Great!!!", subtitle: "1/3 steps is almost done. You can complete the next now or later.", image: UIImage.Colored.manenoFire, frame: CGRect(origin: .zero, size: CGSize(width: 286.0, height: 167.0)))
        
        self.cellViewModels = [quizVM]
    }
}

extension QuizListViewModel: TableViewModelProtocol {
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
        return 250.0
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
