//
//  PopupListViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 25.08.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class PopupListViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [[TextTableCellVM]]
    var presentVC: ((UIViewController) -> ())?
    var presentPopup: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        
        var popupSections = [TextTableCellVM]()
        popupSections.append(TextTableCellVM(title: "Leave popup"))
        popupSections.append(TextTableCellVM(title: "Lock popup"))
        popupSections.append(TextTableCellVM(title: "Parent popup"))
        popupSections.append(TextTableCellVM(title: "Share popup"))
        popupSections.append(TextTableCellVM(title: "Create an island popup"))
        popupSections.append(TextTableCellVM(title: "New challenge popup"))
        popupSections.append(TextTableCellVM(title: "Attention popup"))
        popupSections.append(TextTableCellVM(title: "Book is finished popup"))
        popupSections.append(TextTableCellVM(title: "Request send popup"))
        popupSections.append(TextTableCellVM(title: "Request read together popup"))
        popupSections.append(TextTableCellVM(title: "Reading session won't count popup"))
        popupSections.append(TextTableCellVM(title: "Set sleep timer"))
        popupSections.append(TextTableCellVM(title: "Name popup"))
        popupSections.append(TextTableCellVM(title: "Show tips popup"))
        popupSections.append(TextTableCellVM(title: "Show tips popup"))
        popupSections.append(TextTableCellVM(title: "Show tips popup"))
        popupSections.append(TextTableCellVM(title: "Show tips popup"))
        popupSections.append(TextTableCellVM(title: "Show tips popup"))
        popupSections.append(TextTableCellVM(title: "Show tips popup"))
        popupSections.append(TextTableCellVM(title: "Show tips popup"))
        popupSections.append(TextTableCellVM(title: "Rating"))
        popupSections.append(TextTableCellVM(title: "Rating2"))
        popupSections.append(TextTableCellVM(title: "Rating3"))

        popupSections.append(TextTableCellVM(title: "Challenge Name"))
        popupSections.append(TextTableCellVM(title: "Chapters"))
        popupSections.append(TextTableCellVM(title: "Exercitation"))
        popupSections.append(TextTableCellVM(title: "Challenge friends"))
        popupSections.append(TextTableCellVM(title: "Linked email accounts"))
        popupSections.append(TextTableCellVM(title: "Equipment popup"))//28
        popupSections.append(TextTableCellVM(title: "Associated accout popup"))//29
        self.cellViewModels = [popupSections]
    }
}

extension PopupListViewModel: TableViewModelProtocol {
    var isTexture: Bool { false }
    var title: String { return name }
    
    var cellTypes: [UITableViewCell.Type] {
        return cellViewModels.first!.map { $0.cellType }
    }
    
    func numberOfSections() -> Int {
        return cellViewModels.count
    }
    
    func numberOfRows(in section: Int) -> Int {
        return cellViewModels[section].count
    }
    
    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        return 40.0
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        true
    }
    
    func viewModel(at indexPath: IndexPath) -> TableViewModelProtocol? {
        return nil
    }
    
    func cellViewModel(at indexPath: IndexPath) -> BaseTableCellViewModel {
        return cellViewModels[indexPath.section][indexPath.row]
    }
    
    func titleForHeader(in section: Int) -> String? {
       return nil
    }
    
    @objc func unlockAction() {
        print("unlocked...")
    }
    
    func didSelectItem(at indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            let popupVC = ManenoPopupVC.loseProgressPopupVC()
            presentVC?(popupVC)
            
        case 1:
            let popupVC = ManenoPopupVC.lockPopupVC()
            presentVC?(popupVC)
            
        case 2:
            let popupVC = ManenoPopupVC.parentAuthPopupVC()
            presentVC?(popupVC)
            
        case 3:
            let popupVC = ManenoPopupVC.shareCoinsPopupVC((target: self, selector: #selector(onLeftButtonTapped(_:))),
                                                          rightAction: (target: self, selector:  #selector(onRightButtonTapped(_:))))
            presentVC?(popupVC)
            
        case 4:
            let popupVC = ManenoPopupVC.createIslandPopupVC(with: UIImage(named: "baby_dragon_2"))
            presentVC?(popupVC)
            
        case 5:
            let popupVC = ManenoPopupVC.newChallengePopupVC()
            presentVC?(popupVC)
            
        case 6:
            let popupVC = ManenoPopupVC.attentionPopupVC()
            presentVC?(popupVC)
            
        case 7:
            let popupVC = ManenoPopupVC.bookFinishedPopupVC()
            presentVC?(popupVC)
            
        case 8:
            let popupVC = ManenoPopupVC.requestSendPopupVC()
            presentVC?(popupVC)
            
        case 9:
            let popupVC = ManenoPopupVC.readTogetherPopupVC()
            presentVC?(popupVC)
            
        case 10:
            let popupVC = ManenoPopupVC.readingSessionNotCountedPopupVC()
            presentVC?(popupVC)
            
        case 11:
            let popupVC = ManenoPopupVC.sleepTimerPopupVC()
            presentVC?(popupVC)
            
        case 12:
            let popupVC = ManenoPopupVC.namePopupVC()
            presentVC?(popupVC)

        case 13:
            let image = UIImage.TipsPopup.island
            let popupVC = ManenoPopupVC.tipsPopupVC(img: image)
            presentVC?(popupVC)

        case 14:
            let image = UIImage.TipsPopup.books
            let popupVC = ManenoPopupVC.tipsPopupVC(img: image)
            presentVC?(popupVC)

        case 15:
            let image = UIImage.TipsPopup.dragon
            let popupVC = ManenoPopupVC.tipsPopupVC(img: image)
            presentVC?(popupVC)

        case 16:
            let image = UIImage.TipsPopup.bell
            let popupVC = ManenoPopupVC.tipsPopupVC(img: image)
            presentVC?(popupVC)

        case 17:
            let image = UIImage.TipsPopup.dragons
            let popupVC = ManenoPopupVC.tipsPopupVC(img: image)
            presentVC?(popupVC)

        case 18:
            let image = UIImage.TipsPopup.reads
            let popupVC = ManenoPopupVC.tipsPopupVC(img: image)
            presentVC?(popupVC)

        case 19:
            let image = UIImage.TipsPopup.coins
            let popupVC = ManenoPopupVC.tipsPopupVC(img: image)
            presentVC?(popupVC)

        case 20:
            let popupVC = ManenoPopupVC.ratingPopupVC()
            presentVC?(popupVC)
            
        case 21:
            let popupVC = ManenoPopupVC.ratingPopupVC2()
            presentVC?(popupVC)
            
        case 22:
            let popupVC = ManenoPopupVC.ratingPopupVC3(isPhone: true, model: PopupResultQuizViewModel(quizTitle: "test", correctAnswers: 1, incorrectAnswers: 2, correctAnswersTitle: "Blablabal Title", incorrectAnswersTitle: "Incorrect answers title"))
            presentVC?(popupVC)

        case 23:
            let popupVC = ManenoPopupVC.challengePopupVC()
            presentVC?(popupVC)
            
        case 24:
            let vc = ManenoPopupVC.chaptersVC()
            presentVC?(vc)
            
        case 25:
            let vc = ManenoPopupVC.transcriptionPopupVC(title: "Word", transcription: "Transcription", pos: "test", target: self, selector: #selector(onPlayTranscriptionButtonTapped(_:)), isPhone: UIDevice.current.userInterfaceIdiom == .phone)
            presentVC?(vc)
            
        case 26:
            let vc = ManenoPopupVC.challengeFriendsVC()
            vc.delegate = self
            presentVC?(vc)
            
        case 27:
            let vc = ManenoPopupVC.linkedEmailVC()
            vc.delegate = self
            presentVC?(vc)
            
        case 28:
            let dragonIV = UIImageView(image: UIImage(named: "baby_dragon_2"))
            dragonIV.contentMode = .scaleAspectFit
            let vc = ManenoPopupVC.equipmentPopupVC(
                dragonViews: [dragonIV],
                dragons: [("Elon Mask", "5", "3 level")],
                itemTitle: "Tall Hat",
                itemSubtitle: "Common equipment",
                itemDescription: "This is just a cosmetic equipment.",
                priceType: .gems(value: "5", error: ""),
                buyTittle: "Sell for 5 coins",
                unlockTitle: "Swipe to unlock",
                unlockAction: (self, #selector(unlockAction)),
                isPhone: UIDevice.current.userInterfaceIdiom == .phone)
            presentVC?(vc)
            
        case 29:
            let vc = ManenoPopupVC.associatedAccounts(isPhone: false)
            presentVC?(vc)


        default:
            break
        }
    }
        
    @objc private func onLeftButtonTapped(_ sender: ManenoDoubleSideButton) {
        print("On left")
    }
    
    @objc private func onRightButtonTapped(_ sender: ManenoDoubleSideButton) {
        print("On right")
    }
    
    @objc private func onPlayTranscriptionButtonTapped(_ sender: ManenoDoubleSideButton) {
        print("On onPlayTranscriptionButtonTapped")
    }
}

extension PopupListViewModel: ChallengeListVCDelegate {
    public func didSelect(_ listVC: ChallengeListVC, model: ChallengeModel) {
        guard let userID = model.parameters["userID"] else { return }
        print("did select user by \(userID)")
    }
}
