//
//  SegmentTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 11.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit

class SegmentTableCellVM: BaseTableCellViewModel {
    var cellType: UITableViewCell.Type { SegmentTableCell.self }
    var nodeType: ASCellNode.Type?
    let items: [String]
    let styleType: SegmentedControlType
    
    init(items: [String], styleType: SegmentedControlType) {
        self.items = items
        self.styleType = styleType
    }
}

class SegmentTableCell: UITableViewCell, BaseCellProtocol {
    var viewModel: BaseTableCellViewModel? {
        didSet {
            guard let vm = viewModel as? SegmentTableCellVM else { return }
            
            contentView.subviews.forEach({ $0.removeFromSuperview() })
            let segmentControl = ManenoSegmentedControl(items: vm.items)
            segmentControl.type = vm.styleType
            segmentControl.selectedSegmentIndex = 1
            segmentControl.addTarget(self, action: #selector(tapped(_:)), for: .valueChanged)
            contentView.addSubview(segmentControl)
            segmentControl.pinToCenter(needsLayoutSize: false)

            contentView.backgroundColor = vm.styleType == .clean ? .v2_manenoBlueDark : .white
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func prepareForReuse() {
        contentView.subviews.forEach({ $0.removeFromSuperview() })
        super.prepareForReuse()
    }
    
    @objc func tapped(_ sender: ManenoSegmentedControl){
        print(sender.selectedSegmentIndex)
    }
}
