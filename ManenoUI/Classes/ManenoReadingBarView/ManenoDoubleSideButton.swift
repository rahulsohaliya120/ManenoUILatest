//
//  ManenoDoubleSideButton.swift
//  ManenoUI
//
//  Created by Evgeniya on 11.07.2021.
//

import UIKit
import ManenoAccessibility

public class ManenoDoubleSideButton: UIControl {
    private let buttonStackView = UIStackView()
    private let leftButton  = UIButton()
    private let rightButton = UIButton()
    
    private var labelWidthConstraint: NSLayoutConstraint?
    private var leadingConstraint: NSLayoutConstraint?
    private var trailingConstraint: NSLayoutConstraint?
    private var topConstraint: NSLayoutConstraint?
    private var bottomConstraint: NSLayoutConstraint?

    private var imageWidthConstraints: [NSLayoutConstraint] = []
    private var imageHeightConstraints: [NSLayoutConstraint] = []

    private var leftLeftStateImages = [UIControl.State.RawValue : UIImage]()
    private var leftStateImages     = [UIControl.State.RawValue : UIImage]()
    
    private var rightRightStateImages = [UIControl.State.RawValue : UIImage]()
    private var rightStateImages      = [UIControl.State.RawValue : UIImage]()
    
    private let contentStack   = UIStackView()
    private lazy var leftLeftImageView  = UIImageView(frame: CGRect(origin: .zero, size: imageSize))
    private lazy var leftImageView  = UIImageView(frame: CGRect(origin: .zero, size: imageSize))
    
    private lazy var rightRightImageView  = UIImageView(frame: CGRect(origin: .zero, size: imageSize))
    private lazy var rightImageView = UIImageView(frame: CGRect(origin: .zero, size: imageSize))
    
    private let titleLabel = UILabel()
    
    private var isLeftLeftVisible: Bool {
        leftLeftStateImages.values.count > 0
    }
    private var isLeftVisible: Bool {
        leftStateImages.values.count > 0
    }
    
    private var isRightRightVisible: Bool {
        rightRightStateImages.values.count > 0
    }
    
    private var isRightVisible: Bool {
        rightStateImages.values.count > 0
    }
    
    private let borderLayer = CAShapeLayer()
    private var bezierPath: UIBezierPath {
        let newTfSize = self.bounds.insetBy(dx:borderLayer.borderWidth, dy: borderLayer.borderWidth).size
        return UIBezierPath.buttonPath(for: newTfSize, type: .textfield)
    }
    private var borderPath: UIBezierPath {
        let newTfSize = self.bounds.insetBy(dx: borderLayer.borderWidth/2, dy: borderLayer.borderWidth/2).size
        return UIBezierPath.buttonPath(for: newTfSize, type: .textfield)
    }
    
    public override var intrinsicContentSize: CGSize {
        let textWidth = text?.width(with: font.lineHeight, font: font) ?? 0
        var width = contentInsets.left + contentInsets.right
        
        var numberOfElements: CGFloat = 0
        if text != nil {
            numberOfElements += 1
            width += textWidth
        }
        if isLeftVisible {
            numberOfElements += 1
            width += imageSize.width
        }
    
        if isRightVisible {
            numberOfElements += 1
            width += imageSize.width
        }
        
        if isLeftLeftVisible {
            numberOfElements += 1
            width += imageSize.width
        }
        
        if isRightRightVisible {
            numberOfElements += 1
            width += imageSize.width
        }
        
        width = width + spacing * (numberOfElements - 1)
        
        let textHeight = font.lineHeight + contentInsets.top + contentInsets.bottom
        let imageHeight = imageSize.height + contentInsets.top + contentInsets.bottom
        return CGSize(width: width, height: max(textHeight, imageHeight))
    }
    
    public var spacing: CGFloat = CGFloat(8.0).scaled() {
        didSet {
            contentStack.spacing = spacing
        }
    }
    
    public var imageSize = CGSize(width: CGFloat(24.0).scaled(), height: CGFloat(24.0).scaled()) {
        didSet {
            for constraint in imageHeightConstraints {
                constraint.constant = imageSize.height
            }
            for constraint in imageWidthConstraints {
                constraint.constant = imageSize.width
            }
        }
    }
    
    public var contentInsets = UIEdgeInsets(top:    CGFloat(8.0).scaled(),
                                            left:   CGFloat(22.0).scaled(),
                                            bottom: CGFloat(8.0).scaled(),
                                            right:  CGFloat(22.0).scaled()) {
        didSet {
            bottomConstraint?.constant = -contentInsets.bottom
            topConstraint?.constant      = contentInsets.top
            leadingConstraint?.constant  = contentInsets.left
            trailingConstraint?.constant = -contentInsets.right
        }
    }
    
    public override var isSelected: Bool {
        didSet {
            updateImageIfNeeded()
        }
    }
    
    public var text: String? {
        set {
            titleLabel.text = newValue
            titleLabel.isHidden = text == nil
            let textWidth = text?.width(with: font.lineHeight, font: font) ?? 0

            if let labelWidthConstraint = self.labelWidthConstraint {
                labelWidthConstraint.constant = textWidth
            } else {
                self.labelWidthConstraint = titleLabel.widthAnchor.constraint(equalToConstant: textWidth)
                self.labelWidthConstraint!.isActive = true
            }
        }
        get { titleLabel.text }
    }
    
    public enum Style {
        case `default`
        case noBorder
        case textField //the same border as textField has
    }
    
    public let style: Style
    
    public var font: UIFont {
        set { titleLabel.font = newValue }
        get { titleLabel.font }
    }
    
    public var color: UIColor {
        set { titleLabel.textColor = newValue }
        get { titleLabel.textColor }
    }
    
    public init(style: Style = .default) {
        self.style = style
        super.init(frame: .zero)
        setupUI()
    }
    
    public init(frame: CGRect, style: Style = .default) {
        self.style = style
        super.init(frame: frame)
        setupUI()
    }
    
    public required init?(coder: NSCoder) {
        self.style = .default
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        contentStack.spacing      = spacing
        contentStack.axis         = .horizontal
        contentStack.alignment    = .center
        contentStack.distribution = .fillProportionally
        contentStack.isUserInteractionEnabled = false
        
        addSubview(contentStack)
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        topConstraint = contentStack.topAnchor.constraint(equalTo: topAnchor,constant: contentInsets.top)
        topConstraint!.isActive = true

        bottomConstraint = contentStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -contentInsets.bottom)
        bottomConstraint!.isActive = true
        
        trailingConstraint = contentStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -contentInsets.right)
        trailingConstraint!.isActive = true

        leadingConstraint = contentStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: contentInsets.left)
        leadingConstraint!.isActive = true
//left image
        leftLeftImageView.isUserInteractionEnabled = false
        leftLeftImageView.isHidden = true
        leftLeftImageView.contentMode  = .scaleAspectFit
        leftLeftImageView.translatesAutoresizingMaskIntoConstraints = false
        let leftLeftHeightConstraint = leftLeftImageView.heightAnchor.constraint(equalToConstant: imageSize.height)
        leftLeftHeightConstraint.isActive = true
        imageHeightConstraints.append(leftLeftHeightConstraint)
        
        let leftLeftWidthConstraint = leftLeftImageView.widthAnchor.constraint(equalToConstant: imageSize.width)
        leftLeftWidthConstraint.isActive = true
        imageWidthConstraints.append(leftLeftWidthConstraint)
        
        //rightRight image
        rightRightImageView.isUserInteractionEnabled = false
        rightRightImageView.isHidden = true
        rightRightImageView.contentMode  = .scaleAspectFit
        rightRightImageView.translatesAutoresizingMaskIntoConstraints = false
        let rightRightHeightConstraint = rightRightImageView.heightAnchor.constraint(equalToConstant: imageSize.height)
        rightRightHeightConstraint.isActive = true
        imageHeightConstraints.append(rightRightHeightConstraint)
        
        let rightRightWidthConstraint = rightRightImageView.widthAnchor.constraint(equalToConstant: imageSize.width)
        rightRightWidthConstraint.isActive = true
        imageWidthConstraints.append(rightRightWidthConstraint)

        leftImageView.isUserInteractionEnabled = false
        leftImageView.isHidden = true
        leftImageView.contentMode  = .scaleAspectFit
        leftImageView.translatesAutoresizingMaskIntoConstraints = false
        let leftWidthConstraint = leftImageView.widthAnchor.constraint(equalToConstant: imageSize.width)
        leftWidthConstraint.isActive = true
        imageWidthConstraints.append(leftWidthConstraint)

        let leftHeightConstraint = leftImageView.heightAnchor.constraint(equalToConstant: imageSize.height)
        leftHeightConstraint.isActive = true
        imageHeightConstraints.append(leftHeightConstraint)
        
        rightImageView.isUserInteractionEnabled = false
        rightImageView.isHidden = true
        rightImageView.contentMode = .scaleAspectFit
        rightImageView.translatesAutoresizingMaskIntoConstraints = false
        let rigthHeightConstraint = rightImageView.heightAnchor.constraint(equalToConstant: imageSize.height)
        rigthHeightConstraint.isActive = true
        imageHeightConstraints.append(rigthHeightConstraint)
        
        let rigthWidthConstraint = rightImageView.widthAnchor.constraint(equalToConstant: imageSize.width)
        rigthWidthConstraint.isActive = true
        imageWidthConstraints.append(rigthWidthConstraint)
        
        titleLabel.isUserInteractionEnabled = false
        titleLabel.isHidden = true
        
        contentStack.addArrangedSubview(leftLeftImageView)
        contentStack.addArrangedSubview(leftImageView)
        contentStack.addArrangedSubview(titleLabel)
        contentStack.addArrangedSubview(rightImageView)
        contentStack.addArrangedSubview(rightRightImageView)
        
        setupTextLabel()
        
        buttonStackView.spacing      = 0
        buttonStackView.axis         = .horizontal
        buttonStackView.distribution = .fillEqually
        buttonStackView.isHidden = true
        
        addSubview(buttonStackView)
        buttonStackView.translatesAutoresizingMaskIntoConstraints = false
        
        buttonStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        buttonStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        buttonStackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        buttonStackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive   = true
        
        leftButton.setTitle(nil, for: .normal)
        
        rightButton.setTitle(nil, for: .normal)
        buttonStackView.addArrangedSubview(leftButton)
        buttonStackView.addArrangedSubview(rightButton)
        
        setupStyle()
    }
    
    private func setupStyle() {
        switch style {
        case .default:
            layer.borderColor = UIColor.v2_manenoWhite.cgColor
            layer.borderWidth = 2.0
            clipsToBounds     = true

        case .textField:
            borderLayer.lineWidth   = 2
            borderLayer.strokeColor = UIColor.v2_manenoBlueLight.cgColor
            borderLayer.fillColor   = UIColor.clear.cgColor
            borderLayer.backgroundColor = UIColor.clear.cgColor
            
            layer.addSublayer(borderLayer)
            
        case .noBorder:
            layer.borderColor = UIColor.clear.cgColor
            layer.borderWidth = 0.0
        }
    }
    
    private func setupTextLabel() {
        titleLabel.textColor = .v2_manenoWhite
        titleLabel.font      = ManenoTextStyle.paragraphBold1.font.scaled()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        switch style {
        case .default:
            layer.cornerRadius = min(bounds.size.width, bounds.size.height) / 2

        case .textField:
            let maskLayer  = CAShapeLayer()
            maskLayer.path = bezierPath.cgPath
            layer.mask = maskLayer
            
            borderLayer.path = borderPath.cgPath
            
        case .noBorder:
            break
            
        }
    }
    
    func setLeftLeftImage(_ leftImage: UIImage?, for state: UIControl.State) {
        leftLeftStateImages[state.rawValue] = leftImage
        updateImageIfNeeded()
    }
    
    func setLeftImage(_ leftImage: UIImage?, for state: UIControl.State) {
        leftStateImages[state.rawValue] = leftImage
        updateImageIfNeeded()
    }
    
    func setRightRightImage(_ rightImage: UIImage?, for state: UIControl.State) {
        rightRightStateImages[state.rawValue] = rightImage
        updateImageIfNeeded()
    }
    
    func setRightImage(_ rightImage: UIImage?, for state: UIControl.State) {
        rightStateImages[state.rawValue] = rightImage
        updateImageIfNeeded()
    }
    
    func updateImageIfNeeded() {
        for (imgView, states) in [(rightImageView, rightStateImages),
                                  (leftImageView, leftStateImages),
                                  (leftLeftImageView, leftLeftStateImages),
                                  (rightRightImageView, rightRightStateImages)] {
            if let img = states[state.rawValue] {
                imgView.image = img
            } else if isSelected, let selectedImg = states[UIControl.State.selected.rawValue] {
                imgView.image = selectedImg
            } else {
                imgView.image = states[UIControl.State.normal.rawValue]
            }
            let isImageHidden = states.values.count == 0
            imgView.isHidden = isImageHidden
        }
        
    }
    
    public func addLeftTarget(_ target: Any?, action: Selector, for controlEvents: UIControl.Event) {
        leftButton.addTarget(target, action: action, for: controlEvents)
        buttonStackView.isHidden = false
    }
    
    public func addRightTarget(_ target: Any?, action: Selector, for controlEvents: UIControl.Event) {
        rightButton.addTarget(target, action: action, for: controlEvents)
        buttonStackView.isHidden = false
    }
    
    open override func beginTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
        if rightButton.allTargets.count > 0 || leftButton.allTargets.count > 0 {
            return false
        } else {
            return true
        }
    }
}

//TODO - move to accessibility ?

extension Double {
    func scaled() -> Double {
        return ceil(self * Double(FontMetrics.scaler))
    }
}

extension CGFloat {
    func scaled() -> CGFloat {
        return ceil(self * FontMetrics.scaler)
    }
}

extension Int {
    func scaled() -> Int {
        return self * Int(FontMetrics.scaler)
    }
}
