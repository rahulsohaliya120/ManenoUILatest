//
//  TypographyTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 05.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit

class TypographyTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { TypographyTableCell.self }
    let title: String
    let titleStyle: ManenoTextStyle
    
    init(title: String, style: ManenoTextStyle) {
        self.title = title
        self.titleStyle = style
    }
}


class TypographyTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet private weak var tempLabel: UILabel!

    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    private func setup() {
        guard let vm = viewModel as? TypographyTableCellVM else { return }
        
        self.textLabel?.text = vm.title
        self.textLabel?.setupStyle(vm.titleStyle)
    }
}
