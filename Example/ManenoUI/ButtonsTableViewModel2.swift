//
//  ButtonsTableViewModel2.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 26.05.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class ButtonsTableViewModel2 {
    fileprivate let name: String
    fileprivate let cellViewModels: [BaseTableCellViewModel]
    var presentVC: ((UIViewController) -> ())?

    enum ButtonType {
        case common
        case colored
    }
    
    init(title: String, type: ButtonType) {
        self.name = title
        
        switch type {
        case .common:
            let primary1VM = ButtonTableCellVM(title: "Follow collection", type: PrimaryButtonSmall.self, size: CGSize(width: 226.0, height: 59.0), configuration: .v2_default)
            let primary2VM = ButtonTableCellVM(title: "Sign up with Parent", type: PrimaryButtonBig.self,
                                               size: CGSize(width: 416, height: 66.0), configuration: .v2_default)
            primary2VM.image = UIImage.image(named: "manenoUI_button_default_icon")
            let primary3VM = ButtonTableCellVM(title: "Subscribe for free now", type: PrimaryButtonBig.self, size: CGSize(width: 416, height: 66.0), configuration: .v2_default)

            let grey1VM = ButtonTableCellVM(title: "Go back", type: PrimaryButtonSmall.self, size: CGSize(width: 230.0, height: 63.0), configuration: .v2_grey)

            let grey2VM = ButtonTableCellVM(title: "Sign up with School", type: PrimaryButtonBig.self, size: CGSize(width: 415.0, height: 69.0), configuration: .v2_grey)
            grey2VM.image = UIImage.image(named: "manenoUI_button_school")

            let grey3VM = ButtonTableCellVM(title: "Disable", type: PrimaryButtonSmall.self, size: CGSize(width: 122.0, height: 49.0), configuration: .v2_grey)

            let outline1VM = ButtonTableCellVM(title: "Follow +", type: PrimaryButtonSmall.self, size: CGSize(width: 122.0, height: 36.0), configuration: .v2_outline)
            let backVM     = ButtonTableCellVM2(manenoType: .back)
            let muteVM     = ButtonTableCellVM2(manenoType: .mute)
            let outlineVM  = ButtonTableCellVM2(manenoType: .outline)
            let dropdownVM = ButtonTableCellVM2(manenoType: .dropdown)
            
            let seeAllVM   = ButtonTableCellVM2(manenoType: .seeAll)
            let clearAllVM = ButtonTableCellVM2(manenoType: .clearAll)
            let howToVM    = ButtonTableCellVM2(manenoType: .howTo)

            self.cellViewModels = [primary1VM, primary2VM, primary3VM, grey1VM, grey2VM, grey3VM, outline1VM, backVM,
                                   muteVM, dropdownVM, outlineVM, howToVM, clearAllVM, seeAllVM]

        case .colored:
                    
            let acceptVM     = ButtonTableCellVM2(manenoType: .acceptCall)
            let addVM        = ButtonTableCellVM2(manenoType: .add)
            let declineVM    = ButtonTableCellVM2(manenoType: .declineCall)
            let closeVM      = ButtonTableCellVM2(manenoType: .close)
            let closeWhiteVM = ButtonTableCellVM2(manenoType: .closeWhite)
            let questionVM   = ButtonTableCellVM2(manenoType: .question)
            let checkmarkVM  = ButtonTableCellVM2(manenoType: .check)
            let mute2VM      = ButtonTableCellVM2(manenoType: .circleMute)
            let numberVM     = ButtonTableCellVM2(manenoType: .number)
            let heartVM      = ButtonTableCellVM2(manenoType: .heart)
            let play1VM      = ButtonTableCellVM2(manenoType: .darkPlay)
            let play2VM      = ButtonTableCellVM2(manenoType: .lightPlay)
            let swipeVM      = ButtonTableCellVM2(manenoType: .swipeNext)
            let editVM      = ButtonTableCellVM2(manenoType: .edit)
            let editGrayVM  = ButtonTableCellVM2(manenoType: .edit)
            
            let shopVM = ButtonTableCellVM2(manenoType: .shop(title: "Shop"))
            let bagVM = ButtonTableCellVM2(manenoType: .bag(title: "Bag"))

            self.cellViewModels = [acceptVM, addVM, declineVM, closeVM, closeWhiteVM, questionVM, checkmarkVM, mute2VM, numberVM, heartVM, play1VM,  play2VM, swipeVM, editVM, editGrayVM, shopVM, bagVM]
        }

    }
}

extension ButtonsTableViewModel2: TableViewModelProtocol {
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
        if let buttonVM = cellViewModels[indexPath.row] as? ButtonTableCellVM {
            return buttonVM.size.height + 60.0
        } else {
            return 150.0
        }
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
