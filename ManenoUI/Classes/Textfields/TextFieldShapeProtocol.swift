//
//  TextFieldShapeProtocol.swift
//  ManenoUI
//
//  Created by Evgeniya on 13.03.2022.
//

import Foundation
import UIKit
import ManenoAccessibility

public protocol TextFieldShapeProtocol: AnyObject {
    var isPhone: Bool { get }
    var relativeSize: CGSize? { get set }
    var bezierPath: UIBezierPath { get }
    var borderBezierPath: UIBezierPath { get }
    
    var disabledLayer: CALayer? { get set }
    var borderLayer: CAShapeLayer? { get set }
    var disabledBorderLayer: CAShapeLayer? { get set }
    var gradientLayer: CALayer { get set }
    var disabledGradientLayer: CALayer { get set}
    var customPlaceholderFont: UIFont? { get set }
    var borderColor: UIColor { get set }
}

public protocol PhoneItemProtocol: AnyObject {
    var phoneItemDelegate: FormItemViewDelegate? { get set }
}

extension UITextField {
    public enum Constants: Equatable {
        case device(iphone: Bool)
        public static let sidePadding: CGFloat = 25.0
        public static let topPadding: CGFloat  = 2.0
        public static let borderWidth: CGFloat = 2.0
        
        public var iconHeight: CGFloat {
            return self == .device(iphone: true) ? 20.0 + 10 * round(FontMetrics.scaler) : 30.0 + 10 * round(FontMetrics.scaler)
        }

        public static let flagButtonSize: CGFloat = 52.0
    }
    
    @objc func onHideButton(_ sender: UIButton) {
        isSecureTextEntry = !isSecureTextEntry
        sender.isSelected = !sender.isSelected
    }
}

extension TextFieldShapeProtocol where Self : UITextField {
    public func setupLayers() {
        if disabledLayer == nil {
            disabledLayer = CALayer()
        }
        if let borderLayer = self.borderLayer {
            borderLayer.removeFromSuperlayer()
            disabledBorderLayer?.removeFromSuperlayer()
        }
        gradientLayer.removeFromSuperlayer()
        disabledGradientLayer.removeFromSuperlayer()
                
        borderLayer              = CAShapeLayer()
        borderLayer!.path        = borderBezierPath.cgPath
        borderLayer!.lineWidth   = Constants.borderWidth
        borderLayer!.strokeColor = borderColor.cgColor
        borderLayer!.fillColor   = UIColor.clear.cgColor
        borderLayer?.backgroundColor   = UIColor.clear.cgColor
        
        disabledBorderLayer              = CAShapeLayer()
        disabledBorderLayer!.path        = borderBezierPath.cgPath
        disabledBorderLayer!.lineWidth   = Constants.borderWidth
        disabledBorderLayer!.strokeColor = borderColor.withAlphaComponent(0.3).cgColor
        disabledBorderLayer!.fillColor   = UIColor.clear.cgColor
        disabledBorderLayer?.fillRule    = CAShapeLayerFillRule.evenOdd
        disabledLayer?.insertSublayer(disabledBorderLayer!, at: 0)
        
        updateFrames()
        if let disabledBorderLayer = self.disabledBorderLayer {
            disabledLayer?.insertSublayer(disabledGradientLayer, above: disabledBorderLayer)
        } else {
            disabledLayer?.insertSublayer(disabledGradientLayer, at: 0)
        }
        
        if isEnabled {
            insertEnabledLayers()
        } else {
            insertDisabledLayers()
        }
    }
    
    public func updateFrames() {
        let shapeFrame = CGRect(x: Constants.borderWidth, y: Constants.borderWidth, width: bezierPath.bounds.width, height: bezierPath.bounds.height)
        
        let shapeBorderFrame = CGRect(origin: CGPoint(x: shapeFrame.minX - Constants.borderWidth/2, y: shapeFrame.minY - Constants.borderWidth/2),
                                      size: shapeFrame.size)
        borderLayer?.path = borderBezierPath.cgPath
        borderLayer?.frame = shapeBorderFrame
        
        disabledBorderLayer?.path  = borderBezierPath.cgPath
        disabledBorderLayer?.frame = shapeBorderFrame
        
        disabledLayer?.frame = bounds
        
        let shapeMask  = CAShapeLayer()
        shapeMask.path = bezierPath.cgPath
        gradientLayer.mask  = shapeMask
        gradientLayer.frame = shapeFrame
        
        let disabledShapeMask  = CAShapeLayer()
        disabledShapeMask.path = bezierPath.cgPath
        disabledGradientLayer.mask  = disabledShapeMask
        disabledGradientLayer.frame = shapeFrame
    }
    
    public func insertEnabledLayers() {
        disabledLayer?.removeFromSuperlayer()
        if let borderLayer = self.borderLayer {
            borderLayer.removeFromSuperlayer()
            layer.insertSublayer(borderLayer, at: 0)
            layer.insertSublayer(gradientLayer, above: borderLayer)
        } else {
            layer.insertSublayer(gradientLayer, at: 0)
        }
    }
    
    public func insertDisabledLayers() {
        guard let disabledLayer = self.disabledLayer else { return }
        gradientLayer.removeFromSuperlayer()
        borderLayer?.removeFromSuperlayer()
        layer.insertSublayer(disabledLayer, at: 0)
    }
    
    public func setUpImage(_ image: UIImage?, on side: TextFieldImageSide) {
        guard let image = image else {
            switch side {
            case .left:
                leftView = nil
            case .right:
                rightView = nil
            }
            return
        }
        let imageView = UIImageView(frame: CGRect(x: 0, y: 5, width: Constants.device(iphone: isPhone).iconHeight, height: Constants.device(iphone: isPhone).iconHeight))
        imageView.image = image
        imageView.contentMode = .scaleAspectFit
        let imageContainerView = UIView(frame: CGRect(x: 0, y: 0, width: Constants.device(iphone: isPhone).iconHeight + 20.0, height: Constants.device(iphone: isPhone).iconHeight + 10.0))
        imageContainerView.backgroundColor = .clear
        imageContainerView.addSubview(imageView)
        
        switch side {
        case .left:
            leftView = imageContainerView
            leftViewMode = .always
        case .right:
            rightView = imageContainerView
            rightViewMode = .always
        }
    }
    
    func offsetRect(forBounds bounds: CGRect) -> CGRect {
        var desiredRect = bounds.intersection(bounds.offsetBy(dx: Constants.sidePadding, dy: Constants.topPadding))
        if let rightView = rightView {
            desiredRect = desiredRect.intersection(desiredRect.offsetBy(dx: -rightView.frame.width, dy: 0))
        }
        return desiredRect
    }
    
    public func setup(with state: TextFieldState, valid: Bool) {
        let frameColor = valid ? UIColor.v2_manenoBlueLight : UIColor.v2_manenoRed2
        backgroundColor = .clear
        switch state {
        case .customPhone:
            gradientLayer.backgroundColor = UIColor.white.cgColor
            borderColor = frameColor
            
        case .normal:
            gradientLayer.backgroundColor = UIColor.white.cgColor
            borderColor = frameColor
            setUpImage(nil, on: .right)
            
        case .disabled:
            gradientLayer.backgroundColor = UIColor.v2_manenoGreyMuted.cgColor
            disabledGradientLayer.backgroundColor = UIColor.v2_manenoGreyMuted.cgColor
            borderColor = UIColor.v2_manenoGreyDark
            setUpImage(nil, on: .right)
            
        case .confirmed:
            gradientLayer.backgroundColor = UIColor.white.cgColor
            borderColor = UIColor.v2_manenoRed
            setUpImage(UIImage.Fill.manenoCheck, on: .right)
            
        case .confirmedBlue:
            gradientLayer.backgroundColor = UIColor.white.cgColor
            borderColor = frameColor
            setUpImage(UIImage.Fill.manenoCheck, on: .right)
            
        case .toggleSecurity:
            gradientLayer.backgroundColor = UIColor.white.cgColor
            borderColor = frameColor
            setUpHideButton()
        case .dragonName:
            gradientLayer.backgroundColor = UIColor.white.cgColor
            borderColor = frameColor
            setUpImage(UIImage.Colored.manenoEditGray, on: .right)
        }
        textColor = ManenoTextStyle.button1.color
    }
    
    func setUpHideButton(on side: TextFieldImageSide = .right) {
        let hideButton = UIButton(frame: CGRect(x: 0, y: 5.0, width: Constants.device(iphone: isPhone).iconHeight, height: Constants.device(iphone: isPhone).iconHeight))
        hideButton.setBackgroundImage(UIImage.Fill.manenoHide?.withRenderingMode(.alwaysTemplate), for: .normal)
        hideButton.setBackgroundImage(UIImage.Fill.manenoUnhide?.withRenderingMode(.alwaysTemplate), for: .selected)
        hideButton.contentMode = .scaleAspectFit
        hideButton.addTarget(self, action: #selector(onHideButton(_:)), for: .touchUpInside)
        hideButton.isSelected = isSecureTextEntry
        hideButton.tintColor = UIColor.dynamicColor(lightColor: .v2_manenoBlueLight,
                                                    darkColor: .v2_manenoTextPrimary)
        
        let imageContainerView = UIView(frame: CGRect(x: 0, y: 0, width: Constants.device(iphone: isPhone).iconHeight + 10.0, height: Constants.device(iphone: isPhone).iconHeight + 10.0))
        imageContainerView.backgroundColor = .clear
        imageContainerView.addSubview(hideButton)

        switch side {
        case .left:
            leftView = imageContainerView
            leftViewMode = .always
            
        case .right:
            rightView = imageContainerView
            rightViewMode = .always
        }
    }
}
