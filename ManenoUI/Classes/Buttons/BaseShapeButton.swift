//
//  BaseShapeButton.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.06.2020.
//

import UIKit
import ManenoAccessibility

public class BaseShapeButton: UIButton {
    //MARK: - private
    private var borderLayer: CAShapeLayer?
    private var highlightedLayer: CAShapeLayer?
    private var gaussianLayer: CAShapeLayer?
    
    private var gradientDirection: CAGradientLayer.Direction { return config.gradientDirection }
    private var gradientColors: [UIColor]  { return config.gradientColors }
    
    lazy var gradientLayer: CAGradientLayer = {
        return CAGradientLayer.gradient(self.gradientColors, direction: self.gradientDirection)
    }()
    
    private var disabledBorderLayer: CAShapeLayer?
    lazy var disabledGradientLayer: CAGradientLayer = {
        let disabledColors = gradientColors.map({ $0.withAlphaComponent(0.3) })
        return CAGradientLayer.gradient(disabledColors, direction: self.gradientDirection)
    }()
    var isPhone = UIDevice.current.userInterfaceIdiom == .phone
        
    public override var isEnabled: Bool {
        didSet {
            if isEnabled {
                insertEnabledLayers()
            } else {
                insertDisabledLayers()
            }
        }
    }
    
    override open var isHighlighted: Bool {
        didSet {
            self.highlightedLayer?.removeFromSuperlayer()
            self.highlightedLayer = nil
            if isHighlighted {
                highlightedLayer = CAShapeLayer()
                highlightedLayer!.fillColor = UIColor.black.withAlphaComponent(0.3).cgColor
                if gradientLayer.superlayer != nil {
                    layer.insertSublayer(highlightedLayer!, above: gradientLayer)
                } else {
                    layer.addSublayer(highlightedLayer!)
                }
            }
            
        }
    }
    
    //MARRK: - internal
    var disabledLayer: CALayer?
    
    var showShadow: Bool { return self.config.showShadow }
    var shadowColor: UIColor { return UIColor.manenoButtonShadow }
    var type: UIBezierPath.ControlType { .primary1 }
    
    //override to setup button shape
    var bezierPath: UIBezierPath {
        let newButtonSize = self.bounds.insetBy(dx: self.borderWidth, dy: self.borderWidth).size
        return UIBezierPath.buttonPath(for: newButtonSize, type: type)
    }
    
    var borderBezierPath: UIBezierPath {
        let newButtonSize = self.bounds.insetBy(dx: self.borderWidth/2, dy: self.borderWidth/2).size
        return UIBezierPath.buttonPath(for: newButtonSize, type: type)
    }
    
    var shadowBezierPath: CGPath {
        let newButtonSize = self.bounds.insetBy(dx: self.borderWidth, dy: self.borderWidth).size
        
        let newWidth  = newButtonSize.width * 0.85
        let newHeight = newButtonSize.height * 0.85
        
        let originX       = (self.bounds.width - newWidth) / 2
        let verticalShift = self.bounds.height * 0.17
        let originY       =  (self.bounds.height - newHeight) / 2 + verticalShift
        
        let shadowPath = UIBezierPath.buttonPath(for: CGSize(width: newWidth, height: newHeight), type: type)
        return shadowPath.translate(by: CGPoint(x: originX, y: originY))
    }
    
    //MARK: - public
    
    public var iconImage: UIImage? {
        didSet {
            if let btnImage = iconImage {
                imageView?.contentMode = .scaleAspectFit
                if !isPhone {
                    imageEdgeInsets = UIEdgeInsets(top: 0, left: -5, bottom: 0, right: 5)
                }
                setImage(btnImage, for: .normal)
            } else {
                setImage(nil, for: .normal)
            }
        }
    }
    
    public var borderWidth: CGFloat { return config.borderWidth }
    public var borderColor: UIColor { return config.borderColor }
    
    public let config: BaseShapeButtonConfiguration
    
    public enum ButtonType {
        case back
        case mute
        case dropdown
        case outline
        case custom(DefaultButtonConfiguration)
    }
    
    required public init(frame: CGRect, configuration: BaseShapeButtonConfiguration = .default) {
        var tempConfig = configuration
        tempConfig.preferredFont = configuration.preferredFont.scaled()
        self.config = tempConfig
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        self.config = BaseShapeButtonConfiguration.default
        super.init(coder: coder)
        setup()
    }
    
    public init(type: ButtonType) {
        self.config = type.defaultConfiguration().configuration
        super.init(frame: type.defaultConfiguration().initialFrame)
        setup()
        setupCustomState(type)
    }

    public func setup() {
        self.contentEdgeInsets = config.insets ?? BaseShapeButtonConfiguration.defaultEdgeInsets
        
        titleLabel?.font = config.preferredFont
        if let fontColor = config.fontColor {
            setTitleColor(fontColor, for: .normal)
        }
    }
    
    private func setupCustomState(_ type: ButtonType) {
        let systemConfiguration = type.defaultConfiguration()
        
        if systemConfiguration.orientation == .right {
            semanticContentAttribute = .forceRightToLeft
        }

        if let defaultImages = systemConfiguration.images {
            for img in defaultImages.keys {
                setImage(img, for: defaultImages[img] ?? .normal)
            }
        }
        
        if let defaultTitles = systemConfiguration.titles {
            for title in defaultTitles.keys {
                setTitle(title, for: defaultTitles[title] ?? .normal)
            }
        }
    }
    
    public override func draw(_ rect: CGRect) {
        super.draw(rect)
        if disabledLayer == nil {
            disabledLayer = CALayer()
        }
        if let borderLayer = self.borderLayer {
            borderLayer.removeFromSuperlayer()
            disabledBorderLayer?.removeFromSuperlayer()
        }
        gradientLayer.removeFromSuperlayer()
        disabledGradientLayer.removeFromSuperlayer()
        
        super.backgroundColor = .clear
        
        if borderWidth > 0 {
            borderLayer              = CAShapeLayer()
            borderLayer!.path        = borderBezierPath.cgPath
            borderLayer!.lineWidth   = borderWidth
            borderLayer!.strokeColor = borderColor.cgColor
            borderLayer!.fillColor   = UIColor.clear.cgColor
            borderLayer?.backgroundColor   = UIColor.clear.cgColor
            
            disabledBorderLayer              = CAShapeLayer()
            disabledBorderLayer!.path        = borderBezierPath.cgPath
            disabledBorderLayer!.lineWidth   = borderWidth
            disabledBorderLayer!.strokeColor = borderColor.withAlphaComponent(0.3).cgColor
            disabledBorderLayer!.fillColor   = UIColor.clear.cgColor
            disabledBorderLayer?.fillRule    = CAShapeLayerFillRule.evenOdd
            disabledLayer?.insertSublayer(disabledBorderLayer!, at: 0)
        }
        
        if let blurEffect = config.blurEffect {
            gaussianLayer?.removeFromSuperlayer()
            
            gaussianLayer = CAShapeLayer()
            gaussianLayer!.fillColor = UIColor.clear.cgColor
            gaussianLayer!.shadowOpacity = 1.0
            gaussianLayer!.shadowColor = blurEffect.color.cgColor
            gaussianLayer!.shadowPath  = bezierPath.cgPath
            gaussianLayer!.shadowRadius = blurEffect.radius

            gradientLayer.masksToBounds = true
            gradientLayer.addSublayer(gaussianLayer!)
        }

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
                
        if let highlightedLayer = self.highlightedLayer, gradientLayer.superlayer != nil {
            highlightedLayer.removeFromSuperlayer()
            layer.insertSublayer(highlightedLayer, above: gradientLayer)
        }
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        self.updateFrames()
    }
    
    private func insertEnabledLayers() {
        disabledLayer?.removeFromSuperlayer()
        if borderWidth > 0, let borderLayer = self.borderLayer {
            borderLayer.removeFromSuperlayer()
            layer.insertSublayer(borderLayer, at: 0)
            layer.insertSublayer(gradientLayer, above: borderLayer)
        } else if let highlightedLayer = self.highlightedLayer {
            layer.insertSublayer(gradientLayer, below: highlightedLayer)
        } else {
            layer.insertSublayer(gradientLayer, at: 0)
        }
        if let fontColor = config.fontColor {
            setTitleColor(fontColor, for: .normal)
        }
        setupShadow()
    }
    
    private func insertDisabledLayers() {
        guard let disabledLayer = self.disabledLayer else { return }
        gradientLayer.removeFromSuperlayer()
        borderLayer?.removeFromSuperlayer()
        layer.insertSublayer(disabledLayer, at: 0)
        if let fontColor = config.fontColor {
            setTitleColor(fontColor.withAlphaComponent(0.3), for: .normal)
        }
        setupShadow()
    }
    
    private func updateFrames() {
        let shapeFrame = CGRect(x: self.borderWidth, y: self.borderWidth, width: bezierPath.bounds.width, height: bezierPath.bounds.height)
        
        let shapeBorderFrame = CGRect(origin: CGPoint(x: shapeFrame.minX - borderWidth/2, y: shapeFrame.minY - borderWidth/2),
                                      size: shapeFrame.size)
        borderLayer?.path = borderBezierPath.cgPath
        borderLayer?.frame = shapeBorderFrame
        
        disabledBorderLayer?.path  = borderBezierPath.cgPath
        disabledBorderLayer?.frame = shapeBorderFrame
        
        disabledLayer?.frame = bounds
        
        highlightedLayer?.path = bezierPath.cgPath
        highlightedLayer?.frame = shapeFrame
        
        if let insets = config.blurEffect?.inset {
            gaussianLayer?.shadowPath  = bezierPath.cgPath
            gaussianLayer?.frame = CGRect(x: insets.left,
                                          y: insets.top,
                                          width: shapeFrame.width + insets.right,
                                          height: frame.height + insets.bottom)
        }
        
        let shapeMask  = CAShapeLayer()
        shapeMask.path = bezierPath.cgPath
        gradientLayer.mask  = shapeMask
        gradientLayer.frame = shapeFrame
        
        let disabledShapeMask  = CAShapeLayer()
        disabledShapeMask.path = bezierPath.cgPath
        disabledGradientLayer.mask  = disabledShapeMask
        disabledGradientLayer.frame = shapeFrame
        
        setupShadow()
    }
    
    func setupShadow() {
        guard showShadow else { return }
        if showShadow && isEnabled {
            layer.shadowPath    = shadowBezierPath
            layer.shadowOpacity = 0.6
            layer.shadowRadius  = 10.0
            layer.shadowColor   = shadowColor.cgColor
        } else {
            layer.shadowColor = UIColor.clear.cgColor
        }
    }
}
