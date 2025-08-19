//
//  QuizOptionView.swift
//  ManenoUI
//
//  Created by Evgeniya on 18.02.2022.
//

import Foundation
import UIKit

public class QuizOptionView: UIView {
    private var borderLayer = CAShapeLayer()
    private let textLabel   = UILabel()
    private let iconView    = UIImageView()
    private let button      = UIButton()
    
    enum Constants: Equatable {
        case device(iphone: Bool)
        static let unselectedBorderWidth: CGFloat = 1.5
        static let selectedBorderWidth: CGFloat = 3.0
        var size: CGSize {
            return self == .device(iphone: true) ? CGSize(width: 80, height: 45) : CGSize(width: 190, height: 110)
        }
        var iconSizeWidth: CGFloat {
            return self == .device(iphone: true) ? 16.0 : 32.0
        }
        var cornerRadius: CGFloat {
            return self == .device(iphone: true) ? 8.0 : 16.0
        }
        static let correctImageName = ""
        static let wrongImageName = UIImage.Colored.manenoCloseRed
    }
    
    public var text: String? {
        set { textLabel.text = newValue }
        get { textLabel.text }
    }
    
    var is4Inches = UIDevice.IS_4_INCHES()
    
    var index: Int = 0
    var didTapped: (() -> ())?
    var customCellHeight: CGFloat?

    public override var intrinsicContentSize: CGSize {
        if let customCellHeight = customCellHeight {
            return CGSize(width: Constants.device(iphone: isPhone).size.width, height: customCellHeight)
        }
        return Constants.device(iphone: isPhone).size
    }
    
    private var bezierPath: UIBezierPath {
        return UIBezierPath(roundedRect: bounds, cornerRadius: Constants.device(iphone: isPhone).cornerRadius)
    }
    var isPhone = false
    
    var isSelected: Bool = false {
        didSet {
            updateApperance()
        }
    }
    
    var isCorrect: Bool = true {
        didSet {
            iconView.image = isCorrect ? UIImage.Colored.manenoCheckOn : UIImage.Colored.manenoCloseRed
            borderLayer.lineDashPattern = isCorrect || !isSelected ? nil : [5.5, 5.5]
        }
    }
    
    public init(isPhone: Bool, customCellHeight: CGFloat? = nil) {
        self.isPhone = isPhone
        self.customCellHeight = customCellHeight
        super.init(frame: .zero)
        setup()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        setupBorder()
        setupLabels()
        updateApperance()
        setupButtons()
        setupIcons()
    }
    
    private func setupButtons() {
        button.setTitle(nil, for: .normal)
        button.addTarget(self, action: #selector(onButton(_:)), for: .touchUpInside)
        addSubview(button)
        button.pinToSuperview()
    }
    
    private func setupIcons() {
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(iconView)
        iconView.centerYAnchor.constraint(equalTo: self.topAnchor).isActive = true
        iconView.centerXAnchor.constraint(equalTo: self.centerXAnchor).isActive = true
        iconView.heightAnchor.constraint(equalTo: self.widthAnchor).isActive = true
        iconView.widthAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).iconSizeWidth).isActive = true
    }
    
    @objc private func onButton(_ button: UIButton) {
        didTapped?()
    }
    
    private func setupBorder() {
        backgroundColor = .clear
        borderLayer.path        = bezierPath.cgPath
        borderLayer.lineWidth   = Constants.unselectedBorderWidth
        borderLayer.strokeColor = UIColor.v2_manenoBlueLight.cgColor
        borderLayer.fillColor   = UIColor.white.cgColor
        layer.addSublayer(borderLayer)
    }
    
    private func updateFrames() {
        let shapeFrame = CGRect(x: Constants.unselectedBorderWidth, y: Constants.unselectedBorderWidth, width: bezierPath.bounds.width, height: bezierPath.bounds.height)

        let shapeBorderFrame = CGRect(origin: CGPoint(x: shapeFrame.minX - Constants.unselectedBorderWidth/2, y: shapeFrame.minY - Constants.unselectedBorderWidth/2),
                                      size: shapeFrame.size)
        borderLayer.path = bezierPath.cgPath
        borderLayer.frame = shapeBorderFrame
    }
    
    private func setupLabels() {
        textLabel.numberOfLines = 0
        textLabel.textAlignment = .center
        addSubview(textLabel)
        textLabel.pinToSuperview(with: .init(top: 2, left: 2, bottom: 2, right: 2))
    }
    
    private func updateApperance() {
        textLabel.font = isPhone ? (is4Inches ? ManenoTextStyle.paragraphBold8.font : ManenoTextStyle.paragraphBold2.font) : ManenoTextStyle.button1.font
        textLabel.textColor = .v2_manenoTextPrimary
        
        if isSelected {
            iconView.isHidden = false
            iconView.image = isCorrect ? UIImage.Colored.manenoCheckOn : UIImage.Colored.manenoCloseRed
            borderLayer.lineWidth = Constants.selectedBorderWidth
            borderLayer.lineDashPattern = isCorrect ? nil : [5.5, 5.5]
        } else {
            iconView.isHidden = true
            borderLayer.lineWidth = Constants.unselectedBorderWidth
            borderLayer.lineDashPattern = nil
        }
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        updateFrames()
    }
}
