//
//  CustomPlanCellVM.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 23.12.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit

class CustomPlanCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { CustomPlanCell.self }
    let title: String
    let isSelected: Bool
    let size: CGSize
    
    init(title: String, isSelected: Bool, viewSize: CGSize) {
        self.title  = title
        self.isSelected = isSelected
        self.size = viewSize
    }
}

class CustomPlanCell: UITableViewCell, BaseCellProtocol {
    private let view = CustomPlanView(frame: CGRect(origin: .zero,
                                                    size: CGSize(width: 580, height: 64)))
    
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
        guard let vm = viewModel as? CustomPlanCellVM else { return }
        view.frame = CGRect(origin: .zero, size: vm.size)
        view.title = vm.title

        contentView.addSubview(view)
        view.pinToCenter(needsLayoutSize: true)
    }
}
