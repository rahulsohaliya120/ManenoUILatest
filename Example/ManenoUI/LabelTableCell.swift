//
//  LabelTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 16.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit

class LabelTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { LabelTableCell.self }
}

class LabelTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet fileprivate weak var bgView: UIView!
    @IBOutlet fileprivate weak var topStackView: UIStackView!
    @IBOutlet fileprivate weak var bottomStackView: UIStackView!

    private let closeImageHeight: CGFloat = 20.0
    var viewModel: BaseTableCellViewModel?

    override func awakeFromNib() {
        super.awakeFromNib()
        
        let levelLabel_1 = CounterView()
        levelLabel_1.text  = "LEVEL "
        levelLabel_1.count = "1"
        levelLabel_1.countStyle = ManenoTextStyle.Level.funchsiaPink.style()
        bottomStackView.addArrangedSubview(levelLabel_1)
        
        let levelLabel_2   = CounterView()
        levelLabel_2.text  = "LEVEL "
        levelLabel_2.count = "2"
        levelLabel_2.countStyle = ManenoTextStyle.Level.saffron.style()
        bottomStackView.addArrangedSubview(levelLabel_2)
        
        let levelLabel_3   = CounterView()
        levelLabel_3.text  = "LEVEL "
        levelLabel_3.count = "30"
        levelLabel_3.countStyle = ManenoTextStyle.Level.dodgerBlue.style()
        bottomStackView.addArrangedSubview(levelLabel_3)
        
        let levelLabel_4   = CounterView()
        levelLabel_4.text  = "LEVEL "
        levelLabel_4.count = "200"
        levelLabel_4.countStyle = ManenoTextStyle.Level.easternBlue.style()
        bottomStackView.addArrangedSubview(levelLabel_4)
        
        let levelLabel_5 = DisabledCounterView()
        topStackView.addArrangedSubview(levelLabel_5)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
    }
}
