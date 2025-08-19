//
//  ManenoClockIndicatorView.swift
//  ManenoUI
//
//  Created by Evgeniya on 16.08.2021.
//

import UIKit
import ManenoAccessibility

public enum ClockIndicatorType {
    case compact
    case original
    case big
}

public enum BadgeType {
    case notification
    case count
    
    var backgroundColor: UIColor {
        switch self {
        case .notification:
            return UIColor.dynamicColor(lightColor: .v2_manenoRed2, darkColor: .v2_manenoRed2)
        case .count:
            return UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoBlueLight)
        }
    }
    
    var borderColor: UIColor {
        switch self {
        case .notification:
            return UIColor.v2_manenoBlue2
        case .count:
            return UIColor.v2_manenoWhite
        }
    }
    
    var font: UIFont {
        switch self {
        case .notification:
            return ManenoTextStyle.paragraph1.font.scaled()
        case .count:
            return ManenoTextStyle.paragraphBold1.font.scaled()
        }
    }
}

public class ManenoClockIndicatorView: UIControl {
    private var contentView = UIView()
    private let badgeLabel = RoundedLabel()
    public let timeLabel  = RoundedLabel()
    private let timeShadowView = UIView()
    private lazy var shadowView: UIView = { UIView(frame: self.bounds) }()
    private let textFont = ManenoTextStyle.paragraphBold1.font.scaled()
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        var imageHeight: CGFloat {
            return self == .device(iphone: true) ? 140.0 : 162.0
        }
        var imageWidth: CGFloat {
            return self == .device(iphone: true) ? 75.0 : 100.0
        }

        var imageHeightBig: CGFloat {
            return self == .device(iphone: true) ? 168.0 : 243.0
        }
        var imageWidthBig: CGFloat {
            return self == .device(iphone: true) ? 90.0 : 150.0
        }
        
        var imageHeightCompact: CGFloat {
            return self == .device(iphone: true) ? 100.0 : 110.0
        }
        var imageWidthCompact: CGFloat {
            return self == .device(iphone: true) ? 60.0 : 75.0
        }
        
        var timeLabelHeight: CGFloat {
            return self == .device(iphone: true) ? 20.0 : 23.0
        }
        var bottomSpaceCompact: CGFloat {
            return self == .device(iphone: true) ? 2 : 5
        }

        var timerCompactHorizontalOffset: CGFloat {
            return self == .device(iphone: true) ? 5 : 15
        }

        var contentViewCompactBottomOffset: CGFloat {
            return self == .device(iphone: true) ? 15 : 20
        }

        static var contentViewVerticalOffset: CGFloat = 45
        static var contentViewOriginalTopOffset: CGFloat = 45
        static var contentViewOriginalBottomOffset: CGFloat = 35
        static var contentViewCompactTopOffset: CGFloat = 35
        static var badgeBottomOffsetConstant: CGFloat = 10
        static var badgeBottomSpacingFraction: CGFloat = 0.28
    }
    
    public var badge: String? {
        set {
            DispatchQueue.executeInMainThread {
                self.badgeLabel.text = newValue
                self.badgeLabel.isHidden = newValue == nil
                if let text = newValue {
                    self.updateBadgeLabel(.count, text: text)
                }
            }
        }
        get { badgeLabel.text }
    }
    
    public var timeText: String? {
        didSet {
            let strokeColor: UIColor = .black.withAlphaComponent(0.5)

               let strokeTextAttributes = [
                   NSAttributedString.Key.strokeColor: strokeColor,
                   NSAttributedString.Key.foregroundColor: UIColor.v2_manenoWhite,
                   NSAttributedString.Key.strokeWidth: -2.0,
                   NSAttributedString.Key.font: textFont
               ]
                 as [NSAttributedString.Key: Any]

            timeLabel.attributedText = NSMutableAttributedString(string: timeText ?? "", attributes: strokeTextAttributes)
        }
    }
    
    public init(frame: CGRect, contentView: UIView, isIphone: Bool, type: ClockIndicatorType) {
        self.contentView = contentView
        super.init(frame: .zero)
        setupUI(isIphone: isIphone, type: type)
    }
    
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
 //       setupUI(isIphone: isIphone)
    }
    
    public func getBadgeLabel() -> UILabel {
        return badgeLabel
    }
    
    public func badgeIsVisible() -> Bool {
        return badgeLabel.text == nil
    }
    
    public func updateBadgeLabel(_ type: BadgeType, text: String) {
        badgeLabel.font = type.font
        badgeLabel.backgroundColor = type.backgroundColor
        badgeLabel.layer.borderColor = type.borderColor.cgColor
        badgeLabel.text = text
        updateBadgeLabelVisibility(false)
    }
    
    public func updateBadgeLabelVisibility(_ isHidden: Bool) {
        badgeLabel.isHidden = isHidden
    }
    
    private func setupUI(isIphone: Bool, type: ClockIndicatorType) {
        switch type {
        case .compact:
            heightAnchor.constraint(equalToConstant: Constants.device(iphone: isIphone).imageHeightCompact).isActive = true
            widthAnchor.constraint(equalToConstant: Constants.device(iphone: isIphone).imageWidthCompact).isActive = true
        case .original:
            heightAnchor.constraint(equalToConstant: Constants.device(iphone: isIphone).imageHeight).isActive = true
            widthAnchor.constraint(equalToConstant: Constants.device(iphone: isIphone).imageWidth).isActive = true
        case .big:
            heightAnchor.constraint(equalToConstant: Constants.device(iphone: isIphone).imageHeightBig).isActive = true
            widthAnchor.constraint(equalToConstant: Constants.device(iphone: isIphone).imageWidthBig).isActive = true
        }
        
        
        contentView.backgroundColor = .clear
        addSubview(shadowView)
        addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: -Constants.contentViewVerticalOffset).isActive = true
        contentView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Constants.contentViewVerticalOffset).isActive = true
        switch type {
        case .compact:
            contentView.topAnchor.constraint(equalTo: topAnchor, constant: -Constants.contentViewCompactTopOffset).isActive = true
            contentView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: Constants.device(iphone: isIphone).contentViewCompactBottomOffset).isActive = true
        case .original, .big:
            contentView.topAnchor.constraint(equalTo: topAnchor, constant: -Constants.contentViewOriginalTopOffset).isActive = true
            contentView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: Constants.contentViewOriginalBottomOffset).isActive = true
        }
     
        
        addSubview(timeShadowView)
        shadowView.addShadow()
        timeShadowView.addShadow()
        addSubview(timeLabel)
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        switch type {
        case .compact:
            timeLabel.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isIphone).timeLabelHeight).isActive = true
        case .original, .big:
            timeLabel.heightAnchor.constraint(equalToConstant: textFont.lineHeight + 7.0 * 2).isActive = true
        }

        let spacer = UIStackView(frame: .zero)
        addSubview(spacer)
        spacer.translatesAutoresizingMaskIntoConstraints = false
        spacer.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        spacer.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true

        switch type {
        case .compact:
            let offset = Constants.device(iphone: isIphone).timerCompactHorizontalOffset
            timeLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: offset).isActive = true
            spacer.heightAnchor.constraint(equalTo: heightAnchor, multiplier: Constants.badgeBottomSpacingFraction).isActive = true
            timeLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -offset).isActive = true
        case .original:
            timeLabel.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
            timeLabel.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
            spacer.heightAnchor.constraint(equalTo: heightAnchor, multiplier: Constants.badgeBottomSpacingFraction, constant: -Constants.badgeBottomOffsetConstant).isActive = true
        case .big:
            timeLabel.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
            timeLabel.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
            spacer.heightAnchor.constraint(equalTo: heightAnchor, multiplier: Constants.badgeBottomSpacingFraction, constant: -Constants.badgeBottomOffsetConstant).isActive = true
        }
        timeLabel.topAnchor.constraint(equalTo: spacer.topAnchor).isActive = true
     
        
        timeLabel.backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoBlueLight)
        timeLabel.layer.borderWidth = 2.0
        timeLabel.layer.borderColor = UIColor.v2_manenoWhite.cgColor
                
        timeLabel.font = textFont
        timeLabel.textColor = .v2_manenoWhite
        timeLabel.textAlignment = .center
        timeLabel.clipsToBounds = true
        
        let badgeHeight = badgeLabel.font.lineHeight + 7.0 * 2
        addSubview(badgeLabel)
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false
        badgeLabel.heightAnchor.constraint(equalToConstant: badgeHeight).isActive = true
        badgeLabel.widthAnchor.constraint(equalToConstant: badgeHeight).isActive = true
        
        badgeLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: -7).isActive = true
        badgeLabel.topAnchor.constraint(equalTo: topAnchor, constant: -7.0).isActive = true
        
        badgeLabel.backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoBlueLight)
        badgeLabel.layer.borderWidth = 2.0
        badgeLabel.layer.borderColor = UIColor.v2_manenoWhite.cgColor
                
        badgeLabel.font = textFont
        badgeLabel.textColor = .v2_manenoWhite
        badgeLabel.textAlignment = .center
        badgeLabel.clipsToBounds = true
        
        timeShadowView.translatesAutoresizingMaskIntoConstraints = false
        timeShadowView.leadingAnchor.constraint(equalTo: timeLabel.leadingAnchor).isActive = true
        timeShadowView.trailingAnchor.constraint(equalTo: timeLabel.trailingAnchor).isActive = true
        timeShadowView.topAnchor.constraint(equalTo: timeLabel.topAnchor).isActive = true
        timeShadowView.bottomAnchor.constraint(equalTo: timeLabel.bottomAnchor).isActive = true
        
        shadowView.translatesAutoresizingMaskIntoConstraints = false
        shadowView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor).isActive = true
        shadowView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor).isActive = true
        shadowView.topAnchor.constraint(equalTo: contentView.topAnchor).isActive = true
        shadowView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor).isActive = true
        
        timeLabel.onLayoutFinish = { [weak self] bounds in
            guard let self = self else { return }
            self.timeShadowView.layer.shadowPath = UIBezierPath(roundedRect:  CGRect(origin: CGPoint(x: 0, y: 6), size: self.timeLabel.bounds.size), cornerRadius: self.timeLabel.layer.cornerRadius).cgPath
        }
        bringSubviewToFront(contentView)
        bringSubviewToFront(badgeLabel)
    }
    
    public func changeBackgroundOnGreen() {
        timeLabel.backgroundColor = UIColor.v2_manenoGreenContrast
    }
    
    public func setDefaultBackground(lightColor: UIColor, darkColor: UIColor) {
        timeLabel.backgroundColor = UIColor.dynamicColor(lightColor: lightColor, darkColor: darkColor)
    }
}
