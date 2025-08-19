//
//  ManenoTipProgressView.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.09.2021.
//

import UIKit
import ManenoAccessibility

class ManenoTipProgressView: UIView {
    private let stackView = UIStackView()
    private let textStackView = UIStackView()

    private let leftLabel  = UILabel()
    private let rightLabel = UILabel()
    private let tipsLabel  = UILabel()

    private let progressView = ManenoProgressView(frame: CGRect(origin: .zero,
                                                        size: CGSize(width: 12.0 * FontMetrics.scaler,
                                                                     height: 224.0 * FontMetrics.scaler)))
    
    public var progress: CGFloat {
        set { progressView.progress = newValue }
        get { progressView.progress }
    }
    
    public var leftText: String? {
        set { leftLabel.text = newValue }
        get { leftLabel.text }
    }
    
    public var rightText: String? {
        set { rightLabel.text = newValue }
        get { rightLabel.text }
    }
    
    public var tipsText: String? {
        set { tipsLabel.text = newValue }
        get { tipsLabel.text }
    }
    
    public override var intrinsicContentSize: CGSize {
        let popupWidth = self.bounds.size.width
        let popupHeight = stackView.spacing * 2 + progressView.progressHeight + tipsLabel.font.lineHeight + leftLabel.font.lineHeight
        return CGSize(width: popupWidth, height: popupHeight)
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
        setupTextStackView()
        setupLabels()
        setupStackView()
    }

    private func setupStackView() {
        stackView.clipsToBounds = false
        stackView.axis         = .vertical
        stackView.distribution = .fill
        stackView.spacing      = 18.0
        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        stackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive   = true
    }
    
    private func setupTextStackView() {
        textStackView.axis         = .horizontal
        textStackView.distribution = .fillEqually
        textStackView.spacing      = 18.0
    }
    
    private func setupLabels() {
        leftLabel.textColor = .v2_manenoBlueLight
        leftLabel.font      = ManenoTextStyle.paragraphBold3.font
        leftLabel.textAlignment = .left
        textStackView.addArrangedSubview(leftLabel)

        rightLabel.textColor = .v2_manenoBlueLight
        rightLabel.font      = ManenoTextStyle.paragraphBold3.font
        rightLabel.textAlignment = .right
        textStackView.addArrangedSubview(rightLabel)
        
        stackView.addArrangedSubview(textStackView)
        
        progressView.progressHeight = 12.0
        progressView.style = .custom(.v2_manenoBlue2, .manenoBgDenim, .v2_manenoBlueDark)
        stackView.addArrangedSubview(progressView)
        
        tipsLabel.textColor = .v2_manenoTextPrimary
        tipsLabel.font      = ManenoTextStyle.paragraph4.font
        tipsLabel.textAlignment = .center
        stackView.addArrangedSubview(tipsLabel)
    }
}
