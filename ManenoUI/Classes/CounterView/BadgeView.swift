//
//  CounterView.swift
//  ManenoUI
//
//  Created by Evgeniya on 13.07.2020.
//

import UIKit

class BadgeView: UIView {
    private let bgLayer = CAShapeLayer()
    private let textLabel = UILabel()
    
    private var circlePath: UIBezierPath {
        let counterSize = textLabel.intrinsicContentSize
        
        let height = counterSize.height + 1
        let width  = max(height, counterSize.width + 4.0)
        
        return UIBezierPath(roundedRect: CGRect(origin: .zero, size: CGSize(width: width, height: height)),
                            byRoundingCorners: .allCorners,
                            cornerRadii: CGSize(width: height / 2, height: height / 2))
    }
    
    public override var intrinsicContentSize: CGSize {
        return circlePath.bounds.size
    }
    
    var textColor: UIColor? {
        set { textLabel.textColor = newValue }
        get { return textLabel.textColor }
    }
    
    var text: String? {
        set { textLabel.text = newValue }
        get { return textLabel.text }
    }
    
    var font: UIFont? {
        set { textLabel.font = newValue }
        get { return textLabel.font }
    }
    
    var bgColor: UIColor? {
        didSet {
            bgLayer.fillColor = bgColor?.cgColor
        }
    }
    
    public init() {
        let frame = CGRect(origin: .zero, size: CGSize(width: 40, height: 22))
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    
    public override func draw(_ rect: CGRect) {
        super.draw(rect)
        setupLayers()
    }
    
    private func setup() {
        addSubview(textLabel)
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        
        textLabel.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        textLabel.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        
        textLabel.font      = UIFont.manenoMontserratOrSystem(of: 31.0, weight: .bold)
        textLabel.textColor = .white
        invalidateIntrinsicContentSize()
    }
    
    private func setupLayers() {
        bgLayer.removeFromSuperlayer()
        
        bgLayer.path        = circlePath.cgPath
        bgLayer.fillColor   = bgColor?.cgColor
        layer.insertSublayer(bgLayer, at: 0)
        updateFrames()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        updateFrames()
    }
    
    private func updateFrames() {
        bgLayer.path  = circlePath.cgPath
        let counterLayerBounds = circlePath.bounds
        let counterFrame = CGRect(x: textLabel.center.x - counterLayerBounds.width / 2,
                                  y: textLabel.center.y - counterLayerBounds.height / 2,
                                  width: counterLayerBounds.width,
                                  height: counterLayerBounds.height)
        bgLayer.frame = counterFrame
    }
    
}
