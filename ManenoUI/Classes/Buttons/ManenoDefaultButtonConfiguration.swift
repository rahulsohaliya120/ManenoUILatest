//
//  DefaultButtonConfiguration.swift
//  ManenoUI
//
//  Created by Evgeniya on 04.06.2021.
//

import Foundation
import UIKit

public struct DefaultButtonConfiguration {
    let configuration: BaseShapeButtonConfiguration
    let initialFrame: CGRect
    let titles: [String? : UIButton.State]?
    let images: [UIImage? : UIButton.State]?
    let orientation: Orientation
    
    public enum Orientation {
        case left
        case right
    }
    
    public init(configuration: BaseShapeButtonConfiguration, initialFrame: CGRect, titles: [String? : UIButton.State]?, images: [UIImage? : UIButton.State]?, orientation: Orientation = .left) {
        self.configuration = configuration
        self.initialFrame  = initialFrame
        self.titles        = titles
        self.images        = images
        self.orientation   = orientation
    }
}

extension BaseShapeButton.ButtonType {
    func defaultConfiguration() -> DefaultButtonConfiguration {
        switch self {
        case .back:
            let initialFrame = CGRect(origin: .zero, size: CGSize(width: 144, height: 40))
            let backConfiguration = BaseShapeButtonConfiguration(gradientDirection: .topToBottom, gradientColors: [.v2_manenoBlueDark, .v2_manenoBlueDark], preferredFont: ManenoTextStyle.subheading3.font, fontColor: .v2_manenoWhite, borderWidth: 0, showShadow: false)
            
            return DefaultButtonConfiguration(configuration: backConfiguration,
                                                    initialFrame: initialFrame,
                                                    titles: ["Back" : .normal],
                                                    images: [.manenoButtonBack : .normal])
        case .mute:
            let initialFrame = CGRect(origin: .zero, size: CGSize(width: 144, height: 40))
            let muteConfiguration = BaseShapeButtonConfiguration(gradientDirection: .topToBottom,
                                                                 gradientColors: [.v2_manenoWhite, .v2_manenoWhite], preferredFont: ManenoTextStyle.subheading3.font, fontColor: .v2_manenoTextPrimary,
                                                                 borderWidth: 0,
                                                                 showShadow: false)
            
            return DefaultButtonConfiguration(configuration: muteConfiguration,
                                                    initialFrame: initialFrame,
                                                    titles: ["Unmute" : .normal, "Mute" : .selected],
                                                    images: [.manenoButtonMute   : .normal,
                                                             .manenoButtonUnmute : .selected])
        case .dropdown:
            let initialFrame = CGRect(origin: .zero, size: CGSize(width: 144, height: 40))
            let dropdownConfiguration = BaseShapeButtonConfiguration(gradientDirection: .topToBottom,
                                                                 gradientColors: [.v2_manenoBackgroundLight, .v2_manenoBackgroundLight], preferredFont: ManenoTextStyle.subheading3.font,
                                                                 fontColor: .v2_manenoBlueDark,
                                                                 borderWidth: 0,
                                                                 showShadow: false)
            
            return DefaultButtonConfiguration(configuration: dropdownConfiguration,
                                                    initialFrame: initialFrame,
                                                    titles: ["Parent" : .normal],
                                                    images: [.manenoButtonArrow   : .normal],
                                                    orientation: .right)

        case .outline:
            let initialFrame = CGRect(origin: .zero, size: CGSize(width: 166, height: 40))
            let outlineConfiguration = BaseShapeButtonConfiguration(gradientDirection: .topToBottom,
                                                                    gradientColors: [.v2_manenoBlueDark, .v2_manenoBlueDark],
                                                                    preferredFont: ManenoTextStyle.subheading3.font, fontColor: .v2_manenoWhite,
                                                                    borderWidth: 2,
                                                                    borderColor: .v2_manenoWhite,
                                                                    showShadow: false)
            
            return DefaultButtonConfiguration(configuration: outlineConfiguration,
                                                    initialFrame: initialFrame,
                                                    titles: ["Buddy Reading"   : .normal],
                                                    images: nil)
        case .custom(let configuration):
            return configuration
        }
    }
}
