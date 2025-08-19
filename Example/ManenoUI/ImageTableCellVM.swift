//
//  ImageTableCellVM.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 04.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import ManenoUI
import UIKit
import AsyncDisplayKit

class ImageTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { ImageTableCell.self }
    let image: UIImage?
    
    init(image: UIImage?) {
        self.image = image
    }
}

class ImageTableCell: UITableViewCell, BaseCellProtocol {
    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    private func setup() {
        guard let vm = viewModel as? ImageTableCellVM else { return }
        let iconImageView = UIImageView(image: vm.image)
        contentView.addSubview(iconImageView)
        iconImageView.pinToCenter(needsLayoutSize: false)
        
        contentView.backgroundColor = .v2_manenoBackgroundDark
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        contentView.subviews.forEach({ $0.removeFromSuperview() })
    }
}
