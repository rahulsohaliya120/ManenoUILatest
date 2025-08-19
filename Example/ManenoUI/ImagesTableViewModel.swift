//
//  ImagesTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 04.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI

class ImagesTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [BaseTableCellViewModel]
    var presentVC: ((UIViewController) -> ())?
    
    enum IconsType {
        case colored
        case dashboard
        case fill
        case hover
    }
    
    init(title: String, type: IconsType) {
        self.name = title
        
        switch type {
        case .colored:
            let starVM      = ImageTableCellVM(image: UIImage.Colored.manenoStar1)
            let coinsVM     = ImageTableCellVM(image: UIImage.Colored.manenoCoins)
            let attentionVM = ImageTableCellVM(image: UIImage.Colored.manenoAttention)
            let moneyVM     = ImageTableCellVM(image: UIImage.Colored.manenoMoney)
            let englandVM   = ImageTableCellVM(image: UIImage.Colored.manenoEngland)
            let denmarkVM   = ImageTableCellVM(image: UIImage.Colored.manenoDenmark)
            let germanVM    = ImageTableCellVM(image: UIImage.Colored.manenoGerman)
            let finlandVM   = ImageTableCellVM(image: UIImage.Colored.manenoFinland)
            
            self.cellViewModels = [starVM, coinsVM, attentionVM, moneyVM, englandVM, denmarkVM, germanVM, finlandVM]
            
        case .dashboard:
            let levelVM = ImageTableCellVM(image: UIImage.Dashboard.manenoLevel)
            let buddyReadingVM = ImageTableCellVM(image: UIImage.Dashboard.manenoBuddyReading)
            
            let clarityVM = ImageTableCellVM(image: UIImage.Dashboard.manenoClarity)
            let subscriptionVM = ImageTableCellVM(image: UIImage.Dashboard.manenoSubscriptions)
            let membershipsVM = ImageTableCellVM(image: UIImage.Dashboard.manenoMemberships)
            let personalDetailsM = ImageTableCellVM(image: UIImage.Dashboard.manenoPersonalDetails)
            let readingSettingsVM = ImageTableCellVM(image: UIImage.Dashboard.manenoReadingSettings)
            let earphonesVM = ImageTableCellVM(image: UIImage.Dashboard.manenoEarphones)
            let manenoBookVM = ImageTableCellVM(image: UIImage.Dashboard.manenoBook)
            let searchVM = ImageTableCellVM(image: UIImage.Dashboard.manenoSearch)
            let speedVM = ImageTableCellVM(image: UIImage.Dashboard.manenoSpeed)
            let volumeVM = ImageTableCellVM(image: UIImage.Dashboard.manenoVolume)
            let musicVM = ImageTableCellVM(image: UIImage.Dashboard.manenoMusic)
            let checkmarkVM = ImageTableCellVM(image: UIImage.Dashboard.manenoCheckmark)
            let borderBoxVM = ImageTableCellVM(image: UIImage.Dashboard.manenoCheckboxBorder)
            let rabbitVM = ImageTableCellVM(image: UIImage.Dashboard.manenoRabbit)
            let turtleVM = ImageTableCellVM(image: UIImage.Dashboard.manenoTurtle)
            let closeVM = ImageTableCellVM(image: UIImage.Dashboard.manenoClose)
            let search1VM = ImageTableCellVM(image: UIImage.Dashboard.manenoSearch1)
            let downloadVM = ImageTableCellVM(image: UIImage.Dashboard.manenoDownload)
            let heartVM = ImageTableCellVM(image: UIImage.Dashboard.manenoHeart)
            let faceVM = ImageTableCellVM(image: UIImage.Dashboard.manenoFace)
            let wrenchVM = ImageTableCellVM(image: UIImage.Dashboard.manenoWrench)
            let lengthShortVM = ImageTableCellVM(image: UIImage.Dashboard.manenoLenghtShort)
            let lengthLongVM = ImageTableCellVM(image: UIImage.Dashboard.manenoLengthLong)
            let lengthMediumVM = ImageTableCellVM(image: UIImage.Dashboard.manenoLengthMedium)
            let readingPlanVM = ImageTableCellVM(image: UIImage.Dashboard.manenoReadingPlan)
            
            self.cellViewModels = [levelVM, buddyReadingVM, readingPlanVM, subscriptionVM, membershipsVM, personalDetailsM, readingSettingsVM, earphonesVM, manenoBookVM, searchVM, speedVM, volumeVM, musicVM, checkmarkVM, borderBoxVM, rabbitVM, turtleVM, closeVM, search1VM, downloadVM, heartVM, faceVM, wrenchVM, lengthShortVM, lengthLongVM, lengthMediumVM, clarityVM]
            
        case .fill:
            let manenoFlashVM = ImageTableCellVM(image: UIImage.Fill.manenoFlash)
            let manenoDragonVM = ImageTableCellVM(image: UIImage.Fill.manenoDragon)
            let manenoSettings = ImageTableCellVM(image: UIImage.Fill.manenoSettings)
            let manenoNotificationOnVM = ImageTableCellVM(image: UIImage.Fill.manenoNotificationOn)
            let manenoNotificationVM = ImageTableCellVM(image: UIImage.Fill.manenoNotification)
            let manenoPauseVM = ImageTableCellVM(image: UIImage.Fill.manenoPause)
            let manenoRocketVM = ImageTableCellVM(image: UIImage.Fill.manenoRocket)
            let manenoStopVM = ImageTableCellVM(image: UIImage.Fill.manenoStop)
            let manenoPlayVM = ImageTableCellVM(image: UIImage.Fill.manenoPlay)
            let manenoBookVM = ImageTableCellVM(image: UIImage.Fill.manenoBook)
            let manenoPeopleVM = ImageTableCellVM(image: UIImage.Fill.manenoPeople)
            let manenoProfileVM = ImageTableCellVM(image: UIImage.Fill.manenoProfile)
            let manenoStarVM = ImageTableCellVM(image: UIImage.Fill.manenoStar)
            let manenoArrowBackVM = ImageTableCellVM(image: UIImage.Fill.manenoBack)
            let manenoArrowDownVM = ImageTableCellVM(image: UIImage.Fill.manenoDown)
            let manenoArrowUpVM = ImageTableCellVM(image: UIImage.Fill.manenoUp)
            let manenoArrowLeftVM = ImageTableCellVM(image: UIImage.Fill.manenoLeft)
            let manenoArrowRightVM = ImageTableCellVM(image: UIImage.Fill.manenoRight)
            let manenoSleepVM = ImageTableCellVM(image: UIImage.Fill.manenoSleep)
            let manenoFontItalicVM = ImageTableCellVM(image: UIImage.Fill.manenoFontItalic)
            let manenoFontVM = ImageTableCellVM(image: UIImage.Fill.manenoFont)
            let manenoNightVM = ImageTableCellVM(image: UIImage.Fill.manenoNight)
            let manenoSizeVM = ImageTableCellVM(image: UIImage.Fill.manenoSize)
            let manenoCheckVM = ImageTableCellVM(image: UIImage.Fill.manenoCheck)
            let manenoProgressVM = ImageTableCellVM(image: UIImage.Fill.manenoProgress)
            let muteProgressVM = ImageTableCellVM(image: UIImage.Fill.manenoMute)
            let unmuteProgressVM = ImageTableCellVM(image: UIImage.Fill.manenoUnmute)
            
            self.cellViewModels = [manenoFlashVM, manenoDragonVM, manenoSettings, manenoNotificationOnVM, manenoNotificationVM, manenoPauseVM, manenoRocketVM, manenoStopVM, manenoPlayVM, manenoBookVM, manenoPeopleVM, manenoProfileVM, manenoStarVM, manenoArrowBackVM, manenoArrowDownVM, manenoArrowUpVM, manenoArrowLeftVM, manenoArrowRightVM, manenoSleepVM, manenoFontItalicVM, manenoFontVM, manenoNightVM, manenoSizeVM, manenoCheckVM, manenoProgressVM, muteProgressVM, unmuteProgressVM]
            
        case .hover:
            let manenoDragonVM = ImageTableCellVM(image: UIImage.Hover.manenoDragon)
            let manenoNotificationVM = ImageTableCellVM(image: UIImage.Hover.manenoNotification)
            let manenoNotificationOnVM = ImageTableCellVM(image: UIImage.Hover.manenoNotificationOn)
            let manenoBookVM = ImageTableCellVM(image: UIImage.Hover.manenoBook)
            let manenoPeopleVM = ImageTableCellVM(image: UIImage.Hover.manenoPeople)
            let manenoSettingsVM = ImageTableCellVM(image: UIImage.Hover.manenoSettings)
            let manenoRocketVM = ImageTableCellVM(image: UIImage.Hover.manenoRocket)
            let manenoProfileVM = ImageTableCellVM(image: UIImage.Hover.manenoProfile)
            self.cellViewModels = [manenoDragonVM, manenoNotificationVM, manenoNotificationOnVM, manenoBookVM, manenoPeopleVM, manenoSettingsVM, manenoRocketVM, manenoProfileVM]
        }
    }
}

extension ImagesTableViewModel: TableViewModelProtocol {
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
        return 60.0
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
