//
//  HomeTableVM.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 26.06.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import UIKit

class HomeTableVM {
    var presentVC: ((UIViewController) -> ())?

    fileprivate let cellViewModels = [TextTableCellVM(title: "Buttons"),//0
                                      TextTableCellVM(title: "Colors"),//1
                                      TextTableCellVM(title: "Typography"),//2
                                      TextTableCellVM(title: "Controls"),//3
                                      TextTableCellVM(title: "CollectionView animation"),//4
                                      TextTableCellVM(title: "TableView animation"),//5
                                      TextTableCellVM(title: "Typography v2"),//6
                                      TextTableCellVM(title: "Colors v2"),//7
                                      TextTableCellVM(title: "Buttons v2"),//8
                                      TextTableCellVM(title: "Colored buttons"),//9
                                      TextTableCellVM(title: "Colored icons"),//10
                                      TextTableCellVM(title: "Dashboard icons"),//11
                                      TextTableCellVM(title: "Fills icons"),//12
                                      TextTableCellVM(title: "Hover icons"),//13
                                      TextTableCellVM(title: "Categories"),//14
                                      TextTableCellVM(title: "Segment control"),//15
                                      TextTableCellVM(title: "Tab bar"),//16
                                      TextTableCellVM(title: "Tab bar control"),//17
                                      TextTableCellVM(title: "TextField"),//18
                                      TextTableCellVM(title: "Other elements 1"),//19
                                      TextTableCellVM(title: "Popups"),//20
                                      TextTableCellVM(title: "Quiz item view"),//21
                                      TextTableCellVM(title: "Sign up flow"),//22
                                      TextTableCellVM(title: "Create custom plan"), //23
                                      TextTableCellVM(title: "Collection Node Details") //24
    ]
}

extension HomeTableVM: TableViewModelProtocol {
    var isTexture: Bool { false }
    var title: String { return "ManenoUI" }
    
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
        true
    }
    
    func viewModel(at indexPath: IndexPath) -> TableViewModelProtocol? {
        let cellVM = cellViewModels[indexPath.row]

        switch indexPath.row {
        case 0:
            return ButtonsTableViewModel(title: cellVM.title)
            
        case 1:
            return ColorsTableViewModel(title: cellVM.title)
            
        case 2:
            return TypographyTableViewModel(title: cellVM.title)
            
        case 3:
            return ControlsTableViewModel(title: cellVM.title)
            
        case 4:
            return CollectionViewAnimationTableViewModel(title: cellVM.title, withHeader: false)
        
        case 5:
            return CollectionViewAnimationTableViewModel(title: cellVM.title, withHeader: true)
            
        case 6:
            return TypographyTableViewModel2(title: cellVM.title)
            
        case 7:
            return ColorsTableViewModel2(title: cellVM.title)
            
        case 8:
            return ButtonsTableViewModel2(title: cellVM.title, type: .common)
            
        case 9:
            return ButtonsTableViewModel2(title: cellVM.title, type: .colored)
            
        case 10:
            return ImagesTableViewModel(title: cellVM.title, type: .colored)
            
        case 11:
            return ImagesTableViewModel(title: cellVM.title, type: .dashboard)
            
        case 12:
            return ImagesTableViewModel(title: cellVM.title, type: .fill)
            
        case 13:
            return ImagesTableViewModel(title: cellVM.title, type: .hover)
            
        case 14:
            return CategoryTableViewModel(title: cellVM.title)
            
        case 15:
            return SegmentTableViewModel(title: cellVM.title)
            
        case 16:
            return TabBarViewModel(title: cellVM.title)
            
        case 17:
            return ReadingTableViewModel(title: cellVM.title)
            
        case 18:
            return TextFieldsViewModel(title: cellVM.title)
            
        case 19:
            return OtherElementsViewModel(title: cellVM.title)
            
        case 20:
            return PopupListViewModel(title: cellVM.title)
            
        case 21:
            return QuizListViewModel(title: cellVM.title)
            
        case 22:
            return SigninControlsListViewModel(title: cellVM.title)
            
        case 23:
            return CreateCustomPlanVM(title: cellVM.title)
        case 24:
            return LibraryDetailsCollectionViewTableViewModel(title: cellVM.title)

        default:
            return nil
        }
    }
    
    func cellViewModel(at indexPath: IndexPath) -> BaseTableCellViewModel {
        return cellViewModels[indexPath.row]
    }
    
    func titleForHeader(in section: Int) -> String? {
        return nil
    }
    
    func didSelectItem(at indexPath: IndexPath) { }
}
