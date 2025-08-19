//
//  BaseShapeButtonConfiguration.swift
//  ManenoUI
//
//  Created by Evgeniya on 02.06.2021.
//

import UIKit
import ManenoAccessibility

public struct BaseShapeButtonConfiguration {
    
    static public let defaultInset = 10 * max(FontMetrics.scaler, 1)
    static let defaultEdgeInsets = UIEdgeInsets(top: defaultInset, left: defaultInset, bottom: defaultInset, right: defaultInset)
    
    public var gradientDirection: CAGradientLayer.Direction
    public var gradientColors: [UIColor]
    public var preferredFont: UIFont = .manenoButton3()
    public var fontColor: UIColor?
    
    public let borderWidth: CGFloat
    public let borderColor: UIColor
    public let showShadow: Bool
    
    public struct BlurEffect {
        public var inset = UIEdgeInsets(top: -5, left: -5, bottom: 0, right: 0)
        public var color = UIColor.white.withAlphaComponent(0.9)
        public var radius: CGFloat = 7.0
    }
    
    public var blurEffect: BlurEffect?
    
    public let insets: UIEdgeInsets?
    
    public init(gradientDirection: CAGradientLayer.Direction,
                gradientColors: [UIColor],
                blurEffect: BlurEffect? = nil,
                preferredFont: UIFont = UIFont.manenoButton3(),
                fontColor: UIColor? = nil,
                borderWidth: CGFloat = 4.0,
                borderColor: UIColor = UIColor.white.withAlphaComponent(0.3),
                showShadow: Bool = true,
                insets: UIEdgeInsets? = nil) {
        self.gradientDirection = gradientDirection
        self.gradientColors    = gradientColors
        self.blurEffect        = blurEffect
        self.preferredFont     = preferredFont
        self.fontColor         = fontColor
        self.borderWidth       = borderWidth
        self.borderColor       = borderColor
        self.showShadow        = showShadow
        self.insets            = insets
    }
}

extension BaseShapeButtonConfiguration {
    public static let v2_clean = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                              gradientColors: [UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark), UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)],
                                                                preferredFont:  ManenoTextStyle.subheading3.font,
                                                                fontColor: .v2_manenoWhite,
                                                                borderColor: .white)
    
    public static let v2_cleanSmall = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                              gradientColors: [UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark), UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)],
                                                                preferredFont:  ManenoTextStyle.subheading3.font,
                                                                fontColor: .v2_manenoWhite,
                                                                borderWidth: 2.0,
                                                                borderColor: .white)
    
    public static let v2_default = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                                gradientColors: UIColor.v2_manenoButtonsColors,
                                                                preferredFont:  ManenoTextStyle.button1.font,
                                                                fontColor: .v2_manenoWhite,
                                                                borderColor: UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: UIColor.v2_manenoWhite.withAlphaComponent(0.3)))
    
    public static let v2_grey = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                             gradientColors: [UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark),
                                                                              UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark)],
                                                             preferredFont:  ManenoTextStyle.button1.font,
                                                             fontColor: UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoWhite),
                                                             borderWidth: 0.0)
    
    public static let v2_greyOutline = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                                    gradientColors: [.v2_manenoBlue,
                                                                                     .v2_manenoBlue],
                                                             preferredFont:  ManenoTextStyle.button1.font,
                                                                    fontColor: .v2_manenoBlueDark,
                                                                    borderWidth: 4.0,
                                                                    borderColor: .v2_manenoWhite,
                                                                    showShadow: true)

    public static let v2_outline = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                             gradientColors: [],
                                                             preferredFont:  ManenoTextStyle.button1.font,
                                                             fontColor: UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: .v2_manenoBlueDark),
                                                             borderWidth: 4.0,
                                                             borderColor: UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: .v2_manenoBlueDark),
                                                             showShadow: false)
    
    public static let v2_greyNoShadow = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                             gradientColors: [UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark),
                                                                              UIColor.dynamicColor(lightColor: .v2_manenoBlue, darkColor: .v2_manenoGreyDark)],
                                                             preferredFont:  ManenoTextStyle.button1.font,
                                                             fontColor: UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoWhite),
                                                             borderWidth: 0.0,
                                                                     showShadow: false)
    
    public static let `default` = BaseShapeButtonConfiguration(gradientDirection: .topLeftToBottomRight,
                                                               gradientColors: UIColor.manenoPinkGradientColors)
    
    public static let yellow    = BaseShapeButtonConfiguration(gradientDirection: .topLeftToBottomRight,
                                                               gradientColors: UIColor.manenoYellowGradientColors)
    
    public static let blurred   = BaseShapeButtonConfiguration(gradientDirection: .topToBottom,
                                                               gradientColors: [.manenoFirefly1Color, .manenoFirefly1Color],
                                                               blurEffect: BlurEffect())
    public static let v2_lightBlueOutline = BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                             gradientColors: [.v2_manenoBlue,
                                                                              .v2_manenoBlue],
                                                      preferredFont:  ManenoTextStyle.button1.font,
                                                             fontColor: .v2_manenoBlueDark,
                                                             borderWidth: 4.0,
                                                                               borderColor: .v2_manenoBlue2,
                                                             showShadow: true)
}
