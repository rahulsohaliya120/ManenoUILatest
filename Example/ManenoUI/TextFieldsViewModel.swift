//
//  TextFieldsViewModel.swift
//  ManenoUI_Example
//
//  Created by Yura Zabolotin on 26.07.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class TextFieldsViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [BaseTableCellViewModel]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        
        let enabledVM = TextFieldTableCellVM(title: "Email", rowName: "Enabled", state: .normal, size: CGSize(width: 264.0, height: 60.0))
        let disabledVM = TextFieldTableCellVM(title: "Email", rowName: "Disabled", state: .disabled, size: CGSize(width: 264.0, height: 60.0))
        let filledVM = TextFieldTableCellVM(title: "Email", rowName: "Filled", text: "my@email.com", state: .normal, size: CGSize(width: 264.0, height: 60.0))
        let errorVM = TextFieldTableCellVM(title: "Email", rowName: "Error", text: "wrongemail.com", state: .normal, size: CGSize(width: 264.0, height: 60.0))
        let passwordVM = TextFieldTableCellVM(title: "Password", rowName: "Password", text: "1234567890", state: .toggleSecurity, size: CGSize(width: 264.0, height: 60.0), secureTextEntry: true)

        let confirmedVM = TextFieldTableCellVM(title: "Email", rowName: "Confirmed", text: "approved@email.com", state: .confirmed, size: CGSize(width: 264.0, height: 60.0))
        let autocompleteArray = ["@zabolotin.com", "@hotmail.com", "@gmail.com", "@mail.com"]
        let suggestionsVM = TextFieldTableCellVM(title: "Email", rowName: "Suggestions", text: "approved@email.com", state: .confirmed, size: CGSize(width: 364.0, height: 60.0), autocompleteItems: autocompleteArray, customTextFieldWidth: 264.0)
        let codeVM = TextFieldTableCellVM(title: "Email", rowName: "Code", text: "1234", state: .normal, size: CGSize(width: 264.0, height: 60.0), formatter: CodeTextFieldFormatter())
        let phoneVM = TextFieldTableCellVM(title: "Email", rowName: "Phone", text: "380123456789", state: .normal, size: CGSize(width: 264.0, height: 60.0), formatter: PhoneTextFieldFormatter())
        let dateVM = TextFieldTableCellVM(title: "Date of birth", rowName: "Date of birth", text: "12032015", state: .normal, size: CGSize(width: 264.0, height: 60.0), formatter: DateTextFieldFormatter())

        let phoneVM2 = PhoneTextFieldTableCellVM(size: CGSize(width: 264.0, height: 60.0))
        self.cellViewModels = [phoneVM2, enabledVM, disabledVM, filledVM, errorVM, confirmedVM, suggestionsVM, passwordVM, codeVM, phoneVM, dateVM]
    }
}

extension TextFieldsViewModel: TableViewModelProtocol {
    var isTexture: Bool { false }
    var title: String { return name }
    
    var cellTypes: [UITableViewCell.Type] {
        return cellViewModels.map { $0.cellType }
    }
    
    func numberOfSections() -> Int {
        return 1
    }
    
    func numberOfRows(in section: Int) -> Int {
        return cellViewModels.count
    }
    
    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        return 200.0
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        false
    }
    
    func viewModel(at indexPath: IndexPath) -> TableViewModelProtocol? {
        return nil
    }
    
    func cellViewModel(at indexPath: IndexPath) -> BaseTableCellViewModel {
        return cellViewModels[indexPath.row]
    }
    
    func titleForHeader(in section: Int) -> String? {
        return nil
    }
    func didSelectItem(at indexPath: IndexPath) { }
}
