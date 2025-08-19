//
//  BalloonButton.swift
//  ManenoUI
//
//  Created by Evgeniya on 27.06.2020.
//

import UIKit

public class BalloonButton: BaseShapeButton {
    override var shadowColor: UIColor { return UIColor.manenoArapawaColor }
    override var type: UIBezierPath.ControlType { .primary2 }
    public override var borderWidth: CGFloat { return 0.0 }
    
    public var enabledTitleColor: UIColor = .manenoFireflyColor
    public var disableTitleColor: UIColor = . manenoDisabledTitleButtonColor
    
    override var shadowBezierPath: CGPath {
        let newButtonSize = self.bounds.insetBy(dx: self.borderWidth, dy: self.borderWidth).size
        
        let newWidth  = newButtonSize.width
        let newHeight = newButtonSize.height
        
        let shift   = self.bounds.height * 0.17
        let originX = (self.bounds.width - newWidth) / 2 + shift
        let originY =  (self.bounds.height - newHeight) / 2 + shift
        
        let shadowPath = UIBezierPath.buttonPath(for: CGSize(width: newWidth, height: newHeight), type: type)
        return shadowPath.translate(by: CGPoint(x: originX, y: originY))
    }
    
    public override var isEnabled: Bool {
        didSet {
            if let disabledLayer = self.disabledLayer {
                disabledLayer.removeFromSuperlayer()
            }
            if isEnabled == false {
                disabledLayer = CAShapeLayer()
//                disabledGradientLayer.fillColor = UIColor.manenoDisabledButtonColor.cgColor
//                disabledLayer!.strokeColor = UIColor.manenoDisabledButtonColor.cgColor
//                if gradientLayer.superlayer != nil {
//                    layer.insertSublayer(disabledLayer!, above: gradientLayer)
//                } else {
//                    layer.addSublayer(disabledLayer!)
//                }
                setTitleColor(disableTitleColor, for: .normal)
            } else {
                setTitleColor(enabledTitleColor, for: .normal)
            }
            setupShadow()
        }
    }
    
    public override func setup() {
        super.setup()
        if isEnabled {
            setTitleColor(enabledTitleColor, for: .normal)
        } else {
            setTitleColor(disableTitleColor, for: .normal)
        }
    }
    
    override func setupShadow() {
        guard showShadow else { return }
        layer.shadowPath    = shadowBezierPath
        layer.shadowOpacity = isEnabled ? 0.9 : 0.1
        layer.shadowRadius  = 10.0
        layer.shadowColor   = shadowColor.cgColor
    }
}
