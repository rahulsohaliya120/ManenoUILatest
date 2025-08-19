//
//  LevelProgressView.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 19.10.2021.
//

import Foundation
import UIKit


public enum LevelProgressStyle {
    case normal
    case small
}

public class LevelProgressView: UIView {
    
    var levelLabel: UILabel
    var minLabel: UILabel
    var maxLabel: UILabel
    var valueLabel: UILabel
    var innerProgress: RoundedView
    var widthConstraint: NSLayoutConstraint?
    
    public var componentStyle: LevelProgressStyle = .normal {
        didSet {
            updateStyle()
        }
    }
    
    public var unitString = "" {
        didSet {
            updateLabels()
        }
    }
    public var headerString = "" {
        didSet {
            updateLabels()
        }
    }
    public var minValue = 0 {
        didSet {
            updateUI()
        }
    }
    public var maxValue = 1 {
        didSet {
            updateUI()
        }
    }
    public var currentValue = 0 {
        didSet {
            updateUI()
        }
    }
    
    enum Constants {
        static var sidePadding: CGFloat = 2.0
    }
    
    private var headerStyle: ManenoTextStyle {
        return ManenoTextStyle.custom(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoWhite, font: ManenoTextStyle.subheading1.font)
    }
    
    private var minMaxStyle: ManenoTextStyle {
        return ManenoTextStyle.custom(lightColor: .v2_manenoBlueDark, darkColor: .v2_manenoWhite, font: ManenoTextStyle.paragraphBold1.font)
    }
    
    private var valueStyle: ManenoTextStyle {
        return ManenoTextStyle.custom(lightColor: .v2_manenoWhite, darkColor: .v2_manenoWhite, font: ManenoTextStyle.captionSemiBold.font)
    }
    
    private var progressBackgroundColor: UIColor {
        return UIColor.dynamicColor(lightColor: UIColor.v2_manenoBlue, darkColor: UIColor.v2_manenoTextPrimary)
    }
    
    private var progressForegroundColor: UIColor {
        return UIColor.dynamicColor(lightColor: UIColor.v2_manenoBlueLight, darkColor: UIColor.v2_manenoGreyDark)
    }
    
    public override init(frame: CGRect) {
        levelLabel = UILabel(frame: .zero)
        minLabel = UILabel(frame: .zero)
        maxLabel = UILabel(frame: .zero)
        valueLabel = UILabel(frame: .zero)
        innerProgress = RoundedView(frame: .zero)
        
        super.init(frame: frame)
        
        setupViews()
        updateStyle()
    }
    
    required init?(coder: NSCoder) {
        levelLabel = UILabel(frame: .zero)
        minLabel = UILabel(frame: .zero)
        maxLabel = UILabel(frame: .zero)
        valueLabel = UILabel(frame: .zero)
        innerProgress = RoundedView(frame: .zero)
        
        super.init(coder: coder)
        
        setupViews()
        updateLabels()
        updateStyle()
    }
    
    private func setupViews() {
        translatesAutoresizingMaskIntoConstraints = false
        let verticalStack = UIStackView(frame: .zero)
        verticalStack.axis = .vertical
        verticalStack.spacing = 20.0
        addSubview(verticalStack)
        verticalStack.pinToSuperview()
        
        levelLabel.textAlignment = .center
        levelLabel.font = headerStyle.font
        levelLabel.textColor = headerStyle.color
        levelLabel.translatesAutoresizingMaskIntoConstraints = false
        verticalStack.addArrangedSubview(levelLabel)
        
        let horizontalStack = UIStackView(frame: .zero)
        horizontalStack.axis = .horizontal
        horizontalStack.spacing = 9.0
        verticalStack.addArrangedSubview(horizontalStack)
        
        minLabel.font = minMaxStyle.font
        minLabel.textColor = minMaxStyle.color
        minLabel.textAlignment = .center
        minLabel.translatesAutoresizingMaskIntoConstraints = false
        horizontalStack.addArrangedSubview(minLabel)
        
        let containerView = RoundedView(frame: .zero)
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.backgroundColor = progressBackgroundColor
        horizontalStack.addArrangedSubview(containerView)
        
        innerProgress.translatesAutoresizingMaskIntoConstraints = false
        innerProgress.backgroundColor = progressForegroundColor
        containerView.addSubview(innerProgress)
        innerProgress.leftAnchor.constraint(equalTo: containerView.leftAnchor, constant: Constants.sidePadding).isActive = true
        innerProgress.topAnchor.constraint(equalTo: containerView.topAnchor, constant: Constants.sidePadding).isActive = true
        innerProgress.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -Constants.sidePadding).isActive = true
        widthConstraint = innerProgress.widthAnchor.constraint(equalTo: containerView.widthAnchor,multiplier: 1.0, constant: -Constants.sidePadding * 2)
        widthConstraint?.isActive = true
        
        valueLabel.font = valueStyle.font
        valueLabel.textColor = valueStyle.color
        valueLabel.textAlignment = .center
        innerProgress.addSubview(valueLabel)
        valueLabel.pinToSuperview()
        
        maxLabel.font = minMaxStyle.font
        maxLabel.textColor = minMaxStyle.color
        maxLabel.textAlignment = .center
        maxLabel.translatesAutoresizingMaskIntoConstraints = false
        horizontalStack.addArrangedSubview(maxLabel)
        updateLabels()
    }
    
    private func updateStyle() {
        switch componentStyle {
        case .normal:
            minLabel.isHidden = false
            maxLabel.isHidden = false
            valueLabel.isHidden = false
            levelLabel.isHidden = false
        case .small:
            minLabel.isHidden = true
            maxLabel.isHidden = true
            valueLabel.isHidden = true
            levelLabel.isHidden = true
        }
    }
    
    private func updateLabels() {
        minLabel.text = "\(minValue)"
        maxLabel.text = "\(maxValue)"

        valueLabel.text = "\(currentValue) " + unitString
        levelLabel.text = headerString
    }
    
    private func updateUI(animated: Bool = false) {
        updateLabels()
        widthConstraint?.isActive = false
        
        widthConstraint = innerProgress.widthAnchor.constraint(equalTo: innerProgress.superview!.widthAnchor, multiplier: getMultiplier(), constant: -Constants.sidePadding * 2)
        widthConstraint?.isActive = true
        guard animated else {
            layoutIfNeeded()
            return
        }
        UIView.animate(withDuration: 0.3, delay: 0, options: .beginFromCurrentState) { [weak self] in
            self?.layoutIfNeeded()
        } completion: { isCompleted in
            
        }
    }
    
    private func getMultiplier() -> CGFloat {
        var multiplier: CGFloat = currentValue == 0 ? 0.01 : CGFloat(currentValue) / CGFloat(maxValue)
        multiplier = min(multiplier, 1.0)
        return multiplier
    }
    
    public func updateCurrent(value: Int, animated: Bool = false) {
        currentValue = value
        updateUI(animated: animated)
    }
    
}
