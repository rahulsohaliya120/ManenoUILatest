//
//  UIColor+ManenoUI.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 20.06.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import UIKit

@objc extension UIColor {
    //dublicate names in assets just to allow use it in storyboards and hex
    private typealias DescriptionData = (name: String, hex: String)

    private enum ColorsData {
        //v2
        static let manenoYellow_v2       = DescriptionData("manenoUI_color_yellow", "#EFD43D")
        static let manenoYellow5         = DescriptionData("manenoUI_color_yellow5", "#FFB400")

        static let manenoBlueDark        = DescriptionData("manenoUI_color_manenoBlueDark", "#165B95")
        static let manenoBlueLight       = DescriptionData("manenoUI_color_manenoBlueLight", "#38A6DE")
        static let manenoBlue            = DescriptionData("manenoUI_color_manenoBlue", "#E2F3FF")
        static let manenoBlue2           = DescriptionData("manenoUI_color_manenoBlue2", "#AED5F1")
        
        static let manenoVioletDark     = DescriptionData("manenoUI_color_manenoVioletDark", "#1E0D6C")
        static let manenoVioletLight    = DescriptionData("manenoUI_color_manenoVioletLight", "#9A52BB")
        
        static let manenoBackgroundDark = DescriptionData("manenoUI_color_manenoBackgroundDark", "#0C3043")
        static let manenoBackgroundLight  = DescriptionData("manenoUI_color_manenoBackgroundLight", "#F2F9FF")
        static let manenoBackgroundLight2  = DescriptionData("manenoUI_color_manenoBackgroundLight2", "#F5FAFF")
        static let manenoBackgroundCloudsTransition = DescriptionData("manenoUI_backgroundColor_clouds_transition", "#EBF5FF")
        static let manenoBackgroundCloudsTransitionGradientEnd = DescriptionData("manenoUI_backgroundColor_top_clouds_transition_gradient_end", "#D9ECFF")
        static let manenoBackgroundCloudsTransitionGradientStart = DescriptionData("manenoUI_backgroundColor_top_clouds_transition_gradient_start", "#F9FBFF")
        
        static let manenoGreyMuted       = DescriptionData("manenoUI_color_manenoGreyMuted", "#9AB3C2")
        static let manenoGreyDark        = DescriptionData("manenoUI_color_manenoGreyDark", "#3D7897")
        static let manenoGreyDark2       = DescriptionData("manenoUI_color_manenoGreyDark2", "#124A67")
        
        static let manenoTextPrimary     = DescriptionData("manenoUI_color_manenoTextPrimary", "#01324B")
        static let manenoTextSecondary   = DescriptionData("manenoUI_color_manenoTextSecondary", "#345B6F")
        static let manenoAliceBlueText   = DescriptionData("manenoUI_color_text_alice_blue", "#F3F9FF")
        
        static let manenoGreenContrast   = DescriptionData("manenoUI_color_manenoGreenContrast", "#00B14B")
        static let manenoGreen2   = DescriptionData("manenoUI_color_manenoGreen2", "#27AE60")
        static let manenoGreenLight      = DescriptionData("manenoUI_color_manenoGreenLight", "#4DB984")
        static let manenoGreenLight2     = DescriptionData("manenoUI_color_manenoGreenLight2", "#81E4AB")
        
        static let manenoSail     = DescriptionData("manenoUI_color_Sail", "#B5DEFB")
        static let manenoOrange     = DescriptionData("manenoUI_color_orange", "#D75A1A")
        static let manenoRed   = DescriptionData("manenoUI_color_red", "#E44070")
        static let manenoOrangeCloud         = DescriptionData("manenoUI_color_orange_cloud", "#FA7C3D")
        
        //buttons
        static let manenoCrimson             = DescriptionData("manenoUI_button_crimson_color", "#C5114D")
        static let manenoCeriseRed           = DescriptionData("manenoUI_button_ceriseRed_color", "#D5246A")
        static let manenoMaroonFlush         = DescriptionData("manenoUI_button_maroonFlush_color", "#CB1E5C")
        static let manenoVanillaIce         = DescriptionData("manenoUI_vanillaIce", "#EECDDC")
        static let manenoButtonShadow        = DescriptionData("manenoUI_button_shadow_color", "#3B6E8A")
        static let manenoButtonTextColor     = DescriptionData("manenoUI_button_color", "#F0F0F0")
        static let manenoSweetCornaColor     = DescriptionData("manenoUI_button_sweet_corna", "#F8DB89")
        static let manenoFuelYellowColor     = DescriptionData("manenoUI_button_fuel_yellow", "#EFB531")
        static let manenoArapawaColor        = DescriptionData("manenoUI_button_arapawa", "#1D0C6B")
        static let manenoButtonDisabledColor = DescriptionData("manenoUI_button_disabled_color", "#F0EFF5")
        static let manenoButtonDisabledTitleColor = DescriptionData("manenoUI_button_disabled_title_color", "#B8BDC2")
        static let manenoSaffron             = DescriptionData("manenoUI_button_saffron", "#F5C826")
        static let manenoGrayChateau         = DescriptionData("manenoUI_button_gray_chateau", "#97A2AB")
        static let manenoBlizzardBlue        = DescriptionData("manenoUI_button_blizzard_blue", "#ACDCF2")
        static let manenoDodgerBlue          = DescriptionData("manenoUI_button_dodger_blue", "#2CAEF8")
        static let manenoEasternBlue         = DescriptionData("manenoUI_button_eastern_blue", "#15A1A1")
        
        //text
        static let manenoFireflyColor        = DescriptionData("manenoUI_button_firefly_color", "#102134")
        static let manenoFirefly1Color       = DescriptionData("manenoUI_button_firefly1_color", "#DFDAF5")
        static let manenoSystemTextColor     = DescriptionData("manenoUI_system_text_color", "#102134")
        static let manenoGrayTextColor       = DescriptionData("manenoUI_text_gray_color", "#97A2AB")

        //backgrounds
        static let manenoBlueZodiac        = DescriptionData("manenoUI_bg_blue_zodiac", "#121F49")
        static let manenoBgBunting         = DescriptionData("manenoUI_bg_bunting", "#132049")
        
        static let manenoElephant          = DescriptionData("manenoUI_bg_elephant", "#0C3044")
        static let manenoBlackPearl        = DescriptionData("manenoUI_bg_black_pearl", "#05141C")
        
        static let manenoIndigo            = DescriptionData("manenoUI_bg_indigo", "#4B6FBE")
        static let manenoAzure             = DescriptionData("manenoUI_bg_azure", "#3B59B5")
        static let manenoGovernor          = DescriptionData("manenoUI_bg_governor_bay", "#2C4CB0")
        
        static let manenoSolitude          = DescriptionData("manenoUI_bg_solitude", "#E8F3FE")
        static let manenoWhiteIce          = DescriptionData("manenoUI_bg_white_ice", "#E5F3FB")
        
        static let manenoDenim             = DescriptionData("manenoUI_bg_denim", "#1180BF")
        static let manenoCuriousBlue       = DescriptionData("manenoUI_bg_curious_blue", "#2FA0DA")
        static let manenoPictionBlue       = DescriptionData("manenoUI_bg_picton_blue", "#32A3DD")
        
        static let manenoDaisyBush         = DescriptionData("manenoUI_bg_daisy_bush", "#3625A2")
        static let manenoFunchsiaPink      = DescriptionData("manenoUI_bg_funchsia_pink", "#B755A3")
        static let manenoSeaPink           = DescriptionData("manenoUI_bg_sea_pink", "#EDA7AE")
        
        static let manenoTabBarGrey        = DescriptionData("manenoUI_bg_tabbar_grey", "#F5FAFE")
    }
    
    //MARK: - public new
    @objc public static let v2_manenoWhite           = UIColor.white
    @objc public static let v2_manenoRed             = UIColor.color(from: ColorsData.manenoMaroonFlush)
    @objc public static let v2_manenoLightRed        = UIColor.color(from: ColorsData.manenoVanillaIce)
    @objc public static let v2_manenoYellow          = UIColor.color(from: ColorsData.manenoYellow_v2)
    @objc public static let v2_manenoYellow5         = UIColor.color(from: ColorsData.manenoYellow5)
    @objc public static let v2_manenoBlueDark        = UIColor.color(from: ColorsData.manenoBlueDark)
    @objc public static let v2_manenoBlueLight       = UIColor.color(from: ColorsData.manenoBlueLight)
    @objc public static let v2_manenoBlue            = UIColor.color(from: ColorsData.manenoBlue)
    @objc public static let v2_manenoBlue2           = UIColor.color(from: ColorsData.manenoBlue2)
    @objc public static let v2_manenoVioletLight     = UIColor.color(from: ColorsData.manenoVioletLight)
    @objc public static let v2_manenoVioletDark      = UIColor.color(from: ColorsData.manenoVioletDark)
    @objc public static let v2_manenoBackgroundLight = UIColor.color(from: ColorsData.manenoBackgroundLight)
    @objc public static let v2_manenoBackgroundLight2 = UIColor.color(from: ColorsData.manenoBackgroundLight2)
    @objc public static let v2_manenoBackgroundDark  = UIColor.color(from: ColorsData.manenoBackgroundDark)
    @objc public static let v2_manenoBackgroundCloudsTransition  = UIColor.color(from: ColorsData.manenoBackgroundCloudsTransition)
    @objc public static let v2_manenoBackgroundCloudsTransitionGradientEnd = UIColor.color(from: ColorsData.manenoBackgroundCloudsTransitionGradientEnd)
    @objc public static let v2_manenoBackgroundCloudsTransitionGradientStart = UIColor.color(from: ColorsData.manenoBackgroundCloudsTransitionGradientStart)
    @objc public static let v2_manenoGreyMuted       = UIColor.color(from: ColorsData.manenoGreyMuted)
    @objc public static let v2_manenoGreyDark        = UIColor.color(from: ColorsData.manenoGreyDark)
    @objc public static let v2_manenoGreyDark2       = UIColor.color(from: ColorsData.manenoGreyDark2)
    @objc public static let v2_manenoTextPrimary     = UIColor.color(from: ColorsData.manenoTextPrimary)
    @objc public static let v2_manenoTextSecondary   = UIColor.color(from: ColorsData.manenoTextSecondary)
    @objc public static let v2_manenoGreenContrast   = UIColor.color(from: ColorsData.manenoGreenContrast)
    @objc public static let v2_manenoAliceBlueText   = UIColor.color(from: ColorsData.manenoAliceBlueText)
    @objc public static let v2_manenoGreenLight      = UIColor.color(from: ColorsData.manenoGreenLight)
    @objc public static let v2_manenoGreenLight2     = UIColor.color(from: ColorsData.manenoGreenLight2)
    @objc public static let v2_manenoSail            = UIColor.color(from: ColorsData.manenoSail)
    @objc public static let v2_manenoOrange          = UIColor.color(from: ColorsData.manenoOrange)
    @objc public static let v2_manenoOrangeCloud     = UIColor.color(from: ColorsData.manenoOrangeCloud)
    @objc public static let v2_manenoGreen2          = UIColor.color(from: ColorsData.manenoGreen2)
    @objc public static let v2_manenoRed2          = UIColor.color(from: ColorsData.manenoRed)
    
    //MARK: - public
    public static let manenoCrimson         = UIColor.color(from: ColorsData.manenoCrimson)
    public static let manenoCeriseRed       = UIColor.color(from: ColorsData.manenoCeriseRed)
    public static let manenoMaroonFlush     = UIColor.color(from: ColorsData.manenoMaroonFlush)
    public static let manenoButtonShadow    = UIColor.color(from: ColorsData.manenoButtonShadow)
    public static let manenoButtonTextColor = UIColor.color(from: ColorsData.manenoButtonTextColor)
    
    public static let manenoSweetCornaColor     = UIColor.color(from: ColorsData.manenoSweetCornaColor)
    public static let manenoFuelYellowColor     = UIColor.color(from: ColorsData.manenoFuelYellowColor)
    public static let manenoArapawaColor        = UIColor.color(from: ColorsData.manenoArapawaColor)
    public static let manenoFireflyColor        = UIColor.color(from: ColorsData.manenoFireflyColor)
    
    //MARK: - balloon colors
    public static let manenoFirefly1Color       = UIColor.color(from: ColorsData.manenoFirefly1Color)
    public static let manenoDisabledButtonColor = UIColor.color(from: ColorsData.manenoButtonDisabledColor)
    public static let manenoDisabledTitleButtonColor = UIColor.color(from: ColorsData.manenoButtonDisabledTitleColor)
    
    public static let manenoBgSaffron             = UIColor.color(from: ColorsData.manenoSaffron)
    public static let manenoBgGrayChateau         = UIColor.color(from: ColorsData.manenoGrayChateau)
    public static let manenoBgBlizzardBlue        = UIColor.color(from: ColorsData.manenoBlizzardBlue)
    public static let manenoBgDodgerBlue          = UIColor.color(from: ColorsData.manenoDodgerBlue)
    public static let manenoBgEasternBlue         = UIColor.color(from: ColorsData.manenoEasternBlue)
    
    //MARK: - texts
    public static let manenoSystemTextColor = UIColor.color(from: ColorsData.manenoSystemTextColor)
    public static let manenoGrayTextColor   = UIColor.color(from: ColorsData.manenoGrayTextColor)
    
    //MARK: - background colors
    public static let manenoBgBlueZodiac     = UIColor.color(from: ColorsData.manenoBlueZodiac)
    public static let manenoBgBunting         = UIColor.color(from: ColorsData.manenoBgBunting)
    
    public static let manenoBgElephant        = UIColor.color(from: ColorsData.manenoElephant)
    public static let manenoBgBlackPearl      = UIColor.color(from: ColorsData.manenoBlackPearl)
    
    public static let manenoBgIndigo          = UIColor.color(from: ColorsData.manenoIndigo)
    public static let manenoBgAzure           = UIColor.color(from: ColorsData.manenoAzure)
    public static let manenoBgGovernor        = UIColor.color(from: ColorsData.manenoGovernor)
    
    public static let manenoBgSolitude        = UIColor.color(from: ColorsData.manenoSolitude)
    public static let manenoBgWhiteIce        = UIColor.color(from: ColorsData.manenoWhiteIce)
    
    public static let manenoBgDenim           = UIColor.color(from: ColorsData.manenoDenim)
    public static let manenoBgCuriousBlue     = UIColor.color(from: ColorsData.manenoCuriousBlue)
    public static let manenoBgPictionBlue     = UIColor.color(from: ColorsData.manenoPictionBlue)
    
    public static let manenoBgDaisyBush       = UIColor.color(from: ColorsData.manenoDaisyBush)
    public static let manenoBgFunchsiaPink    = UIColor.color(from: ColorsData.manenoFunchsiaPink)
    public static let manenoBgSeaPink         = UIColor.color(from: ColorsData.manenoSeaPink)
    
    public static let manenoBgTabbarGrey      = UIColor.color(from: ColorsData.manenoTabBarGrey)
    
    public static var manenoPinkGradientColors: [UIColor] {
        return [.manenoCeriseRed, .manenoMaroonFlush, .manenoCrimson]
    }
    
    public static var manenoYellowGradientColors: [UIColor] {
        return [.manenoSweetCornaColor, .manenoFuelYellowColor]
    }
    
    public static var manenoBlueNightColors: [UIColor] {
        return [.manenoBgElephant, .manenoBgBlackPearl]
    }
    
    public static var manenoLightBlueSkyColors: [UIColor] {
        return [.manenoBgSolitude, .manenoBgWhiteIce]
    }
    
    public static var manenoBlueSeaColors: [UIColor] {
        return [.manenoBgIndigo, .manenoBgAzure, .manenoBgGovernor]
    }
    
    public static var manenoBlueSkyColors: [UIColor] {
        return [.manenoBgDenim, .manenoBgCuriousBlue, .manenoBgPictionBlue]
    }
    
    public static var manenoPurpleSkyColors: [UIColor] {
        return [.manenoBgDaisyBush, .manenoBgFunchsiaPink, .manenoBgSeaPink]
    }
    
    public static var manenoBlueDiscoColors: [UIColor] {
        return [.manenoBgBlueZodiac, .manenoBgBunting]
    }
    
    public static var v2_manenoOrangeColors: [UIColor] {
        return [UIColor.color(from: "#F79A49"),
                UIColor.color(from: "#F46600"),
                UIColor.color(from: "#F46300"),
                UIColor.color(from: "#F46000"),
                UIColor.color(from: "#F45F00")]
    }
    
    public static var v2_manenoButtonsColors: [UIColor] {
        return [UIColor.color(from: "#C40E4A"),
                UIColor.color(from: "#C40E4A"),
                UIColor.color(from: "#D7256D"),
                UIColor.color(from: "#D7256D")]
    }
    
    public static var v2_manenoBlueColors: [UIColor] {
        return [UIColor.color(from: "#32A3DD"),
                UIColor.color(from: "#32A3DD"),
                UIColor.color(from: "#1180BF")]
    }
    
    public static var v2_manenoYellowColors: [UIColor] {
        return [UIColor.color(from: "#FFC267"),
                UIColor.color(from: "#F5951D")]
    }
    
    public static var v2_manenoDarkBlueColors: [UIColor] {
        return [UIColor.color(from: "#0B1218"),
                UIColor.color(from: "#143F7E").withAlphaComponent(0.78),
                UIColor.color(from: "#123590").withAlphaComponent(0.51)]
    }
    
    public static var v2_manenoLoginBgColors: [UIColor] {
        return [UIColor.color(from: "#32A3DD"), UIColor.color(from: "#32A3DD"), UIColor.color(from: "#1180BF")]
    }
    
    public static func dynamicColor(lightColor: UIColor, darkColor: UIColor) -> UIColor {
        if #available(iOS 13.0, *) {
            return UIColor { (traitCollection) -> UIColor in
                switch traitCollection.userInterfaceStyle {
                case .light:
                    return lightColor
                case .dark:
                    return darkColor
                case .unspecified:
                    return lightColor
                }
            }
        } else {
            return lightColor
        }
    }
    
    //MARK: - internal
    
    public static func color(from hex: String, alpha:CGFloat = 1.0) -> UIColor {
        let hexint = Int(self.intFromHexString(hexStr: hex))
        let red = CGFloat((hexint & 0xff0000) >> 16) / 255.0
        let green = CGFloat((hexint & 0xff00) >> 8) / 255.0
        let blue = CGFloat((hexint & 0xff) >> 0) / 255.0
        
        let color = UIColor(red: red, green: green, blue: blue, alpha: alpha)
        return color
    }
    
    public static  func intFromHexString(hexStr: String) -> UInt32 {
        var hexInt: UInt32 = 0
        let scanner: Scanner = Scanner(string: hexStr)
        scanner.charactersToBeSkipped = CharacterSet(charactersIn: "#")
        scanner.scanHexInt32(&hexInt)
        return hexInt
    }
    
    //MARK: - private
    
    @nonobjc private static func color(from colorData: DescriptionData) -> UIColor {
        if #available(iOS 11.0, *) {
            return UIColor(named: colorData.name) ?? UIColor.color(from: colorData.hex)
        } else {
            return UIColor.color(from: colorData.hex)
        }
    }
}
