//
//  SigninControlsTableCellVM.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 19.12.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit 
import ManenoUI
import AsyncDisplayKit

class SigninControlsTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { SigninControlsTableCell.self }
    let type: UIView.Type
    let size: CGSize
    
    init(_ type: UIView.Type, size: CGSize) {
        self.size = size
        self.type = type
    }
}

class SigninControlsTableCell: UITableViewCell, BaseCellProtocol {
    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
    }
    
    private func setup() {
        backgroundColor = .v2_manenoGreyDark
        guard let vm = viewModel as? SigninControlsTableCellVM else { return }
        let view = vm.type.init(frame: CGRect(origin: .zero, size: vm.size))
        view.frame = CGRect(origin: .zero, size: vm.size)
        
        contentView.addSubview(view)
        view.pinToCenter(needsLayoutSize: true)
        
        if let unlockView = view as? UnlockButton {
            unlockView.addTarget(self, action: #selector(viewDidUnlock))
        }
    }
    
    @objc private func viewDidUnlock() {
        print("view did unlock")
    }
}

