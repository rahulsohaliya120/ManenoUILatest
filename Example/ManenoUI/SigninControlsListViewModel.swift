//
//  SigninControlsListViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 19.12.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI

class SigninControlsListViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [SigninControlsTableCellVM]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        let sliderButtonVM = SigninControlsTableCellVM(UnlockButton.self, size: CGSize(width: 346.0, height: 66.0))
        let quizVM = SigninControlsTableCellVM(UserQuizView.self, size: CGSize(width: 428.0, height: 292.47))
        let userSuggestionVM = SigninControlsTableCellVM(UserSuggestionView.self, size: CGSize(width: 343.0, height: 191.0))
        let userLevelVM = SigninControlsTableCellVM(AllUserLevelView.self, size: CGSize(width: 500.0, height: 288.0))
        let kidsLevelVM = SigninControlsTableCellVM(KidsLevelView.self, size: CGSize(width: 500.0, height: 558.0))
        let sliderLevelVM = SigninControlsTableCellVM(ChooseLexileLevelViews.self, size: CGSize(width: 500.0, height: 421.0))
        let subscriptionsVM = SigninControlsTableCellVM(AllSubscriptionsView.self, size: CGSize(width: 443.0, height: 220.0))
        let premiumVM = SigninControlsTableCellVM(PremiumDescriptionView.self, size: CGSize(width: 443.0, height: 600.0))
        self.cellViewModels = [sliderButtonVM, quizVM, userSuggestionVM, premiumVM, subscriptionsVM, userLevelVM, kidsLevelVM, sliderLevelVM]
    }
}

extension SigninControlsListViewModel: TableViewModelProtocol {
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
        if indexPath.row < 2 {
            return 300.0
        } else if indexPath.row == 2 {
            return 200.0
        } else {
            return 640.0
        }
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        return false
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
    
    func didSelectItem(at indexPath: IndexPath) {
    }
}
