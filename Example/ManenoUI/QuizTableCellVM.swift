//
//  QuizTableCellVM.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 19.12.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit

class QuizTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { QuizTableCell.self }
    let arrowDirection: QuizItemView.ArrowDirection
    let title: String
    let subtitle: String
    let image: UIImage?
    let frame: CGRect
    
    init(arrowDirection: QuizItemView.ArrowDirection, title: String, subtitle: String, image: UIImage?, frame: CGRect) {
        self.image = image
        self.subtitle = subtitle
        self.title = title
        self.arrowDirection = arrowDirection
        self.frame = frame
    }
}

class QuizTableCell: UITableViewCell, BaseCellProtocol {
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
        guard let vm = viewModel as? QuizTableCellVM else { return }
        
        let quizView = QuizItemView(frame: vm.frame)
        quizView.title          = vm.title
        quizView.subtitle       = vm.subtitle
        quizView.image          = vm.image
        quizView.arrowDirection = vm.arrowDirection
        quizView.frame          = vm.frame
        
        contentView.addSubview(quizView)
        quizView.pinToCenter(needsLayoutSize: true)
    }
}
