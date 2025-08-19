//
//  CounterView.swift
//  ManenoUI
//
//  Created by Evgeniya on 13.07.2020.
//

import UIKit

public class DisabledCounterView: CounterView {
    public var disableText: String? = "NOT AVAILABLE" {
        didSet {
            if isDisable {
                text = disableText
            }
        }
    }
    public var defaultText: String?
    
    public var defaultTextStyle : ManenoTextStyle
    public var defaultCountStyle: ManenoTextStyle
    
    private var _isDisable: Bool = false {
        didSet {
            guard _isDisable != oldValue else { return }
            
            if _isDisable {
                isCountHidden = true
                textStyle  = ManenoTextStyle.Level.white.style()
                countStyle = ManenoTextStyle.Level.disable.style()
                text       = disableText
            } else {
                isCountHidden = false
                textStyle  = defaultTextStyle
                countStyle = defaultCountStyle
                text       = defaultText
            }
        }
    }
    
    public var isDisable: Bool {
        set { _isDisable = newValue }
        get { return _isDisable}
    }
    
    public override init() {
        self.defaultTextStyle  = ManenoTextStyle.Level.white.style()
        self.defaultCountStyle = ManenoTextStyle.Level.white.style()
        
        super.init()

        self.defaultTextStyle  = self.textStyle
        self.defaultCountStyle = self.countStyle
        self.defaultText       = self.text
        
        self.customConstraints = Constraints(insets: UIEdgeInsets.init(top: 4.0, left: 8.0, bottom: 6.0, right: 8.0), textMargin: 0, defaultHeight: 22.0)

        setup()
    }
    
    required init?(coder: NSCoder) {
        self.defaultTextStyle  = ManenoTextStyle.Level.white.style()
        self.defaultCountStyle = ManenoTextStyle.Level.white.style()
        
        super.init()
        self.defaultTextStyle  = super.textStyle
        self.defaultCountStyle = super.countStyle
        self.defaultText       = super.text
        
        setup()
    }
    
    private func setup() {
        isDisable = true
    }
}


public class CounterView: UIView {
    private let backgroundLayer = CAShapeLayer()
    
    private var bgPath: UIBezierPath {
        return UIBezierPath(roundedRect: CGRect(origin: .zero, size: bounds.size),
                            byRoundingCorners: .allCorners,
                            cornerRadii: CGSize(width: bounds.height / 2, height: bounds.height / 2))
    }
    
    private lazy var stackView: UIStackView = { return UIStackView(arrangedSubviews: [self.textLabel, self.badgeView]) }()
    private let textLabel = UILabel()
    private let badgeView = BadgeView()
    
    //MARK: - public
    
    
    
    public struct Constraints {
        public let insets        : UIEdgeInsets
        public let textMargin    : CGFloat
        public let defaultHeight : CGFloat
        
        public init(insets: UIEdgeInsets, textMargin: CGFloat, defaultHeight: CGFloat) {
            self.insets        = insets
            self.textMargin    = textMargin
            self.defaultHeight = defaultHeight
        }
        
        public init() {
            self.insets        = UIEdgeInsets.init(top: 4.0, left: 8.0, bottom: 6.0, right: 4.0)
            self.textMargin    = 3.0
            self.defaultHeight = 22.0
        }
    }
    
    public var customConstraints = Constraints() {
        didSet {
            setupConstraints()
        }
    }
    
    public var text: String? {
        set {
            textLabel.text = newValue
            invalidateIntrinsicContentSize()
        }
        get { return textLabel.text }
    }
    
    public var count: String? {
        set {
            badgeView.text = newValue
            invalidateIntrinsicContentSize()
        }
        get { badgeView.text }
    }
    
    public var countStyle: ManenoTextStyle = ManenoTextStyle.Level.saffron.style() {
        didSet {
            badgeView.font             = countStyle.font
            badgeView.textColor        = countStyle.color
            backgroundLayer.fillColor = countStyle.color.cgColor
            invalidateIntrinsicContentSize()
        }
    }
    
    public var textStyle: ManenoTextStyle = ManenoTextStyle.Level.white.style() {
        didSet {
            textLabel.font      = textStyle.font
            textLabel.textColor = textStyle.color
            badgeView.bgColor   = textStyle.color
            
            invalidateIntrinsicContentSize()
        }
    }
    
    public var isCountHidden: Bool {
        set { badgeView.isHidden = newValue }
        get { return badgeView.isHidden }
    }
    
    public override var intrinsicContentSize: CGSize {
        let counterSize = badgeView.intrinsicContentSize
        let textSize    = textLabel.intrinsicContentSize
        
        let badgeWidth = isCountHidden ? 0 : customConstraints.textMargin + counterSize.width
        let width  = customConstraints.insets.left + textSize.width + badgeWidth + customConstraints.insets.right
        let height = customConstraints.insets.top + max(textSize.height, counterSize.height) + customConstraints.insets.bottom
        
        return CGSize(width: width, height: max(height, customConstraints.defaultHeight))
    }
    
    public init() {
        let frame = CGRect(origin: .zero, size: CGSize(width: 100, height: 40))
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
        backgroundColor = .clear
        setupConstraints()
        
        badgeView.font      = countStyle.font
        badgeView.textColor = countStyle.color
        
        textLabel.font      = textStyle.font
        textLabel.textColor = textStyle.color
        invalidateIntrinsicContentSize()
    }
    
    private func setupConstraints() {
        stackView.removeFromSuperview()
        
        badgeView.translatesAutoresizingMaskIntoConstraints = false
        
        stackView.axis         = .horizontal
        stackView.spacing      = customConstraints.textMargin
        stackView.distribution = .fillProportionally
        
        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -customConstraints.insets.right).isActive = true
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: customConstraints.insets.left).isActive = true
        stackView.topAnchor.constraint(equalTo: topAnchor, constant: customConstraints.insets.top).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -customConstraints.insets.bottom).isActive = true
    }
    
    private func setupLayers() {
        backgroundLayer.removeFromSuperlayer()
        
        backgroundLayer.path        = bgPath.cgPath
        backgroundLayer.fillColor   = countStyle.color.cgColor
        layer.insertSublayer(backgroundLayer, at: 0)
        
        badgeView.bgColor = textStyle.color
        updateFrames()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        updateFrames()
    }
    
    private func updateFrames() {
        backgroundLayer.path  = bgPath.cgPath
        backgroundLayer.frame = bounds
    }
}
