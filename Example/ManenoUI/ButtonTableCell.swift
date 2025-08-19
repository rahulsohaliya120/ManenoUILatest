//
//  ButtonTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 26.06.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import ManenoUI
import UIKit
import AsyncDisplayKit

class ButtonTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { ButtonTableCell.self }
    let title: String
    let type: BaseShapeButton.Type
    let size: CGSize
    let configuration: BaseShapeButtonConfiguration
    var image: UIImage?
    
    init(title: String, type: BaseShapeButton.Type, size: CGSize, configuration: BaseShapeButtonConfiguration = .default) {
        self.title = title
        self.type  = type
        self.size  = size
        self.configuration = configuration
    }
}

class ButtonTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet private weak var leftView: UIView!
    @IBOutlet private weak var rightView: UIView!
    
    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    private func setup() {
        guard let vm = viewModel as? ButtonTableCellVM else { return }
        _ = leftView.subviews.map({ $0.removeFromSuperview() })
        _ = rightView.subviews.map({ $0.removeFromSuperview() })
        
        let enabledButton       = vm.type.init(frame: CGRect(origin: .zero, size: vm.size), configuration: vm.configuration)
        enabledButton.setTitle(vm.title, for: .normal)
        enabledButton.isEnabled     = true
        enabledButton.addTarget(self, action: #selector(onLeftBtnTapped), for: .touchUpInside)
        
        let disabledButton       = vm.type.init(frame: CGRect(origin: .zero, size: vm.size), configuration: vm.configuration)
        disabledButton.setTitle(vm.title, for: .normal)
        disabledButton.isEnabled     = false
        disabledButton.addTarget(self, action: #selector(onRightBtnTapped), for: .touchUpInside)
    
        if let btnImage = vm.image {
            enabledButton.iconImage  = btnImage
            disabledButton.iconImage = btnImage
        }
        
        rightView.addSubview(disabledButton)
        leftView.addSubview(enabledButton)

        let isIconButton = enabledButton is CircleButton || enabledButton is MenuButton
        if isIconButton || UIDevice.current.userInterfaceIdiom == .pad {
            disabledButton.pinToCenter()//(pinToCenter: false)
            enabledButton.pinToCenter()//(pinToCenter: false)
        } else {
            disabledButton.pinToSuperview(with: 10.0, topInset: 5.0)
            enabledButton.pinToSuperview(with: 10.0, topInset: 5.0)
        }
        contentView.backgroundColor = .v2_manenoBackgroundDark
    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        _ = leftView.subviews.map({ $0.removeFromSuperview() })
        _ = rightView.subviews.map({ $0.removeFromSuperview() })
    }
    
    @objc func onLeftBtnTapped(){
        print("on left tapped")
    }
    
    @objc func onRightBtnTapped(){
        print("on rigth tapped")
    }
}
