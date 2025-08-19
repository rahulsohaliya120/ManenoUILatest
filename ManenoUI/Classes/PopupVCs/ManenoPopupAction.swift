//
//  ManenoPopupAction.swift
//  lottie-ios
//
//  Created by Evgeniya on 25.08.2021.
//

import UIKit

public class ManenoPopupAction {
    let title: String?
    let action: (() -> ())?
    let style: Style
    public var isEnabled: Bool {
        didSet {
            onEnabledChanged?(isEnabled)
        }
    }
    public var onEnabledChanged: ((Bool) -> Void)?
    
    public enum Style {
        case blue
        case pink
        case cancel
        case pink_cancel
        case blue_cancel
    }
    
    public init(title: String?, style: Style, action: (() -> ())? = nil) {
        self.title = title
        self.style = style
        self.action = action
        self.isEnabled = true
    }
    
    func config() -> BaseShapeButtonConfiguration {
        switch self.style {
        case .pink:
            return BaseShapeButtonConfiguration(gradientDirection: .bottomToTop,
                                                gradientColors: UIColor.v2_manenoButtonsColors,
                                                preferredFont:  ManenoTextStyle.button1.font.scaled(),
                                                fontColor: .v2_manenoWhite,
                                                borderColor: UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: UIColor.v2_manenoWhite.withAlphaComponent(0.3)))
            
        case .cancel:
            let config = BaseShapeButtonConfiguration.v2_grey
            return BaseShapeButtonConfiguration(gradientDirection: config.gradientDirection,
                                                gradientColors: config.gradientColors,
                                                preferredFont: config.preferredFont.scaled(),
                                                fontColor: config.fontColor,
                                                borderWidth: 0.0,
                                                showShadow: false)
        case .pink_cancel:
            let config = BaseShapeButtonConfiguration.v2_grey
            return BaseShapeButtonConfiguration(gradientDirection:.bottomToTop,
                                                gradientColors: UIColor.v2_manenoButtonsColors,
                                                preferredFont: config.preferredFont.scaled(),
                                                fontColor: .v2_manenoWhite,
                                                borderColor: UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: UIColor.v2_manenoWhite.withAlphaComponent(0.3)))
            
        case .blue_cancel, .blue:
            let config = BaseShapeButtonConfiguration.v2_grey
            return BaseShapeButtonConfiguration(gradientDirection:.bottomToTop,
                                                gradientColors: UIColor.v2_manenoBlueColors,
                                                preferredFont: config.preferredFont.scaled(),
                                                fontColor: .v2_manenoWhite,
                                                borderColor: UIColor.dynamicColor(lightColor: .v2_manenoWhite, darkColor: UIColor.v2_manenoWhite.withAlphaComponent(0.3)))
        }
        
        
    }
}
