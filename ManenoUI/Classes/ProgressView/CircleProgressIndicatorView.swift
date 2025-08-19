//
//  CircleProgressIndicatorView.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.02.2022.
//

import Foundation
import UIKit

public class CircleProgressIndicatorView: UIView {
    private let foregroundLayer = CAShapeLayer()
    private let backgroundLayer = CAShapeLayer()

    private var startDate: Date?
    private(set) var progress: CGFloat = 0

    public var animationDuration: CGFloat = 6.0
    
    public var indicatorColor: UIColor? {
        didSet {
            foregroundLayer.strokeColor = indicatorColor?.cgColor
        }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        drawBackgroundLayer()
        drawForegroundLayer()
    }
    
    private func setupUI() {
        indicatorColor  = .red
        backgroundColor = .white
        drawBackgroundLayer()
        drawForegroundLayer()
    }
    
    private func drawForegroundLayer() {
        let startAngle = CGFloat.pi * 0.5
        let endAngle = 2 * CGFloat.pi + startAngle
        
        let radius = bounds.width
        let circleCenter = CGPoint(x: self.bounds.width / 2, y: self.bounds.height / 2)
        let path = UIBezierPath(arcCenter: circleCenter, radius: radius/2, startAngle: startAngle, endAngle: endAngle, clockwise: true)
        
        foregroundLayer.path        = path.cgPath
        foregroundLayer.lineWidth   = 3
        foregroundLayer.fillColor   = UIColor.clear.cgColor
        foregroundLayer.strokeColor = self.indicatorColor?.cgColor
        foregroundLayer.strokeEnd   = self.progress
        
        layer.addSublayer(self.foregroundLayer)
    }
    
    private func drawBackgroundLayer() {
        let startAngle = CGFloat.pi * 0.5
        let endAngle = 2 * CGFloat.pi + startAngle

        let radius = bounds.width
        let circleCenter = CGPoint(x: self.bounds.width / 2, y: self.bounds.height / 2)
        let path = UIBezierPath(arcCenter: circleCenter, radius: radius/2, startAngle: startAngle, endAngle: endAngle, clockwise: true)
        
        backgroundLayer.path        = path.cgPath
        backgroundLayer.lineWidth   = 3
        backgroundLayer.fillColor   = UIColor.clear.cgColor
        backgroundLayer.strokeColor = UIColor.v2_manenoWhite.cgColor
        backgroundLayer.strokeEnd   = endAngle
        layer.addSublayer(self.backgroundLayer)
    }
    
    private func setProgress(_ progress: CGFloat, animated: Bool) {
        let before = self.progress
        let after = progress
        let diff = after - before
        
        self.progress = after
        foregroundLayer.strokeEnd = before
        drawForegroundLayer()

        if animated {
            let animation = CABasicAnimation(keyPath: #keyPath(CAShapeLayer.strokeEnd))
            animation.fromValue = before
            animation.toValue   = after
            animation.duration  = Double(diff * self.animationDuration)

            self.foregroundLayer.add(animation, forKey: "foregroundAnimation")
        }
    }
    
    //MARK: - Public
    public func forseReset() {
        foregroundLayer.removeAllAnimations()
        progress = 0
        foregroundLayer.strokeEnd = 0
        drawForegroundLayer()
        setProgress(0.0, animated: true)
    }
    
    public func startAnimation() {
        startDate = Date()
        progress = 0.0
        foregroundLayer.strokeEnd = self.progress
        drawForegroundLayer()
        setProgress(1.0, animated: true)
    }
    
    public func stopAnimation() {
        self.foregroundLayer.removeAllAnimations()
        guard let startDate = self.startDate else { return }
        let interval = Date().timeIntervalSince(startDate)
        let progress = Double(interval) / Double(self.animationDuration)
        let after = CGFloat((progress * 10).rounded()/10)
        
        self.progress = after
        foregroundLayer.strokeEnd = after
        drawForegroundLayer()
        self.startDate = nil
    }
}
