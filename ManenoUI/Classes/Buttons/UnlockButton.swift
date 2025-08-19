//
//  UnlockButton.swift
//  ManenoUI
//
//  Created by Evgeniya on 24.12.2021.
//

import UIKit

public class UnlockButton: UIView {
    private enum Constants {
        static let sensitivity: CGFloat = 10.0
    }
    private var unlockTarget: AnyObject?
    private var unlockAction: Selector?

    private let thumbImageView = UIImageView()
    private let unlockLabel    = UILabel()
    private lazy var bgButton: PrimaryButtonSmall = {
        return PrimaryButtonSmall(frame: CGRect(origin: .zero, size: bounds.size),
                                  configuration: .v2_default)
    }()

    public var isEnabled: Bool = true {
        didSet {
            thumbImageView.alpha = isEnabled ? 1.0 : 0.5
            isUserInteractionEnabled = isEnabled
            bgButton.isEnabled = isEnabled
        }
    }
    
    public var text: String? {
        set { unlockLabel.text = newValue }
        get { unlockLabel.text }
    }
    
    public override var intrinsicContentSize: CGSize {
        return CGSize(width: 346.0, height: 66.0)
    }
    
    public override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        setupBgView()
        setupTextLabel()
        setupPanGesture()
        setupThumbnail()
        setupTextLabel()
    }

    private func setupDisabled() {

    }

    private func setupEnabled() {

    }
    
    private func setupTextLabel() {
        unlockLabel.text          = "Swipe to unequip"
        unlockLabel.textColor     = .v2_manenoWhite
        unlockLabel.font          = ManenoTextStyle.button1.font
        unlockLabel.textAlignment = .center
        unlockLabel.numberOfLines = 1
        unlockLabel.adjustsFontSizeToFitWidth = true
        unlockLabel.backgroundColor = .clear
        addSubview(unlockLabel)
        unlockLabel.frame = CGRect(origin: .zero,
                                   size: CGSize(width: bounds.width - minOffset(), height: bounds.height - 2.0))
        unlockLabel.center = center
    }
    
    private func setupThumbnail() {
        thumbImageView.image           = .Colored.manenoSwipe
        thumbImageView.backgroundColor = .v2_manenoWhite
        thumbImageView.isUserInteractionEnabled = false
        addSubview(thumbImageView)
        thumbImageView.frame = CGRect(origin: .zero, size: CGSize(width: thumbHeight(), height: thumbHeight()))
        reset()
    }
    
    private func setupPanGesture() {
        let gesture = UIPanGestureRecognizer(target: self, action:#selector(wasDragged(gestureRecognizer:)))
        addGestureRecognizer(gesture)
        isUserInteractionEnabled = true
    }
    
    @objc func wasDragged(gestureRecognizer: UIPanGestureRecognizer) {
        let translation = gestureRecognizer.translation(in:self)
        var newX = thumbImageView.center.x + translation.x
        newX = max(minOffset(), newX)
        newX = min(bounds.width - minOffset(), newX)
        gestureRecognizer.setTranslation(CGPoint.zero, in: self)
        
        
        switch gestureRecognizer.state {
        case .began:
            unlockLabel.textColor = UIColor.v2_manenoWhite.withAlphaComponent(0.4)
            
        case .ended, .cancelled:
            let maxX = bounds.width - minOffset() - Constants.sensitivity
            if newX < maxX {
                reset()
            } else {
                _ = unlockTarget?.perform(unlockAction)
                updateThumbPosition(to: bounds.width - minOffset())
                isUserInteractionEnabled = false
            }

        default:
            updateThumbPosition(to: newX)
        }
    }
    
    private func updateThumbPosition(to position: CGFloat) {
        thumbImageView.center = CGPoint(x:position, y:bounds.height/2 - 2.0)
    }

    private func setupBgView() {
        backgroundColor = .clear
        addSubview(bgButton)
        bgButton.pinToSuperview()
        reset()
    }
    
    private func setupMask() {
        thumbImageView.layer.cornerRadius = thumbImageView.bounds.height / 2
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        setupMask()
        let textHeight = bounds.height - 2.0
        unlockLabel.frame = CGRect(origin: .zero,
                                   size: CGSize(width: bounds.width - (minOffset() + thumbHeight() / 2 + 8.0) * 2, height: textHeight))
        unlockLabel.center = center
        thumbImageView.frame = CGRect(origin: .zero, size: CGSize(width: thumbHeight(),
                                                                  height: thumbHeight()))
        updateThumbPosition(to: minOffset())
    }
    
    public func addTarget(_ target: AnyObject?, action: Selector) {
        unlockTarget = target
        unlockAction = action
    }
    
    public func reset() {
        unlockLabel.textColor = .v2_manenoWhite
        isUserInteractionEnabled = true
        updateThumbPosition(to: minOffset())
    }
    
    private func thumbHeight() -> CGFloat {
        let thumbnailHeight = bounds.height - 30.0
        return max(40.0, thumbnailHeight)
    }
    
    private func minOffset() -> CGFloat {
        return thumbHeight() / 2 + 10.0
    }
}
