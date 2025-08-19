//
//  TextFieldTableCell.swift
//  ManenoUI_Example
//
//  Created by Yura Zabolotin on 26.07.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import ManenoUI
import AsyncDisplayKit


class TextFieldTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { TextFieldTableCell.self }
    let title: String
    let text: String?
    let rowName: String
    let state: TextFieldState
    let size: CGSize
    let autocompleteItems: [String]?
    let secureTextEntry: Bool
    let customTextFieldWidth: CGFloat?
    let formatter: TextFieldFormatable?
    
    init(title: String, rowName: String, text: String? = nil, state: TextFieldState, size: CGSize, autocompleteItems: [String]? = nil, customTextFieldWidth: CGFloat? = 300, secureTextEntry: Bool = false, formatter: TextFieldFormatable? = nil) {
        self.title = title
        self.state  = state
        self.size  = size
        self.rowName = rowName
        self.text = text
        self.autocompleteItems = autocompleteItems
        self.secureTextEntry = secureTextEntry
        self.customTextFieldWidth = customTextFieldWidth
        self.formatter = formatter
    }
}

class TextFieldTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet private weak var leftView: UIView!
    @IBOutlet private weak var titleLabel: UILabel!

    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    private func setup() {
        guard let vm = viewModel as? TextFieldTableCellVM else { return }
        titleLabel.text = vm.rowName
        titleLabel.isHidden = true
        let formItem = ManenoFormItemView(frame: CGRect(origin: .zero, size: vm.size))
        if vm.secureTextEntry == false {
            formItem.validator = EmailValidatorExample()
        }
        let config = FormItemConfiguration(placeholder: "yourName@email.com", title: vm.rowName, keyboardType: .emailAddress, returnKeyType: .done, textContentType: .emailAddress, secureTextEntry: vm.secureTextEntry, autocorrectionType: .no, spellCheckingType: .no, autocapitalizationType: .none)
        formItem.configuration = config
        formItem.customState = vm.state
        formItem.text = vm.text
        leftView.addSubview(formItem)
        formItem.pinToSuperview(with: 0, topInset: 0)
        formItem.maxNumberOfSuggested = 3
        formItem.textFieldWidth = vm.customTextFieldWidth
        formItem.formatter = vm.formatter
        
        if let items = vm.autocompleteItems {
            let delay = DispatchTime.now() + .seconds(2)
            DispatchQueue.main.asyncAfter(deadline: delay) {
                formItem.showSuggestions(items, isEmailSuffix: true)
            }
        }
        contentView.backgroundColor = .v2_manenoBackgroundLight
        formItem.validate()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        contentView.subviews.forEach({ subview in
            guard subview != self.leftView || subview != self.titleLabel else { return }
            subview.removeFromSuperview()
        })
    }
}
