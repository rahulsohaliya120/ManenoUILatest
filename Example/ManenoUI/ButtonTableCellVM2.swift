//
//  ButtonTableCellVM2.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 04.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import ManenoUI
import UIKit
import AsyncDisplayKit

class ButtonTableCellVM2: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { ButtonTableCell2.self }
    let manenoType: UIButton.ManenoStyleType

    init(manenoType: UIButton.ManenoStyleType) {
        self.manenoType = manenoType
    }
}

class ButtonTableCell2: UITableViewCell, BaseCellProtocol {
    @IBOutlet private weak var leftView: UIView!
    
    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    private func setup() {
        guard let vm = viewModel as? ButtonTableCellVM2 else { return }
        _ = leftView.subviews.map({ $0.removeFromSuperview() })
        
        let enabledButton = UIButton.manenoButton(with: vm.manenoType)
        enabledButton.addTarget(self, action: #selector(onLeftBtnTapped(sender:)), for: .touchUpInside)
        leftView.addSubview(enabledButton)

        if enabledButton is BaseShapeButton || enabledButton is RoundedButton {
            enabledButton.pinToCenter()
        } else {
            enabledButton.pinToCenter(needsLayoutSize: false)//(pinToCenter: false)
        }
        
        contentView.backgroundColor = .v2_manenoBackgroundDark
    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        _ = leftView.subviews.map({ $0.removeFromSuperview() })
    }
    
    @objc func onLeftBtnTapped(sender: UIButton){
        sender.isSelected = !sender.isSelected
        print("on btn tapped \(sender.isSelected)")
    }
}

