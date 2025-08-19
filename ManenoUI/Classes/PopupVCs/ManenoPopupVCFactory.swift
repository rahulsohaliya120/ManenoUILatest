//
//  ManenoPopupVCFactory.swift
//  ManenoUI
//
//  Created by Evgeniya on 27.08.2021.
//

import UIKit
import ManenoAccessibility

//MARK: - Factory. Move it to application

public enum PriceType {
    case non
    case item(image: UIImage)
    case coins(value: String, error: String?)
    case gems(value: String, error: String?)
}

extension ManenoPopupVC {
    public class func equipmentPopupVC(
        dragonViews: [UIView],
        dragons: [(String, String, String)],
        itemTitle: String,
        itemSubtitle: String,
        itemDescription: String,
        priceType: PriceType,
        buyTittle: String,
        unlockTitle: String? = nil,
        unlockAction: (AnyObject?, Selector),
        isPhone: Bool) -> ManenoPopupVC {
        let dragonCollectionView = PopupEmbededCollectionView(frame: .zero, isPhone: isPhone)
        dragonCollectionView.items = dragonViews
        if dragons.count > 0 && dragons.count == dragonViews.count {
            dragonCollectionView.title        = dragons[0].0
            dragonCollectionView.levelText    = dragons[0].1
            dragonCollectionView.subtitleText = dragons[0].2
        }
        
        let infoView = PopupEquipmentView(frame: .zero, isPhone: isPhone)
        infoView.title           = itemTitle
        infoView.subtitle        = itemSubtitle
        infoView.buyButtonTitle  = buyTittle
        infoView.itemDescription = itemDescription
        infoView.unlockText      = unlockTitle
        infoView.priceType       = priceType
        infoView.addUnlockTarget(unlockAction.0, selector: unlockAction.1)
        
        let containerView = PopupContainerView(frame: .zero, forceVertical: isPhone)
        containerView.addContentSubview(dragonCollectionView)
        containerView.addContentSubview(infoView)
        
        let popupVC = ManenoPopupVC(title: nil,
                                    description: nil,
                                    style: .customView1,
                                    actions: [],
                                    topCustomViews: [],
                                    customViews: [containerView])
        popupVC.colorScheme = .dynamic
        popupVC.image = .TipsPopup.library
        popupVC.modalTransitionStyle   = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    public class func foodPreviewPopupVC(
        dragonViews: [UIView],
        itemTitle: String,
        itemSubtitle: String,
        description: String,
        itemDescription: String,
        itemImageUrl: URL?,
        priceType: PriceType,
        buyTittle: String,
        unlockTitle: String? = nil,
        unlockAction: (AnyObject?, Selector),
        isPhone: Bool) -> ManenoPopupVC {
            let dragonCollectionView = PopupEmbededCollectionView(frame: .zero, isPhone: isPhone)
            dragonCollectionView.items = dragonViews
            
            let infoView = PopupEquipmentView(frame: .zero, isPhone: isPhone)
            infoView.title           = itemTitle
            infoView.subtitle        = itemSubtitle
            infoView.buyButtonTitle  = buyTittle
            infoView.generalDescription = description
            infoView.itemDescription = itemDescription
            infoView.itemImageUrl = itemImageUrl
            infoView.unlockText      = unlockTitle
            infoView.priceType       = priceType
            infoView.addUnlockTarget(unlockAction.0, selector: unlockAction.1)
            
            let containerView = PopupContainerView(frame: .zero, forceVertical: isPhone)
            containerView.addContentSubview(dragonCollectionView)
            containerView.addContentSubview(infoView)
            
            let popupVC = ManenoPopupVC(title: nil,
                                        description: nil,
                                        style: .customView1,
                                        actions: [],
                                        topCustomViews: [],
                                        customViews: [containerView])
            popupVC.colorScheme = .dynamic
            popupVC.image = .TipsPopup.library
            popupVC.modalTransitionStyle   = .crossDissolve
            popupVC.modalPresentationStyle = .overCurrentContext
            
            return popupVC
        }
    public class func transcriptionPopupVC(title: String, transcription: String, pos: String?, target: Any?, selector: Selector, isPhone: Bool) -> ManenoPopupVC {
        let exercitationView = ExercitationView(frame: CGRect(origin: .zero,
                                                              size: .zero), isPhone: isPhone)
        exercitationView.text            = title
        exercitationView.transcription   = transcription
        exercitationView.addSoundTarget(target, selector: selector)
        exercitationView.pos = pos
        let popupVC = ManenoPopupVC(title: nil,
                                    description: nil,
                                    style: .transcriptionTips,
                                    actions: [],
                                    customViews: [exercitationView],
                                    buttonDirection: .horizontal, isPhone: isPhone)
        
        popupVC.image = UIImage.TipsPopup.exercitation
        popupVC.colorScheme = .dynamic
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        popupVC.modalPresentationStyle = .popover
        let size = popupContainerSize ?? maxSize
        popupVC.view.frame = CGRect(x: 0, y: 0, width: size.width, height: size.height)
        return popupVC
    }
    
    
    public class func tipsPopupVC(img: UIImage?) -> ManenoPopupVC {
        let popupVC = Self.dragonsNamePopupVC()
        popupVC.image = img
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        popupVC.preferredContentSize = popupContainerSize ?? maxSize
        popupVC.modalPresentationStyle = .popover
        return popupVC
    }
    
    public class func challengeFriendsVC() -> ChallengeListVC {
        let vc = ChallengeListVC()
        vc.friendsVMs = {
            let userVM1 = ChallengeModel(userName: "Arlene McCoy",
                                            userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"),
                                            isChallenged: true)
            userVM1.parameters = ["userID" : "1"]
            
            let userVM2 = ChallengeModel(userName: "Arlene McCoy",
                                            userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"),
                                            isChallenged: false)
            userVM2.parameters = ["userID" : "2"]

            let userVM3 = ChallengeModel(userName: "Arlene McCoy",
                                            userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"),
                                            isChallenged: false)
            userVM3.parameters = ["userID" : "3"]
            
            let userVM4 = ChallengeModel(userName: "Arlene McCoy",
                                            userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"),
                                            isChallenged: false)
            userVM4.parameters = ["userID" : "4"]
            
            let userVM5 = ChallengeModel(userName: "Arlene McCoy",
                                            userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"),
                                            isChallenged: false)
            userVM5.parameters = ["userID" : "5"]
            return [userVM1, userVM2, userVM3, userVM4, userVM5]
        }()
        
        vc.headerTitle = "Challenge Your friends"
        vc.headerImage = UIImage.image(named: "manenoUI_popup_challenge_dragon")
        vc.preferredContentSize   = CGSize(width: 860, height: 715)
        vc.modalTransitionStyle   = .crossDissolve
        vc.modalPresentationStyle = .overCurrentContext

        return vc
    }
    
    public class func linkedEmailVC() -> ChallengeListVC {
        let vc = ChallengeListVC()
        vc.friendsVMs = {
            let userVM1 = ChallengeModel(userName: "Arlene McCoy",
                                            userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"),
                                            isChallenged: true)
            userVM1.parameters = ["userID" : "1"]
            
            let userVM2 = ChallengeModel(userName: "Arlene McCoy",
                                            userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"),
                                            isChallenged: false)
            userVM2.parameters = ["userID" : "2"]

            let userVM3 = ChallengeModel(userName: "Arlene McCoy",
                                            userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"),
                                            isChallenged: false)
            userVM3.parameters = ["userID" : "3"]
            return [userVM1, userVM2, userVM3]
        }()
        
        vc.friendsVMs.forEach({ $0.buttonTitles = ("Select", "Unselect") })
        
        vc.headerTitle    = "Linked email accounts"
        vc.headerSubtitle = "Select the account you would like to get access to"
        vc.headerImage = UIImage.image(named: "manenoUI_popup_email_dragon")
        vc.preferredContentSize   = CGSize(width: 860, height: 503)
        vc.modalTransitionStyle   = .crossDissolve
        vc.modalPresentationStyle = .overCurrentContext

        return vc
    }
    
    public class func chaptersVC() -> ChaptersListVC {
        let vc = ChaptersListVC()
        vc.preferredContentSize = CGSize(width: 496, height: 370)
        vc.modalPresentationStyle = .popover
        
        return vc
    }
    
    public class func challengePopupVC() -> ManenoPopupVC {
        let acceptAction = ManenoPopupAction(title: "Accept challenge", style: .pink) {
            print("Accept challenge")
        }
        let cancelAction = ManenoPopupAction(title: "Don't want to participate", style: .cancel) {
            print("Don't want to participate")
        }
        
        let popupResultView = ChallengeInfoView(frame: .zero)
        popupResultView.statusText = "Accepted"
        popupResultView.coinsText  = "16 coins"
        popupResultView.timeText   = "3 hours / day"
        popupResultView.image      = UIImage(named: "challenge")
        
        let popupView = ProgressCollectionView(frame: CGRect(origin: .zero,
                                                  size: CGSize(width: 370, height: 56)))
        let popupVC = ManenoPopupVC(title: nil,
                                    description: nil,
                                    style: .noImage,
                                    actions: [cancelAction, acceptAction],
                                    topCustomViews: [],
                                    customViews: [popupResultView, popupView],
                                    buttonDirection: .horizontal)
        popupVC.colorScheme = .dynamic
        popupVC.image = .TipsPopup.library
        
        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    private class func dragonsNamePopupVC() -> ManenoPopupVC {
        let continueAction = ManenoPopupAction(title: "Show next tip", style: .pink) {
            print("Show next tip")
        }
        let progressTipsView = ManenoTipProgressView(frame: CGRect(origin: .zero,
                                                            size: CGSize(width: 250.0 * FontMetrics.scaler,
                                                                         height: 90.0 * FontMetrics.scaler)))
        progressTipsView.progress  = 0.5
        progressTipsView.leftText  = "Tips"
        progressTipsView.rightText = "1/7"
        progressTipsView.tipsText  = "Here is you dragon’s home"

        let popupVC = ManenoPopupVC(title: nil, description: nil, style: .popupTips, actions: [continueAction], customViews: [progressTipsView])
        popupVC.colorScheme = .light
        return popupVC
    }
    
    public class func associatedAccounts(isPhone: Bool) -> ManenoPopupVC {
        let url = URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci")

        let popupResultView      = AssociatedAccountPopupView(frame: .zero, isPhone: isPhone)
        popupResultView.title    = "Linked child accounts"
        popupResultView.subtitle = "Select the account you would like to get access to"
//        popupResultView.delegate = self
        
        var temp = [AssociatedAccountPopupView.UserModel]()
        for _ in 0...10 {
            let userModel = AssociatedAccountPopupView.UserModel(userURL: url, userName: "Alice Jones")
            temp.append(userModel)
        }
        popupResultView.friendsVMs = temp
        let popupVC = ManenoPopupVC(title: nil,
                                    description: nil,
                                    style: .associatedUser,
                                    actions: [],
                                    topCustomViews: [],
                                    customViews: [popupResultView],
                                    buttonDirection: .horizontal, isPhone: isPhone)
        popupVC.image = .Popup.associatedAccount

        popupVC.colorScheme = .dynamic
        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    
    public class func ratingPopupVC3(isPhone: Bool, model: PopupResultQuizViewModel) -> ManenoPopupVC {
        let title = "Please leave your rating to this book"
        let continueAction = ManenoPopupAction(title: "Continue & get my rewards", style: .pink) {
            print("I’m happy, continue")
        }
        
        let popupResultView = PopupResultQuizView(isPhone: isPhone, model: model)
        let ratingView = RatingView(frame: CGRect(origin: .zero,
                                                  size: CGSize(width: 370, height: 56)))
        ratingView.text = "Select stars:"
        
        let popupVC = ManenoPopupVC(title: title,
                                    description: nil,
                                    style: .imageOnLeft,
                                    actions: [continueAction],
                                    topCustomViews: [popupResultView],
                                    customViews: [ratingView],
                                    buttonDirection: .horizontal, isPhone: isPhone)
        popupVC.colorScheme = .dynamic
        popupVC.image = .TipsPopup.library
        
        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    public class func ratingPopupVC2() -> ManenoPopupVC {
        let title = "Please leave your rating to this book"
        let continueAction = ManenoPopupAction(title: "Continue & get my rewards", style: .pink) {
            print("I’m happy, continue")
        }

        let ratingView = RatingView(frame: CGRect(origin: .zero,
                                                  size: CGSize(width: 370, height: 56)))
        ratingView.text = "Please rate this book:"
        
        let popupVC = ManenoPopupVC(title: title,
                                    description: nil,
                                    style: .imageOnLeft,
                                    actions: [continueAction],
                                    customViews: [ratingView],
                                    buttonDirection: .horizontal)
        popupVC.colorScheme = .dynamic
        popupVC.image = UIImage.TipsPopup.library
        
        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    
    public class func ratingPopupVC() -> ManenoPopupVC {
        let title = "Please leave your rating to this book"
        let continueAction = ManenoPopupAction(title: "Continue & get my rewards", style: .pink) {
            print("I’m happy, continue")
        }
        let cancelAction = ManenoPopupAction(title: "Continue & get my rewards", style: .cancel) {
            print("back")
        }
        
        let popupVC = ManenoPopupVC(title: title, description: nil, style: .imageOnLeft, actions: [cancelAction, continueAction], buttonDirection: .horizontal)
        popupVC.colorScheme = .dynamic
        popupVC.image = UIImage.TipsPopup.library
        
        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    public class func namePopupVC() -> ManenoPopupVC {
        let description = "That is a great looking dragon egg. I bet there is a cool looking dragon in there. What do you think we should call it?"
        let continueAction = ManenoPopupAction(title: "I’m happy, continue", style: .pink) {
            print("I’m happy, continue")
        }
        
        let nameFormItem           = FormItemView(frame: CGRect(origin: .zero, size: FormItemView.defaultSize))
        nameFormItem.configuration = FormItemConfiguration.nameConfig

        let popupVC = ManenoPopupVC(title: nil, description: description, style: .popup, actions: [continueAction], textFields: [nameFormItem])
        popupVC.colorScheme = .dynamic
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        popupVC.preferredContentSize = popupContainerSize ?? maxSize
        popupVC.modalPresentationStyle = .popover
        
        return popupVC
    }
    
    public class func sleepTimerPopupVC() -> ManenoPopupVC {
        let title = "Set Sleep Timer"
        let timerAction = ManenoPopupAction(title: "Set timer", style: .pink) {
            print("Set timer")
        }
        
        let turnOffAction = ManenoPopupAction(title: "Turn off", style: .cancel) {
            print("Turn off")
        }
        let progressView = ManenoSleepProgressView(frame: CGRect(origin: .zero,
                                                                size: CGSize(width: 21.0 * FontMetrics.scaler, height: 300.0 * FontMetrics.scaler)))
        progressView.progress = 0.5
        progressView.minValue = "1 min"
        progressView.maxValue = "1 Hr"

        let popupVC = ManenoPopupVC(title: title, description: nil, style: .popup, actions: [timerAction, turnOffAction], customViews: [progressView], buttonDirection: .horizontal)
        popupVC.colorScheme = .light
        
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        let popupSize = popupContainerSize ?? maxSize
        popupVC.preferredContentSize = popupSize
        popupVC.modalPresentationStyle = .popover
        
        progressView.prefferedWidth = popupSize.width - popupVC.leading() + popupVC.traling() - 10.0

        return popupVC
    }
    
    public class func newChallengePopupVC() -> ManenoPopupVC {
        let title = "Motivate your child even more and create your own challenges!"
        let okAction = ManenoPopupAction(title: "New challenge", style: .pink) {
            print("hide popup")
        }
        
        let popupVC = ManenoPopupVC(title: title, description: nil, style: .default, actions: [okAction])
        popupVC.colorScheme = .dynamic
        popupVC.image = .Alert.manenoMedal

        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    public class func readingSessionNotCountedPopupVC() -> ManenoPopupVC {
        let title = "This reading session will not be counted in child's profile"
        let backAction = ManenoPopupAction(title: "Go back", style: .cancel) {
            print("Go back")
        }
        let okAction = ManenoPopupAction(title: "Ok, continue", style: .pink) {
            print("Ok, continue")
        }
        
        let popupVC = ManenoPopupVC(title: title, description: nil, style: .popup, actions: [backAction, okAction], buttonDirection: .horizontal)
        popupVC.colorScheme = .dynamic
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        popupVC.preferredContentSize = popupContainerSize ?? maxSize
        popupVC.modalPresentationStyle = .popover
        
        return popupVC
    }
    
    public class func bookFinishedPopupVC() -> ManenoPopupVC {
        let description = "This book is already finished and new games now available!"
        let okAction = ManenoPopupAction(title: "Ok, thanks", style: .pink) {
            print("hide")
        }
        let popupVC = ManenoPopupVC(title: nil, description: description, style: .popup, actions: [okAction])
        popupVC.colorScheme = .dynamic
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        popupVC.preferredContentSize = popupContainerSize ?? maxSize
        popupVC.modalPresentationStyle = .popover

        return popupVC
    }
    
    public class func attentionPopupVC() -> ManenoPopupVC {
        let title = "Atention!"
        let description = "You are reading last pages. Let me know when you are ready to complete a short quiz to finish this book."
        let okAction = ManenoPopupAction(title: "Start a quiz", style: .pink) {
            print("Start a quiz")
        }
        let popupVC = ManenoPopupVC(title: title, description: description, style: .popup, actions: [okAction])
        popupVC.colorScheme = .dynamic
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        popupVC.preferredContentSize = popupContainerSize ?? maxSize
        popupVC.modalPresentationStyle = .popover

        return popupVC
    }
    
    public class func requestSendPopupVC() -> ManenoPopupVC {
        let descriptionFont = ManenoPopupVC.descriptionStyle(for: .popup, isPhone: UIDevice.current.userInterfaceIdiom == .phone)
        let descriptionStr = NSMutableAttributedString(string: "Request to ",
                                                       attributes: [NSAttributedString.Key.font : descriptionFont])
        let nameString = NSAttributedString(string: "Peter Gotthardt",
                                            attributes: [NSAttributedString.Key.underlineStyle: NSUnderlineStyle.thick.rawValue,
                                                                                    NSAttributedString.Key.font : descriptionFont])
        descriptionStr.append(nameString)
        let suffixString = NSAttributedString(string: " has been sent",
                                              attributes: [NSAttributedString.Key.font : descriptionFont])
        descriptionStr.append(suffixString)
        
        let popupVC = ManenoPopupVC(attributedDescription: descriptionStr, style: .popup, actions: [])
        popupVC.colorScheme = .dynamic
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        popupVC.preferredContentSize = popupContainerSize ?? maxSize
        popupVC.modalPresentationStyle = .popover

        return popupVC
    }
    
    public class func readTogetherPopupVC() -> ManenoPopupVC {
        let acceptAction = ManenoPopupAction(title: "Accept", style: .pink) {
            print("Accept")
        }
        let declineAction = ManenoPopupAction(title: "Decline", style: .cancel) {
            print("hide")
        }
        let descriptionFont = ManenoPopupVC.descriptionStyle(for: .popup, isPhone: UIDevice.current.userInterfaceIdiom == .phone)
        let descriptionStr = NSMutableAttributedString(string: "Adam Sand",
                                                       attributes: [NSAttributedString.Key.underlineStyle: NSUnderlineStyle.thick.rawValue,
                                                                                    NSAttributedString.Key.font : descriptionFont])
        let suffixString = NSAttributedString(string: " suggests to read together Today at 13:46",
                                              attributes: [NSAttributedString.Key.font : descriptionFont])
        descriptionStr.append(suffixString)
        
        let popupVC = ManenoPopupVC(attributedDescription: descriptionStr, style: .popup,
                                    actions: [acceptAction, declineAction], buttonDirection: .horizontal)
        popupVC.colorScheme = .dynamic
        let (popupContainerSize, maxSize) = popupVC.calculatePrefferebleContentSize()
        popupVC.preferredContentSize = popupContainerSize ?? maxSize
        popupVC.modalPresentationStyle = .popover

        return popupVC
    }
    
    public class func shareCoinsPopupVC(_ leftAction: (target: Any, selector: Selector), rightAction: (target: Any, selector: Selector)) -> ManenoPopupVC {
        let title = "Do you want to give more coint to Peter?"
        let description = "Can be earned  during XX reading time"

        let okAction = ManenoPopupAction(title: "Transfer coins", style: .pink) {
            print("Transfer coins")
        }
        let coinsButton = ManenoDoubleSideButton.manenoButton(with: .coins)
        coinsButton.addLeftTarget(leftAction.target, action: leftAction.selector, for: .touchUpInside)
        coinsButton.addRightTarget(rightAction.target, action: rightAction.selector, for: .touchUpInside)

        let popupVC = ManenoPopupVC(title: title, description: description, style: .userPic, actions: [okAction], customViews: [coinsButton])
        popupVC.url = URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci")
        popupVC.colorScheme = .light
        
        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext
        return popupVC
    }
    
    public class func createIslandPopupVC(with image: UIImage?) -> ManenoPopupVC {
        let title = "Cool! You have read a lot of stories already."
        let description = "Stories reside in your memory but you must create a space for the conservation of stories to make sure they do not go to waste if the evil moleman is succesful in his endeavor to destroy all books"
        let createAction = ManenoPopupAction(title: "Create an island", style: .pink) {
            print("Create an island")
        }
        
        let popupVC = ManenoPopupVC(title: title, description: description, style: .simpleImage, actions: [createAction])
        popupVC.image = image
        popupVC.colorScheme = .light

        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    public class func loseProgressPopupVC() -> ManenoPopupVC {
        let title = "Are you sure you would like to leave the event? You will lose your progress"
        let goBackAction = ManenoPopupAction(title: "Go back", style: .pink) {
            print("hide popup")
        }
        
        let leaveEventAction = ManenoPopupAction(title: "Yes, Leave the event", style: .cancel) {
            print("leave popup")
        }
        
        let popupVC = ManenoPopupVC(title: title, description: nil, style: .default, actions: [goBackAction, leaveEventAction], hapticType: .notification(.warning))
        popupVC.image = UIImage.Alert.manenoAlarm
        popupVC.colorScheme = .light

        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC
    }
    
    public class func parentAuthPopupVC() -> ManenoPopupVC {
        let title = "Parent authorization is required"
        let description = "Ask your parent to enter a password"

        let okAction = ManenoPopupAction(title: "Authorize", style: .pink) {
            print("authorize")
        }
        let emialFormItem           = FormItemView(frame: CGRect(origin: .zero, size: FormItemView.defaultSize))
//        emialFormItem.validator     = EmailValidatorExample() //validator increase popupHeight
        emialFormItem.configuration = FormItemConfiguration.emailConfig
        
        let passwordFormItem        = FormItemView(frame: CGRect(origin: .zero, size: FormItemView.defaultSize))
        passwordFormItem.configuration = FormItemConfiguration.passwordConfig

        let popupVC = ManenoPopupVC(title: title, description: description, style: .default, actions: [okAction], textFields: [emialFormItem, passwordFormItem])
        popupVC.image = UIImage.Alert.manenoLock
        popupVC.colorScheme = .light

        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext
        return popupVC
    }
    
    public class func lockPopupVC() -> ManenoPopupVC {
        let title = "Congrats! Chapter IV"
        let description = "\"Converse the stories\" is unlocked now!"

        let okAction = ManenoPopupAction(title: "Ok, thank you!", style: .pink) {
            print("hide popup")
        }
        
        let popupVC = Self.darkPopupVC(title: title, description: description, image: UIImage.Alert.manenoLock, actions: [okAction])
        return popupVC
    }
    
    public class func darkPopupVC(title: String, description: String, image: UIImage?, actions: [ManenoPopupAction]) -> ManenoPopupVC {
        let popupVC = ManenoPopupVC(title: title, description: description, style: .default, actions: actions, hapticType: .notification(.warning))
        popupVC.image = image
        popupVC.colorScheme = .dark

        popupVC.modalTransitionStyle = .crossDissolve
        popupVC.modalPresentationStyle = .overCurrentContext

        return popupVC

    }
}
