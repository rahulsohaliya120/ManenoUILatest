//
//  ManenoProgressView.swift
//  ManenoUI
//
//  Created by Evgeniya on 11.07.2020.
//

import UIKit
import ManenoAccessibility

public class ManenoProgressView: UIView {
    enum Constants {
        static var thumbnailSizeMultiplier: CGFloat = 1.3
        static var bgLineWidth: CGFloat = 2.0
        static var thumbnailBorder: CGFloat = 3.0
    }
    private var backgroundLayer: CAShapeLayer?
    private var progressLayer: CAShapeLayer?
    private var thumbnailLayer: CAShapeLayer!

    var progressWidth: CGFloat {
        var progress = self.progress
        progress = min(ceil(progress*100)/100, 1)
        
        let calculatedWidth = (self.bounds.width - progressHeight) * progress
        return calculatedWidth + progressHeight
    }
    
    public override var intrinsicContentSize: CGSize {
        return CGSize(width: 75.0 * FontMetrics.scaler , height: 4.0 * FontMetrics.scaler)
    }
    
    public weak var delegate: ProgressProtocol?
    
    public enum Style {
        case blue
        case white
        case custom(UIColor, UIColor, UIColor)
        
        func bgColor() -> UIColor {
            switch self {
            case .white:
                return UIColor.white.withAlphaComponent(0.5)
                
            case .blue:
                return UIColor.color(from: "#ACDCF2")
                
            case .custom(let bgColor, _, _):
                return bgColor
            }
        }
        
        func thumbColor() -> UIColor {
            switch self {
            case .white:
                return UIColor.white

            case .blue:
                return UIColor.manenoBgDodgerBlue

            case .custom(_, _, let thumbColor):
                return thumbColor
            }
        }

        func tintColor() -> UIColor {
            switch self {
            case .white:
                return UIColor.white

            case .blue:
                return UIColor.manenoBgPictionBlue

            case .custom(_, let tintColor, _):
                return tintColor
            }
        }
    }
    
    public var style: Style = .blue
    public var progressHeight: CGFloat = 4.0 * FontMetrics.scaler
    
    private var _progress: CGFloat = 0.0 {
        didSet { setup() }
    }
    
    public var progress: CGFloat {
        set {
            let newProgress = CGFloat(Int(newValue * 100))/100
            _progress = newProgress
        }
        get {
            return _progress
        }
    }
    
    public var isThumbnailHidden: Bool = true {
        didSet {
            thumbnailLayer?.isHidden = isThumbnailHidden
        }
    }
    
    public func setProgress(_ progress: CGFloat, animated: Bool, duration: Double) {
        if animated {
            if let progressLayer = self.progressLayer {
                progressLayer.removeFromSuperlayer()
            }
            
            let relativeProgress = min(ceil(progress*100)/100, 1)
            let progressWidth = self.bounds.width * relativeProgress
            
            let fromPath = progressPath(for: 1.0).cgPath
            let toPath   = progressPath(for: progressWidth).cgPath
            
            progressLayer = getProgressLayer()
            layer.insertSublayer(progressLayer!, above: backgroundLayer)
            progressLayer!.addAnimation(from: fromPath, to: toPath, duration: duration)
        } else {
            self.progress = progress
        }
    }
    
    public func show(animated: Bool, duration: Double) {
        if animated {
            backgroundLayer?.removeFromSuperlayer()
            
            let fromPath = progressPath(for: 1.0).cgPath
            let toPath   = progressPath(for: bounds.width).cgPath
            
            backgroundLayer = getBgLayer()
            layer.insertSublayer(backgroundLayer!, at: 0)

            backgroundLayer!.addAnimation(from: fromPath, to: toPath, duration: duration)
        } else {
            setup()
        }
    }
    
    //can change progress by touch
    public var isTouchable = true
    
    public init() {
        super.init(frame: CGRect(origin: .zero, size: CGSize(width: 75.0 * FontMetrics.scaler, height: 4.0 * FontMetrics.scaler)))
        setup()
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    public override func draw(_ rect: CGRect) {
        super.draw(rect)
        setup()
    }
    
    func setup() {
        if let progressLayer = self.progressLayer {
            progressLayer.removeFromSuperlayer()
        }
        
        backgroundLayer?.removeFromSuperlayer()
        backgroundColor = .clear
        
        backgroundLayer       = getBgLayer()
        backgroundLayer!.path = progressPath(for: bounds.width).cgPath
        layer.insertSublayer(backgroundLayer!, at: 0)
        
        progressLayer       = getProgressLayer()
        progressLayer!.path = progressPath(for: progressWidth).cgPath
        layer.insertSublayer(progressLayer!, above: backgroundLayer)
        
        thumbnailLayer?.removeFromSuperlayer()
        
        thumbnailLayer          = getThumbnailLayer()
        thumbnailLayer.isHidden = isThumbnailHidden
        layer.insertSublayer(thumbnailLayer, above: progressLayer!)

        setNeedsDisplay()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        updateFrames()
    }
    
    private func getBgLayer() -> CAShapeLayer {
        let backgroundLayer       = CAShapeLayer()
        backgroundLayer.fillColor = style.bgColor().cgColor
        backgroundLayer.strokeColor = style.bgColor().cgColor
        backgroundLayer.lineWidth = Constants.bgLineWidth
        return backgroundLayer
    }
    
    private func getThumbnailLayer() -> CAShapeLayer {
        let thumbnailLayer       = CAShapeLayer()
        thumbnailLayer.fillColor   = style.thumbColor().cgColor
        thumbnailLayer.backgroundColor   = style.thumbColor().cgColor
        thumbnailLayer.borderColor = UIColor.v2_manenoWhite.cgColor
        thumbnailLayer.borderWidth = Constants.thumbnailBorder
        return thumbnailLayer
    }
    
    
    private func getProgressLayer() -> CAShapeLayer {
        let progressLayer       = CAShapeLayer()
        progressLayer.fillColor = style.tintColor().cgColor
        return progressLayer
    }
    
    private func progressPath(for width: CGFloat) -> UIBezierPath {
        let height = progressHeight
        return UIBezierPath(roundedRect: CGRect(origin: .zero, size: CGSize(width: width, height: height)),
                            byRoundingCorners: .allCorners,
                            cornerRadii: CGSize(width: height / 2, height: height / 2))
    }
    
    
    private func updateFrames() {
        backgroundLayer?.path = progressPath(for: bounds.width).cgPath
        backgroundLayer?.frame = CGRect(x: 0, y: (bounds.height - progressHeight) / 2, width: bounds.width, height: progressHeight)

        progressLayer?.path = progressPath(for: progressWidth).cgPath
        progressLayer?.frame = CGRect(x: 0, y: (bounds.height - progressHeight) / 2, width: progressWidth, height: progressHeight)

        let multipliedHeight = progressHeight * Constants.thumbnailSizeMultiplier
        thumbnailLayer.cornerRadius = multipliedHeight / 2
        thumbnailLayer.frame = CGRect(x: progressWidth - multipliedHeight ,
                                       y: (bounds.height - multipliedHeight) / 2,
                                       width: multipliedHeight, height: multipliedHeight)
    }
    
    private func updateProgress(with touch: UITouch) {
        guard isTouchable else { return }
        let newPoint    = touch.location(in: self)
        let newProgress = newPoint.x / bounds.width
        guard newProgress > 0 && newProgress <= 1  else { return }
        progress = newProgress
    }
    
    //MARK: - Touches
    
    public override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        updateProgress(with: touch)
        delegate?.touchBegan(sender: self, event: event)
    }
    
    public override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        updateProgress(with: touch)
        delegate?.touchChanged(sender: self, event: event)
    }
    
    public override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        delegate?.touchEnd(sender: self, event: event)
    }
    
    public override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        delegate?.touchEnd(sender: self, event: event)
    }
    
}

extension CAShapeLayer {
    func addAnimation(from fromPath: CGPath, to toPath: CGPath, duration: Double = 3.0) {
        CATransaction.begin()
        let progressAnimation                   = CABasicAnimation(keyPath: "path")
        progressAnimation.duration              = duration
        progressAnimation.fromValue             = fromPath
        progressAnimation.toValue               = toPath
        progressAnimation.isRemovedOnCompletion = false
        progressAnimation.fillMode              = CAMediaTimingFillMode.forwards
        
        self.path = toPath
        self.add(progressAnimation, forKey: progressAnimation.keyPath)
    }
}
