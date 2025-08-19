//
//  ManenoSleepProgressView.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.09.2021.
//

import UIKit
import ManenoAccessibility

public class ManenoSleepProgressView: UIView {
    private let minTextStyle = ManenoTextStyle.subheading3
    private let maxTextStyle = ManenoTextStyle.subheading3
    var leftWidthConstraint: NSLayoutConstraint?
    var rightWidthConstraint: NSLayoutConstraint?

    private let stackView = UIStackView()
    private let minLabel = UILabel()
    private let maxLabel = UILabel()
    
    private let durationView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 86, height: 60)))
    private let arrowView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 86, height: 60)))
    private let currentDurationLabel = UILabel()
    
    private let progressView = ManenoProgressView(frame: CGRect(origin: .zero,
                                                                size: CGSize(width: 21.0 * FontMetrics.scaler,
                                                                             height: 300.0 * FontMetrics.scaler)))
    public var progress: CGFloat {
        set {
            progressView.progress = newValue
            updateDurationViewFrame()
        }
        get { progressView.progress }
    }
    
    public var maxValue: String? {
        set {
            maxLabel.text = newValue
            let rightTextWidth = maxLabel.text?.width(with: maxTextStyle) ?? 0
            rightWidthConstraint?.constant = rightTextWidth
        }
        get { maxLabel.text }
    }
    
    public var minValue: String? {
        set {
            minLabel.text = newValue
            let leftTextWidth  = newValue?.width(with: minTextStyle) ?? 0
            leftWidthConstraint?.constant = leftTextWidth
        }
        get { minLabel.text }
    }
    
    public var customPreffix: String?
    public var max: Int? {
        didSet {
            var text = maxValue
            if let newMax = max {
                text = (customPreffix ?? "") + " \(newMax)"
            }
            maxLabel.text = text
            let rightTextWidth = maxLabel.text?.width(with: maxTextStyle) ?? 0
            rightWidthConstraint?.constant = rightTextWidth
        }
    }
    
    public var min: Int? {
        didSet {
            var text = minValue
            if let newMin = min {
                text = (customPreffix ?? "") + " \(newMin)"
            }
            minLabel.text = text
            let leftTextWidth  = minLabel.text?.width(with: minTextStyle) ?? 0
            leftWidthConstraint?.constant = leftTextWidth
        }
    }
    
    
    public var prefferedWidth: CGFloat?
    public override var intrinsicContentSize: CGSize {
        let width = prefferedWidth ?? super.intrinsicContentSize.width
        return CGSize(width: width, height: 100.0)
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
        setupMask()
        setupLabels()
        setupStackView()
        setupCurrentDurationViews()
    }
    
    public override func draw(_ rect: CGRect) {
        super.draw(rect)
        setupCurrentDurationViews()
    }
    
    private func setupStackView() {
        stackView.clipsToBounds = false
        stackView.axis         = .horizontal
        stackView.distribution = .fill
        stackView.spacing      = 18.0
        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        stackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive   = true
    }
    
    private func setupLabels() {
        minLabel.textColor = .v2_manenoTextPrimary
        minLabel.font      = minTextStyle.font
        minLabel.translatesAutoresizingMaskIntoConstraints = false
        leftWidthConstraint = minLabel.widthAnchor.constraint(equalToConstant: 100.0)
        leftWidthConstraint?.isActive = true
        stackView.addArrangedSubview(minLabel)
        
        progressView.progressHeight = 21.0
        progressView.delegate = self
        progressView.style = .custom(.v2_manenoBlue2, .manenoBgDenim, .v2_manenoBlueDark)
        progressView.isThumbnailHidden = false
        stackView.addArrangedSubview(progressView)

        maxLabel.textColor = .v2_manenoTextPrimary
        maxLabel.font      = maxTextStyle.font
        maxLabel.translatesAutoresizingMaskIntoConstraints = false
        rightWidthConstraint = maxLabel.widthAnchor.constraint(equalToConstant: 100.0)
        rightWidthConstraint?.isActive = true
        stackView.addArrangedSubview(maxLabel)
    }
    
    private func setupCurrentDurationViews() {
        currentDurationLabel.textColor = .v2_manenoTextPrimary
        currentDurationLabel.font      = UIFont.manenoButton3()
        durationView.layer.cornerRadius = 10.0
        durationView.addSubview(currentDurationLabel)
        currentDurationLabel.translatesAutoresizingMaskIntoConstraints = false
        currentDurationLabel.centerYAnchor.constraint(equalTo: durationView.centerYAnchor).isActive = true
        currentDurationLabel.centerXAnchor.constraint(equalTo: durationView.centerXAnchor).isActive = true
        
        durationView.addShadow()
        arrowView.addShadow()
        durationView.backgroundColor = .v2_manenoWhite
        addSubview(durationView)
        
        arrowView.backgroundColor = .v2_manenoWhite
        addSubview(arrowView)
        arrowView.translatesAutoresizingMaskIntoConstraints = false
        arrowView.heightAnchor.constraint(equalToConstant: 7).isActive = true
        arrowView.widthAnchor.constraint(equalToConstant: 22.0).isActive = true
        arrowView.centerXAnchor.constraint(equalTo: durationView.centerXAnchor).isActive = true
        arrowView.topAnchor.constraint(equalTo: durationView.bottomAnchor, constant: -1).isActive = true
        
        updateDurationViewFrame()
    }
    
    private func updateCurrentTextlabel() {
        if let customPreffix = customPreffix, let maxValue = max, let minValue = min {
            let currentProgress = progress * CGFloat(maxValue)
            let correctProgress = Swift.max(minValue, Int(currentProgress.rounded()))
            currentDurationLabel.text = "\(customPreffix) \(correctProgress)"
        } else {
            let maxMinutes = 60.0 * 60.0
            let currentProgress = Double(progress) * maxMinutes
            currentDurationLabel.text = currentProgress.timerString()
        }
    }
    
    fileprivate func textSize() -> CGSize {
        return CGSize(width: 86, height: 60)
    }
    
    fileprivate func updateDurationViewFrame() {
        let tipViewSize = textSize()
        durationView.frame = CGRect(origin: .zero, size: tipViewSize)
        let progressX = minLabel.frame.width + progressView.progressWidth + progressView.progressHeight / 2
        durationView.center = CGPoint(x: progressX, y: stackView.frame.origin.y - tipViewSize.height / 2 - 6.0)
        updateCurrentTextlabel()
    }
    
    private func setupMask() {
        let arrowPath = UIBezierPath.popupsPath(for: arrowView.bounds.size, type: UIBezierPath.PopupType.arrow1)
        
        let shapeMask  = CAShapeLayer()
        shapeMask.path = arrowPath.cgPath
        shapeMask.frame = arrowView.bounds
        arrowView.layer.mask = shapeMask
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        setupMask()
    }
}

extension ManenoSleepProgressView: ProgressProtocol {
    public func touchBegan(sender: UIView, event: UIEvent?) {
        guard sender == progressView else { return }
        updateDurationViewFrame()
    }
    
    public func touchChanged(sender: UIView, event: UIEvent?) {
        guard sender == progressView else { return }
        updateDurationViewFrame()
    }
    
    public func touchEnd(sender: UIView, event: UIEvent?) {
        guard sender == progressView else { return }
    }
}
