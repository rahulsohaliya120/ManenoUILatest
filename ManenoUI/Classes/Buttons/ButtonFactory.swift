//
//  ButtonFactory.swift
//  ManenoUI
//
//  Created by Evgeniya on 04.06.2021.
//

import UIKit
import ManenoAccessibility

extension ManenoImageNode {
    public enum ManenoStyleType {
        case like
        case bookmark
    }
    
    public enum SizeConstants {
        static let buttonSize = CGSize(width: buttonWidth,
                                       height: buttonWidth)
        static var buttonWidth : CGFloat { 36.0 * FontMetrics.scaler }
    }
    
    
    public static func animatedImageNode(_ buttonType: ManenoStyleType) -> ManenoImageNode {
        switch buttonType {
        case .like:
            let favoriteButton = ManenoImageNode(size: SizeConstants.buttonSize)
            favoriteButton.animationType = .bottomMoveAndFade
            favoriteButton.shadowOpacity = 0.3
            favoriteButton.shadowRadius  = 5.0
            favoriteButton.shadowOffset  = CGSize(width: 2, height: 5)
            favoriteButton.shadowColor   = UIColor.color(from: "#345B6F").cgColor

            favoriteButton.image         = UIImage.Others.manenoHeartDeselect
            favoriteButton.selectedImage = UIImage.Others.manenoHeart
            favoriteButton.color = .manenoBgSolitude

            return favoriteButton
            
        case .bookmark:
            let bookmarkButton = ManenoImageNode(size: SizeConstants.buttonSize)
            
            bookmarkButton.selectedImage = UIImage.Others.manenoBookmark
            bookmarkButton.image         = UIImage.Others.manenoBookmarkDeselect
            bookmarkButton.animationType = .bottomMoveAndFade
            bookmarkButton.shadowOpacity = 0.3
            bookmarkButton.shadowRadius  = 5.0
            bookmarkButton.shadowOffset  = CGSize(width: 2, height: 5)
            bookmarkButton.shadowColor   = UIColor.color(from: "#345B6F").cgColor
            bookmarkButton.color = .manenoBgSolitude
            
            return bookmarkButton
        }
    }
}


extension ManenoDoubleSideButton {
    public enum ManenoReadingBarType {
        case play
        case forward
        case backward
        case sleepTimer
        case speedLarge
        
        case narration

        case music
        case coins
        case duration
    }
    
    public static func manenoButton(with buttonType: ManenoReadingBarType) -> ManenoDoubleSideButton {
        switch buttonType {
        case .play:
            return playBarButton()

        case .backward:
            return backwardBarButton()

        case .forward:
            return forwardBarButton()

        case .sleepTimer:
            return sleepTimerBarButton()
            
        case .speedLarge:
            return speedLargeButton()
            
        case .narration:
            return narrationButton()
            
        case .music:
            return musicBarButton()
            
        case .coins:
            return coinsButton()
            
        case .duration:
            return durationButton()
        }
    }
    
    private static func durationButton() -> ManenoDoubleSideButton {
        let doubleSideControlButton     = ManenoDoubleSideButton(style: .textField)
        doubleSideControlButton.text    = "30 min"
        doubleSideControlButton.spacing = 16
        doubleSideControlButton.backgroundColor = .v2_manenoBlue
        doubleSideControlButton.color = .v2_manenoTextPrimary
        doubleSideControlButton.contentInsets = UIEdgeInsets(top: 4, left: 0, bottom: 4, right: 0)
        
        doubleSideControlButton.setLeftImage(.Fill.manenoCoinsMinus, for: .normal)
        doubleSideControlButton.setRightRightImage(.Fill.manenoCoinsPlus, for: .normal)
        return doubleSideControlButton
    }

    private static func coinsButton() -> ManenoDoubleSideButton {
        let doubleSideControlButton = ManenoDoubleSideButton(style: .textField)
        doubleSideControlButton.text = "5 coins"
        doubleSideControlButton.spacing = 24
        doubleSideControlButton.backgroundColor = .v2_manenoBlue
        doubleSideControlButton.color = .v2_manenoTextPrimary
        doubleSideControlButton.contentInsets = UIEdgeInsets(top: 4, left: 90, bottom: 4, right: 90)
        doubleSideControlButton.imageSize = CGSize(width: 56, height: 56)
        
        doubleSideControlButton.setLeftImage(.Fill.manenoCoinsMinus, for: .normal)
        doubleSideControlButton.setRightImage(.Colored.manenoCoins, for: .normal)
        doubleSideControlButton.setRightRightImage(.Fill.manenoCoinsPlus, for: .normal)
        return doubleSideControlButton
    }
    
    private static func narrationButton() -> ManenoDoubleSideButton {
        let doubleSideControlButton = ManenoDoubleSideButton()
        doubleSideControlButton.text = "Narration"
        doubleSideControlButton.spacing = 12
        
        doubleSideControlButton.setLeftImage(.Dashboard.manenoVolume, for: .normal)
        doubleSideControlButton.setRightImage(.Fill.manenoPause, for: .normal)
        doubleSideControlButton.setRightImage(.Fill.manenoPlay, for: .selected)
        return doubleSideControlButton
    }
    
    private static func speedLargeButton() -> ManenoDoubleSideButton {
        let doubleSideControlButton  = ManenoDoubleSideButton()
        doubleSideControlButton.text = "Reading speed x1"
        doubleSideControlButton.contentInsets = UIEdgeInsets(top:    CGFloat(8.0).scaled(),
                                         left:   CGFloat(12.0).scaled(),
                                         bottom: CGFloat(8.0).scaled(),
                                         right:  CGFloat(12.0).scaled())

        doubleSideControlButton.setLeftLeftImage(.manenoButtonMinus, for: .normal)
        doubleSideControlButton.setLeftImage(.Dashboard.manenoSpeed, for: .normal)
        doubleSideControlButton.setRightImage(.manenoButtonPlus, for: .normal)
        return doubleSideControlButton
    }
    
    private static func playBarButton() -> ManenoDoubleSideButton {
        let btn = ManenoDoubleSideButton()
        btn.setLeftImage(.Colored.manenoPlay, for: .normal)

        return btn
    }
    
    private static func sleepTimerBarButton() -> ManenoDoubleSideButton {
        let sleepButton  = ManenoDoubleSideButton()
        sleepButton.text = "Sleep Timer"
        
        sleepButton.setLeftImage(.Fill.manenoSleep, for: .normal)
        return sleepButton
    }
    
    private static func backwardBarButton() -> ManenoDoubleSideButton {
        let backwardBarButton  = ManenoDoubleSideButton()
        backwardBarButton.text = "15 s"
        backwardBarButton.contentInsets = UIEdgeInsets(top:    CGFloat(8.0).scaled(),
                                                       left:   CGFloat(20.0).scaled(),
                                                       bottom: CGFloat(8.0).scaled(),
                                                       right:  CGFloat(20.0).scaled())
        
        backwardBarButton.setLeftImage(.Fill.manenoArrowLeft, for: .normal)
        return backwardBarButton
    }
    
    private static func forwardBarButton() -> ManenoDoubleSideButton {
        let forwardBarButton  = ManenoDoubleSideButton()
        forwardBarButton.text = "15 s"
        forwardBarButton.contentInsets = UIEdgeInsets(top:    CGFloat(8.0).scaled(),
                                                      left:   CGFloat(20.0).scaled(),
                                                      bottom: CGFloat(8.0).scaled(),
                                                      right:  CGFloat(20.0).scaled())
        
        forwardBarButton.setRightImage(.Fill.manenoArrowRight, for: .normal)
        return forwardBarButton
    }
    
    private static func musicBarButton() -> ManenoDoubleSideButton {
        let doubleSideControlButton  = ManenoDoubleSideButton()
        doubleSideControlButton.text = "Music"
        doubleSideControlButton.spacing = 13

        doubleSideControlButton.setLeftImage(.Fill.manenoPlay, for: .normal)
        doubleSideControlButton.setRightImage(.Dashboard.manenoMusic, for: .normal)
        return doubleSideControlButton
    }

}


extension UIButton {
    public enum ManenoColorStyle {
        case light
        case dark
    }
    
    public enum ManenoStyleType {
        //UIButton
        case clearAll
        case seeAll
        case howTo
        
        //BaseShapeButton
        case back
        case mute
        case dropdown
        case outline
        case custom(DefaultButtonConfiguration)
        case heart
        
        //RoundedButton
        case acceptCall
        case add
        case declineCall
        case close
        case closeWhite
        case question
        case check
        case checkWhiteGreen
        case circleMute
        case number
        case numberWhiteBlue(isCompact: Bool)
        case numberOrangeWhite(isCompact: Bool)
        case darkPlay
        case lightPlay
        case swipeNext
        case edit
        case editGray

        case shop(title: String?, style: ManenoColorStyle = .light)
        case bag(title: String?, style: ManenoColorStyle = .dark)
        case dances(title: String?, style: ManenoColorStyle = .dark)
    }
    
    public static func manenoButton(with buttonType: ManenoStyleType, isPhone: Bool = false) -> UIButton {
        switch buttonType {
        case .clearAll:
            return buttonWith(text: "Clear all")
            
        case .seeAll:
            return buttonWith(text: "See all", icon: .manenoButtonArrowNext)
            
        case .howTo:
            return underlineButtonWith(text: "How to?")
            
        case .mute:
            return BaseShapeButton(type: .mute)
            
        case .dropdown:
            return BaseShapeButton(type: .dropdown)
            
        case .outline:
            return BaseShapeButton(type: .outline)
            
        case .custom(let configuration):
            return BaseShapeButton(type: .custom(configuration))
            
        case .heart:
                let configuration = BaseShapeButtonConfiguration(gradientDirection: .topToBottom, gradientColors: [.v2_manenoWhite, .v2_manenoWhite], preferredFont: isPhone ? ManenoTextStyle.subheading2.font : ManenoTextStyle.subheading1.font, fontColor: .v2_manenoRed, borderColor: .clear)
                let btn = HeartButton(frame: CGRect(origin: .zero, size: isPhone ? CGSize(width: 43, height: 43) : CGSize(width: 43, height: 43)), configuration: configuration)
            btn.setTitle("5", for: .normal)
            return btn
            
        case .back:
            return BaseShapeButton(type: .back)
            
        case .acceptCall:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
            btn.backgroundColor = .v2_manenoGreenContrast
            btn.setImage(UIImage.Colored.manenoAcceptCall, for: .normal)
            return btn
            
        case .add:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
            btn.backgroundColor = .v2_manenoGreenContrast
            btn.setImage(UIImage.Colored.manenoAdd, for: .normal)
            return btn
            
        case .close:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
            btn.backgroundColor = .v2_manenoRed
            btn.setImage(UIImage.Colored.manenoClose, for: .normal)
            return btn
            
        case .question:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 51, height: 51)))
            btn.backgroundColor = .v2_manenoGreenContrast
            btn.setImage(UIImage.Colored.manenoQuestion, for: .normal)
            return btn
            
        case .declineCall:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
            btn.backgroundColor = .v2_manenoRed
            btn.setImage(UIImage.Colored.manenoCancelCall, for: .normal)
            return btn
            
        case .check:
            return checkmarkButton()
        case .checkWhiteGreen:
            return checkmarkButton()
            
        case .circleMute:
            return circleMuteButton()
            
        case .number:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
            btn.setTitle("0", for: .normal)
            btn.setTitleColor(UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite), for: .normal)
            btn.titleLabel?.font = ManenoTextStyle.paragraphBold1.font
            btn.backgroundColor = .v2_manenoRed
            btn.layer.borderWidth = 2.0
            btn.layer.borderColor = UIColor.v2_manenoBlue.cgColor
            btn.clipsToBounds     = true

            return btn
            
        case .numberWhiteBlue(let isCompact):
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 43, height: 43)))
            btn.setTitle("0", for: .normal)
            btn.setTitleColor(UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite), for: .normal)
            btn.titleLabel?.font = isCompact ? ManenoTextStyle.subheading5.font : ManenoTextStyle.button1.font
            btn.backgroundColor = .v2_manenoBlueDark
            btn.layer.borderWidth = 2.0
            btn.layer.borderColor = UIColor.v2_manenoWhite.cgColor
            btn.clipsToBounds     = true

            return btn
            
        case .numberOrangeWhite(let isCompact):
            let size = isCompact ? CGSize(width: 22, height: 22) : CGSize(width: 36, height: 36)
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: size))
            btn.setTitle("0", for: .normal)
            btn.setTitleColor(UIColor.dynamicColor(lightColor: .v2_manenoOrange, darkColor: .v2_manenoOrange), for: .normal)
            btn.titleLabel?.font = isCompact ? ManenoTextStyle.subheading5.font : ManenoTextStyle.subheading3.font
            btn.backgroundColor = .v2_manenoWhite
            btn.layer.borderWidth = 0.0
            btn.layer.borderColor = UIColor.v2_manenoWhite.cgColor
            btn.clipsToBounds     = true
            btn.layer.shadowColor = UIColor.v2_manenoVioletDark.cgColor
            btn.layer.shadowRadius = 20
            btn.layer.shadowOpacity = 1
            btn.layer.shadowOffset = .zero

            return btn
            
        case .darkPlay:
            return playButton(isDark: true)
            
        case .lightPlay:
            return playButton(isDark: false)
            
        case .swipeNext:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 48, height: 48)))
            btn.backgroundColor = .v2_manenoWhite
            btn.setImage(UIImage.Colored.manenoSwipe, for: .normal)
            
            return btn
            
        case .shop (let title, let style):
                let img = isPhone ? UIImage.Function.manenoShop?.scaleImage(to: CGSize(width: 40, height: 36.5)) : UIImage.Function.manenoShop?.scaleImage(to: CGSize(width: 70, height: 62.5))
            let shopButton = RoundedButton.roundedButton(with: img,
                                                         title: title,
                                                         size: isPhone ? CGSize(width: 60, height: 60) : CGSize(width: 140, height: 140),
                                                         additionalEdge: .zero,
                                                         fontType: isPhone)
            if style == .light {
                shopButton.setBorder(UIColor.v2_manenoBlueLight.withAlphaComponent(0.3), for: .normal, isPhone: isPhone)
                shopButton.backgroundColor = .v2_manenoWhite
                shopButton.setTitleColor(.v2_manenoBlueDark, for: .normal)
            } else {
                shopButton.setBorder(UIColor.v2_manenoBlueLight.withAlphaComponent(0.3), for: .normal, isPhone: isPhone)

                shopButton.backgroundColor = .v2_manenoGreyDark2
            }
            if title != nil {
                shopButton.centerVertically(padding: isPhone ? -5 : 0, top: isPhone ? 25 : 35)
            } else {
                shopButton.centerVertically(padding: isPhone ? -5 : 0, top: isPhone ? 0 : 0)
            }
              
            return addShadow(to: shopButton)
            
        case .bag (let title, let style):
                let img = isPhone ? UIImage.Function.manenoBag?.scaleImage(to: CGSize(width: 31.1, height: 32.8)) : UIImage.Function.manenoBag?.scaleImage(to: CGSize(width: 54, height: 58))
            let bagButton = RoundedButton.roundedButton(with: img,
                                                        title: title,
                                                        size: isPhone ? CGSize(width: 60, height: 60) : CGSize(width: 140, height: 140),
                                                        additionalEdge: .zero,
                                                        fontType: isPhone)
            if style == .light {
                bagButton.setBorder(.v2_manenoBlueLight, for: .selected, isPhone: isPhone)
                bagButton.setBorder(UIColor.v2_manenoBlueLight.withAlphaComponent(0.3), for: .normal, isPhone: isPhone)
                bagButton.backgroundColor = .v2_manenoWhite
                bagButton.setTitleColor(.v2_manenoBlueDark, for: .normal)
            } else {
                bagButton.setBorder(.v2_manenoBlueLight, for: .selected, isPhone: isPhone)
                bagButton.setBorder(UIColor.v2_manenoBlueLight.withAlphaComponent(0.3), for: .normal, isPhone: isPhone)

                bagButton.backgroundColor = .v2_manenoGreyDark2
            }
            if title != nil {
                bagButton.centerVertically(padding: isPhone ? -5 : 6,top: isPhone ? 25 : 45)
            } else {
                bagButton.centerVertically(padding: isPhone ? -5 : 6,top: isPhone ? 0 : 0)
            }
            return addShadow(to: bagButton)

        case .dances(let title, let style):
                let img = isPhone ? UIImage.Function.manenoDances?.scaleImage(to: CGSize(width: 36.5, height: 36.5)) : UIImage.Function.manenoDances?.scaleImage(to: CGSize(width: 62.5, height: 62.5))
            let dancesButton = RoundedButton.roundedButton(with: img,
                                                         title: title,
                                                         size: isPhone ? CGSize(width: 60, height: 60) : CGSize(width: 140, height: 140),
                                                         additionalEdge: .zero,
                                                         fontType: isPhone)
            if style == .light {
                dancesButton.setBorder(UIColor.v2_manenoBlueLight.withAlphaComponent(0.3), for: .normal, isPhone: isPhone)
                dancesButton.backgroundColor = .v2_manenoWhite
                dancesButton.setTitleColor(.v2_manenoBlueDark, for: .normal)
            } else {
                dancesButton.setBorder(UIColor.v2_manenoBlueLight.withAlphaComponent(0.3), for: .normal, isPhone: isPhone)

                dancesButton.backgroundColor = .v2_manenoGreyDark2
            }
            if title != nil {
                dancesButton.centerVertically(padding: isPhone ? -5 : 0, top: isPhone ? 25 : 35)
            } else {
                dancesButton.centerVertically(padding: isPhone ? -5 : 0, top: isPhone ? 0 : 0)
            }

            return addShadow(to: dancesButton)
            
        case .edit:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
            btn.backgroundColor = .v2_manenoWhite
            btn.setImage(UIImage.Colored.manenoEdit, for: .normal)
            return btn
            
        case .editGray:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
            btn.backgroundColor = .clear
            btn.setImage(UIImage.Colored.manenoEditGray, for: .normal)
            return btn
            
        case .closeWhite:
            let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 42, height: 42)))
            btn.backgroundColor = .clear
            btn.setImage(UIImage.Colored.manenoCloseWhite, for: .normal)
            return addShadow(to: btn)
        }
    }
    
    public static func playButton(isDark: Bool) -> RoundedButton {
        let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 47, height: 47)))
        btn.backgroundColor   = isDark ? .v2_manenoGreyDark2 : .v2_manenoWhite
        btn.layer.borderWidth = 2.0
        btn.layer.borderColor = UIColor.v2_manenoGreyMuted.cgColor
        btn.clipsToBounds     = true
        btn.setImage(UIImage.Colored.manenoPlay, for: .normal)
        return btn
    }
    
    @objc public static func toggleButton(isDark: Bool) -> RoundedButton {
        let btn = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 47, height: 47)))
        btn.backgroundColor   = isDark ? .v2_manenoGreyDark2 : .v2_manenoWhite
        btn.layer.borderWidth = 2.0
        btn.layer.borderColor = UIColor.v2_manenoGreyMuted.cgColor
        btn.clipsToBounds     = true
        btn.setImage(UIImage.Fill.manenoPlay, for: .normal)
        btn.setImage(UIImage.Fill.manenoPause, for: .selected)
        return btn
    }
    
    static func circleMuteButton() -> RoundedButton {
        let frame = CGRect(origin: .zero, size: CGSize(width: 51, height: 51))
        let btn = RoundedButton(frame: frame)
        btn.showShadow = true
        btn.clipsToBounds = true
        
        let imgSize          = UIImage.Colored.manenoUnmute?.size ?? .zero
        let topOrigin       = CGPoint(x: (frame.width - imgSize.width) / 2, y: (frame.height - imgSize.height) / 2)
        let backgroundImage = UIImage.image(frame: frame, color: .v2_manenoBlueLight)
        
        if let manenoButtonUnmute = UIImage.Colored.manenoUnmute {
            let muteImage  = backgroundImage?.mergeImage(topImage: manenoButtonUnmute,
                                                         initialFrame: frame,
                                                         topImageFrame: CGRect(origin: topOrigin, size: imgSize),
                                                         blendMode: .normal)
            btn.setBackgroundImage(muteImage, for: .normal)
        }

        if let manenoButtonMute = UIImage.Colored.manenoMute {
            let muteImage  = backgroundImage?.mergeImage(topImage: manenoButtonMute,
                                                         initialFrame: frame,
                                                         topImageFrame: CGRect(origin: topOrigin, size: imgSize),
                                                         blendMode: .normal)
            btn.setBackgroundImage(muteImage, for: .selected)
        }
        return btn
    }
    
    static func checkmarkButton() -> RoundedButton {
        let frame = CGRect(origin: .zero, size: CGSize(width: 51, height: 51))
        let btn = RoundedButton(frame: frame)
        btn.layer.borderWidth = 2.0
        btn.layer.borderColor = UIColor.v2_manenoBlue.cgColor
        btn.clipsToBounds     = true
        
        
        let imgSize         = UIImage.Colored.manenoCheckmark?.size ?? .zero
        let topOrigin       = CGPoint(x: (frame.width - imgSize.width) / 2, y: (frame.height - imgSize.height) / 2)
        let backgroundImage = UIImage.image(frame: frame, color: .v2_manenoGreenContrast)
        
        if let manenoButtonCheckmark = UIImage.Colored.manenoCheckmark {
            let checkmarkImage  = backgroundImage?.mergeImage(topImage: manenoButtonCheckmark,
                                                              initialFrame: frame,
                                                              topImageFrame: CGRect(origin: topOrigin, size: imgSize),
                                                              blendMode: .normal)
            btn.setBackgroundImage(checkmarkImage, for: .selected)
        }
        btn.setBackgroundImage(nil, for: .normal)
        return btn
    }
    
    static func checkmarkButtonWhiteGreen() -> RoundedButton {
        let frame = CGRect(origin: .zero, size: CGSize(width: 32, height: 32))
        let btn = RoundedButton(frame: frame)
        btn.layer.borderWidth = 0.0
        btn.clipsToBounds     = true
        
        
        let imgSize         = UIImage.Colored.manenoCheckmark?.size ?? .zero
        let topOrigin       = CGPoint(x: (frame.width - imgSize.width) / 2, y: (frame.height - imgSize.height) / 2)
        let backgroundImage = UIImage.image(frame: frame, color: .v2_manenoGreen2)
        
        if let manenoButtonCheckmark = UIImage.Colored.manenoCheckmark {
            let checkmarkImage  = backgroundImage?.mergeImage(topImage: manenoButtonCheckmark,
                                                              initialFrame: frame,
                                                              topImageFrame: CGRect(origin: topOrigin, size: imgSize),
                                                              blendMode: .normal)
            btn.setBackgroundImage(checkmarkImage, for: .selected)
        }
        btn.setBackgroundImage(nil, for: .normal)
        return btn
    }
    
    static func buttonWith(text: String, icon: UIImage? = nil) -> UIButton {
        let btn = UIButton()
        btn.setTitle(text, for: .normal)
        btn.setTitleColor(UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite), for: .normal)
        btn.titleLabel?.font = ManenoTextStyle.paragraphBold1.font
        
        if let iconImage = icon {
            btn.setImage(iconImage, for: .normal)
            btn.semanticContentAttribute = .forceRightToLeft
        }
        return btn
    }
    
    static func underlineButtonWith(text: String) -> UIButton {
        let btn = UIButton()
        let attributes = [NSAttributedString.Key.foregroundColor : UIColor.v2_manenoWhite,
                          NSAttributedString.Key.font            : ManenoTextStyle.paragraphBold1.font,
                          NSAttributedString.Key.underlineStyle  : NSUnderlineStyle.single.rawValue] as [NSAttributedString.Key : Any]
        let attString = NSAttributedString.init(string: text, attributes: attributes)
        btn.setAttributedTitle(attString, for: .normal)
        
        return btn
    }
    
    static func addShadow(to button: UIButton) -> UIButton {
        button.layer.shadowColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.15).cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 6)
        button.layer.shadowOpacity = 1.0
        button.layer.shadowRadius = 6.0
        button.layer.masksToBounds = false
        
        return button
    }
}
