//
//  ManenoGradientView.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.07.2020.
//

import UIKit

public class ManenoRadientGradientView: UIView {
    private let colors: [UIColor]
    
    public init(colors: [UIColor]) {
        self.colors = colors
        super.init(frame: .zero)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func applyGradient() {
        let cgColors  = colors.compactMap({ $0.cgColor }) as CFArray
        let endRadius = sqrt(pow(frame.width/2, 2) + pow(frame.height/2, 2))
        let center    = CGPoint(x: bounds.size.width / 2, y: bounds.size.height / 2)
        let gradient  = CGGradient(colorsSpace: nil, colors: cgColors, locations: nil)
        let context   = UIGraphicsGetCurrentContext()
        
        context?.drawRadialGradient(gradient!, startCenter: center, startRadius: 0.0, endCenter: center, endRadius: endRadius, options: CGGradientDrawingOptions.drawsBeforeStartLocation)
    }
    
    public override func draw(_ rect: CGRect) {
        super.draw(rect)
        applyGradient()
    }
}
public class ManenoGradientView: UIView {
    public override class var layerClass: AnyClass {
        return CAGradientLayer.self
    }

    public func setupGradient(_ colors: [UIColor], direction: CAGradientLayer.Direction = .topToBottom, locations: [Double] = []) {
        guard let gradientLayer = self.layer as? CAGradientLayer else { return }
        
        let (startPoint, endPoint) = direction.gradientPoint()
        gradientLayer.startPoint   = startPoint
        gradientLayer.endPoint     = endPoint
        gradientLayer.colors       = colors.map({ $0.cgColor })
        gradientLayer.locations    = locations.map({ NSNumber(value: $0) })
    }
    
    public func reset() {
        guard let gradientLayer = self.layer as? CAGradientLayer else { return }
        gradientLayer.colors = []
    }
}
