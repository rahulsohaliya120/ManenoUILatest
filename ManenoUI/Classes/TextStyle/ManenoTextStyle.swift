//
//  ManenoTextStyle.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.07.2020.
//

import UIKit
import ManenoAccessibility

public enum ManenoTextStyle {
    //baloo
    case heading1
    case heading2
    case heading3
    case heading4
    case heading5
    case heading6
    
    //v2
    case subheading1
    case subheading2
    case subheading3
    case subheading4
    case subheading5
    case subheading6
    
    case paragraphBold1
    case paragraphBold2
    case paragraphBold3
    case paragraphBold4
    case paragraphBold5
    case paragraphBold6
    case paragraphBold7
    case paragraphBold8
    
    case paragraph1
    case paragraph2
    case paragraph3
    case paragraph4
    case paragraph5
    case paragraph6
    
    case button1
    case button2
    
    case link1
    case link2
    
    case captionBold1
    case captionBold2
    case caption
    case captionSemiBold
    
    case custom(lightColor: UIColor, darkColor: UIColor, font: UIFont)
    
    //MARK: - properties
    
    public var color: UIColor {
        switch self {
        case .paragraphBold3:
            return UIColor.dynamicColor(lightColor: .v2_manenoTextPrimary, darkColor: .v2_manenoWhite)
            
        case .captionBold1:
            return UIColor.dynamicColor(lightColor: .v2_manenoTextSecondary, darkColor: .v2_manenoWhite)
            
        case .captionSemiBold:
            return UIColor.dynamicColor(lightColor: .manenoFireflyColor, darkColor: .manenoGrayTextColor)
            
        case .custom(let customLightColor, let customDarkColor, _):
            return UIColor.dynamicColor(lightColor: customLightColor, darkColor: customDarkColor)
            
        default:
            return UIColor.dynamicColor(lightColor: .manenoFireflyColor, darkColor: .white)
        }
    }
    
    public var font: UIFont {
        let fontSize = self.fontSize()
        switch self {
        case .heading1, .heading2, .heading3, .heading4, .heading5, .heading6, .subheading1, .subheading2, .subheading3, .subheading5, .paragraphBold1, .button1, .button2, .link1, .link2, .captionBold2, .paragraphBold2, .paragraphBold5, .paragraphBold8:
            return .manenoBaloonOrSystem(of: fontSize)

        case .custom(_, _, let customFont):
            return customFont
            
        case .paragraph1, .paragraph2, .paragraph3, .paragraph4, .paragraph5, .paragraph6:
            return .manenoMontserratOrSystem(of: fontSize, weight: .medium)
            
        case .subheading4, .subheading6, .captionSemiBold:
            return .manenoMontserratOrSystem(of: fontSize, weight: .semibold)
            
        case .paragraphBold3, .paragraphBold4, .paragraphBold6, .paragraphBold7, .captionBold1, .caption:
            return .manenoMontserratOrSystem(of: fontSize, weight: .bold)
        }
    }
    
    public func attributes() -> [NSAttributedString.Key : Any] {
        return [NSAttributedString.Key.foregroundColor: color,
                NSAttributedString.Key.font: font]
    }
    
    //MARK: - private
    
    func fontSize() -> CGFloat {
        switch self {
        case .heading1:
            return 64.0
        case .heading2:
            return 38.0
        case .heading3:
            return 42.0
        case .heading4:
            return 34.0
        case .heading5:
            return 30.0
        case .heading6:
            return 25.0
            
        case .subheading1:
            return 28.0
        case .subheading2:
            return 18.0
        case .subheading3:
            return 19.0
        case .subheading4:
            return 19.0
        case .subheading5:
            return 14.0
        case .subheading6:
            return 12.0
            
        case .paragraphBold1:
            return 16.0
        case .paragraphBold2:
            return 12.0
        case .paragraphBold3:
            return 17.0
        case .paragraphBold4:
            return 13.0
        case .paragraphBold5:
            return 9.0
        case .paragraphBold6:
            return 14.0
        case .paragraphBold7:
            return 10.0
        case .paragraphBold8:
            return 9.0
        case .paragraph1:
            return 24.0
        case .paragraph2:
            return 16.0
        case .paragraph3:
            return 10.0
        case .paragraph4:
            return 17.0
        case .paragraph5:
            return 13.0
        case .paragraph6:
            return 9.0
            
        case .button1:
            return 22.0
        case .button2:
            return 15.0
            
        case .link1:
            return 17.0
        case .link2:
            return 15.0
            
        case .captionBold1:
            return 10.0
        case .captionBold2:
            return 7.0
        case .caption:
            return 10.0
        case .captionSemiBold:
            return 14.0
            
        case .custom(_, _, font: let font):
            return font.pointSize
        }
       
    }
    
    public enum CellText {
        case title1
        case title2
        case subtitle1
        case subtitle2
        case libraryBadge
        case counter
        
        public func style() -> ManenoTextStyle {
            switch self {
            case .title1:
                return ManenoTextStyle.custom(lightColor: .white, darkColor: .white, font: UIFont.manenoBaloonOrSystem(of: 17.0))
                
            case .title2:
                return ManenoTextStyle.custom(lightColor: .manenoArapawaColor, darkColor: .manenoArapawaColor, font:  UIFont.manenoBaloonOrSystem(of: 17.0))
                
            case .subtitle1:
                return ManenoTextStyle.custom(lightColor: .white, darkColor: .white, font: .manenoMontserratOrSystem(of: 13.0, weight: .semibold))
                
            case .subtitle2:
                return ManenoTextStyle.custom(lightColor: .manenoArapawaColor, darkColor: .manenoArapawaColor, font: .manenoMontserratOrSystem(of: 13.0, weight: .semibold))
                                
            case .libraryBadge:
                return ManenoTextStyle.custom(lightColor: UIColor.v2_manenoBlueDark, darkColor: UIColor.v2_manenoBlueLight, font: ManenoTextStyle.paragraphBold4.font.scaled())
                
            case .counter:
                return ManenoTextStyle.custom(lightColor: .manenoMaroonFlush, darkColor: .manenoMaroonFlush, font:  UIFont.manenoBaloonOrSystem(of: 17.0).scaled())
            }
        }
    }
    
    public enum Level {
        case saffron
        case dodgerBlue
        case easternBlue
        case white
        case funchsiaPink
        case disable
        
        public func style() -> ManenoTextStyle {
            switch self {
            case .easternBlue:
                return ManenoTextStyle.custom(lightColor: .manenoBgEasternBlue, darkColor: .manenoBgEasternBlue,
                                              font: UIFont.manenoMontserratOrSystem(of: 10.0, weight: .bold))
                
            case .white:
                return ManenoTextStyle.custom(lightColor: .white, darkColor: .white,
                                              font: UIFont.manenoMontserratOrSystem(of: 11.0, weight: .bold))
            case .dodgerBlue:
                return ManenoTextStyle.custom(lightColor: .manenoBgDodgerBlue, darkColor: .manenoBgDodgerBlue,
                                              font: UIFont.manenoMontserratOrSystem(of: 10.0, weight: .bold))
                
            case .saffron:
                return ManenoTextStyle.custom(lightColor: .manenoBgSaffron, darkColor: .manenoBgSaffron,
                                              font: UIFont.manenoMontserratOrSystem(of: 10.0, weight: .bold))
                
            case .funchsiaPink:
                let color = UIColor.color(from: "#E4529B")
                return ManenoTextStyle.custom(lightColor: color, darkColor: color,
                                              font: UIFont.manenoMontserratOrSystem(of: 10.0, weight: .bold))
            case .disable:
                let color = UIColor.color(from: "#B4BEC5")
                return ManenoTextStyle.custom(lightColor: color, darkColor: color,
                                              font: UIFont.manenoMontserratOrSystem(of: 10.0, weight: .bold))
                
            }
        }
        
        public static func style(for level: Int) -> ManenoTextStyle {
            switch level {
            case 1:
                return Level.funchsiaPink.style()
                
            case 2:
                return Level.saffron.style()
                
            case 3:
                return Level.easternBlue.style()
                
            default:
                return Level.dodgerBlue.style()
            }
        }
    }
}
