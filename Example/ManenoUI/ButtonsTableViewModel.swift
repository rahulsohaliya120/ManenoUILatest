//
//  ButtonsTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 26.06.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class ButtonsTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [ButtonTableCellVM]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        
        let primary1VM = ButtonTableCellVM(title: "Primary", type: PrimaryButton1.self, size: CGSize(width: 201.0, height: 67.0))
        let primary2VM = ButtonTableCellVM(title: "Primary", type: PrimaryButton2.self, size: CGSize(width: 198, height: 60.0))
        let libraryVM = ButtonTableCellVM(title: "<  Library", type: PrimaryButton2.self, size: CGSize(width: 119, height: 42.0), configuration: .default)
        let addNewVM = ButtonTableCellVM(title: "+ Add new", type: PrimaryButton2.self, size: CGSize(width: 119, height: 42.0), configuration: .yellow)

        
        let configuration1 = BaseShapeButtonConfiguration(gradientDirection: .topLeftToBottomRight,
                                                          gradientColors: UIColor.manenoPinkGradientColors,
                                                          preferredFont: UIFont.manenoButton1())
        let circleVM1 = ButtonTableCellVM(title: "<", type: CircleButton.self, size: UIButton.defaultIconSize, configuration: configuration1)
        let circleVM2 = ButtonTableCellVM(title: ">", type: CircleButton.self, size: UIButton.defaultIconSize, configuration: configuration1)
        
        let balloonVM = ButtonTableCellVM(title: "<  Library", type: BalloonButton.self, size: CGSize(width: 119, height: 42.0), configuration: .blurred)
        let menuVM = ButtonTableCellVM(title: "", type: MenuButton.self, size: UIButton.defaultIconSize, configuration: .yellow)

        self.cellViewModels = [primary1VM, primary2VM, libraryVM, addNewVM, circleVM1, circleVM2, balloonVM, menuVM]
    }
}

extension ButtonsTableViewModel: TableViewModelProtocol {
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
        return cellViewModels[indexPath.row].size.height + 60.0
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
