//
//  ViewTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 15.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit


class ViewTableCellVM: BaseTableCellViewModel {
    var cellType: UITableViewCell.Type { ViewTableCell.self }
    var nodeType: ASCellNode.Type? { return nil }
}

class ViewTableCell: UITableViewCell, BaseCellProtocol {
    var viewModel: BaseTableCellViewModel? {
        didSet {
            let quizView = QuizView(frame: CGRect(x: 0, y: 0, width: 224, height: 76))
            quizView.image = UIImage(named: "category")
            quizView.title = "Single choice"
            
            contentView.addSubview(quizView)
            quizView.pinToCenter()

            contentView.backgroundColor = UIColor.v2_manenoBlueDark
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func prepareForReuse() {
        contentView.subviews.forEach({ $0.removeFromSuperview() })
        super.prepareForReuse()
    }
}
