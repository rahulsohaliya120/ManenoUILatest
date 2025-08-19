//
//  TableProtocols.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 26.06.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import UIKit
import AsyncDisplayKit

protocol BaseTableCellViewModel: class {
    var cellType: UITableViewCell.Type { get }
    var nodeType: ASCellNode.Type? { get }
}

//class BaseTableCell: UITableViewCell, BaseCell {
////    var viewModel: BaseTableCellViewModel?
//}

protocol BaseCellProtocol: class {
    var viewModel: BaseTableCellViewModel? { get set }
}

protocol TableViewModelProtocol {
    var title: String { get }
    var cellTypes: [UITableViewCell.Type] { get }
    var isTexture: Bool { get }
    
    var presentVC: ((UIViewController) -> ())? { get set }
//    var presentPopupVC: ((UIViewController) -> ())? { get set }
    
    func numberOfSections() -> Int
    func numberOfRows(in section: Int) -> Int
    func heightForRow(at indexPath: IndexPath) -> CGFloat
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool
    func viewModel(at indexPath: IndexPath) -> TableViewModelProtocol?
    func cellViewModel(at indexPath: IndexPath) -> BaseTableCellViewModel
    func titleForHeader(in section: Int) -> String?
    func didSelectItem(at indexPath: IndexPath)
}

