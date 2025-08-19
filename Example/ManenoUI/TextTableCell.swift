//
//  TextTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 26.06.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit

class TextTableCellVM: BaseTableCellViewModel {
    var cellType: UITableViewCell.Type { TextTableCell.self }
    var nodeType: ASCellNode.Type? 
    let title: String
    
    init(title: String) {
        self.title = title
    }
}

class TextTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet private weak var titleLabel: UILabel!
    
    var viewModel: BaseTableCellViewModel? {
        didSet {
            guard let vm = viewModel as? TextTableCellVM else { return }
            self.titleLabel.text = vm.title
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.titleLabel.font = .manenoBaloonRegularFont(of: 16.0)
    }
}
