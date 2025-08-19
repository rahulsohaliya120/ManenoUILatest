//
//  BaseTextField.swift
//  lottie-ios
//
//  Created by Yura Zabolotin on 26.07.2021.
//

import Foundation
import ManenoAccessibility

public enum TextFieldState {
    case normal
    case disabled
    case confirmed
    case confirmedBlue
    case toggleSecurity
    case customPhone
    case dragonName
}

public enum TextFieldImageSide {
    case left
    case right
}

public class BaseTextField: UITextField, TextFieldShapeProtocol {
    public var isPhone: Bool = UIDevice.current.userInterfaceIdiom == .phone
    
    public var relativeSize: CGSize?
    public var customRoundedRect: Int?
    //calculate path relative to this size, not actuall
    
    public var bezierPath: UIBezierPath {
        let newFrame: CGRect
        if let tempSize = relativeSize {
            newFrame = CGRect(origin: .zero, size: tempSize)
        } else {
            newFrame = self.bounds
        }
        let newTfSize = newFrame.insetBy(dx: Constants.borderWidth, dy: Constants.borderWidth).size
        if let customRoundedRect = customRoundedRect {
            return  UIBezierPath.buttonPath(for: newTfSize, type: .customRoundedRect(customRoundedRect))
        }
        return UIBezierPath.buttonPath(for: newTfSize, type: .textfield)

    }
    public var borderBezierPath: UIBezierPath {
        let newFrame: CGRect
        if let tempSize = relativeSize {
            newFrame = CGRect(origin: .zero, size: tempSize)
        } else {
            newFrame = self.bounds
        }
        let newTfSize = newFrame.insetBy(dx: Constants.borderWidth/2, dy: Constants.borderWidth/2).size
        if let customRoundedRect = customRoundedRect {
            return  UIBezierPath.buttonPath(for: newTfSize, type: .customRoundedRect(customRoundedRect))
        }
        return UIBezierPath.buttonPath(for: newTfSize, type: .textfield)
    }
    public var disabledLayer: CALayer?
    public var borderLayer: CAShapeLayer?
    public var disabledBorderLayer: CAShapeLayer?
    lazy public var gradientLayer: CALayer = {
        return CALayer()
    }()
    lazy public var disabledGradientLayer: CALayer = {
        return CALayer()
    }()
    public var borderColor: UIColor = UIColor.v2_manenoBlueLight {
        didSet {
            borderLayer?.strokeColor = borderColor.cgColor
        }
    }
    
    public var customState: TextFieldState = .normal {
        didSet {
            setup(with: customState, valid: isValid)
            isEnabled = customState != .disabled
        }
    }

    public var isValid: Bool = true {
        didSet {
            setup(with: customState, valid: isValid)
        }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setup(with: .normal, valid: isValid)
        font = ManenoTextStyle.button1.font
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        super.backgroundColor = .clear
        setup(with: .normal, valid: isValid)
        font = ManenoTextStyle.button1.font
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        self.updateFrames()
    }
    
    public var customPlaceholderFont: UIFont? {
        didSet {
            guard let customFont = customPlaceholderFont else { return }
            font = customFont 
        }
    }
        
    public override var placeholder: String? {
        didSet {
            guard let placeholder = placeholder,
                    let font = customPlaceholderFont else { return }
            attributedPlaceholder = NSAttributedString(string: placeholder,
                                                       attributes: [NSAttributedString.Key.foregroundColor: UIColor.v2_manenoGreyMuted, NSAttributedString.Key.font : font])
        }
    }
    
    public override func textRect(forBounds bounds: CGRect) -> CGRect {
        return offsetRect(forBounds: bounds)
    }
    
    public override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return offsetRect(forBounds: bounds)
    }
    
    public override func draw(_ rect: CGRect) {
        super.draw(rect)
        setupLayers()
    }
}
