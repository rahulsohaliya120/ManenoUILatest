//
//  ColorTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 02.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//


import UIKit
import ManenoUI
import AsyncDisplayKit

class ColorTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { ColorTableCell.self }
    let leftColorData: (String, [UIColor])
    let rightColorData: (String, [UIColor])?
    
    init(leftColorData: (String, [UIColor]), rightColorData: (String, [UIColor])?) {
        self.leftColorData  = leftColorData
        self.rightColorData = rightColorData
    }
}

class ColorTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet private weak var leftTitleLabel: UILabel!
    @IBOutlet private weak var leftColorView: ManenoGradientView!
    
    @IBOutlet private weak var rightTitleLabel: UILabel!
    @IBOutlet private weak var rightColorView: ManenoGradientView!
    
    var viewModel: BaseTableCellViewModel? {
        didSet {
            guard let vm = viewModel as? ColorTableCellVM else { return }
            leftTitleLabel.text = vm.leftColorData.0
            if vm.leftColorData.1.count > 1 {
                leftColorView.setupGradient(vm.leftColorData.1)
            } else if let color = vm.leftColorData.1.first {
                leftColorView.backgroundColor = color
            }
            
            guard let rightColorData = vm.rightColorData else {
                rightColorView.isHidden  = true
                rightTitleLabel.isHidden = true
                return
            }
            rightColorView.isHidden  = false
            rightTitleLabel.isHidden = false
            
            rightTitleLabel.text = rightColorData.0
            if rightColorData.1.count > 1 {
                rightColorView.setupGradient(rightColorData.1)
            } else if let color = rightColorData.1.first {
                rightColorView.backgroundColor = color
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.leftTitleLabel.font = .manenoBaloonRegularFont(of: 16.0)
        self.rightTitleLabel.font = .manenoBaloonRegularFont(of: 16.0)
        
        leftColorView.layer.shadowOpacity = 0.3
        leftColorView.layer.shadowRadius  = 3.0

        rightColorView.layer.shadowOpacity = 0.3
        rightColorView.layer.shadowRadius  = 3.0
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        leftColorView.reset()
        rightColorView.reset()
    }
}
