//
//  ManenoCallReadingView.swift
//  ManenoUI
//
//  Created by Evgeniya on 17.08.2021.
//

import UIKit
import ManenoAccessibility

public class ManenoCallReadingView: UIView {
    private enum Constants {
        static let textStyle = UIFont.manenoButton2()
        static let spacing: CGFloat = 26.0
        static let leadingSpace: CGFloat = 10.0
        static let borderWidth: CGFloat = 2.0
        static let buttonHeight: CGFloat = 40.0
    }
    
    private var lastValue: Double? = 0 {
        didSet {
            timeText = lastValue?.timeString() ?? ""
        }
    }
    private var timer: Timer?
    private let stackView    = UIStackView()
    private let timeLabel    = UILabel()

    public let muteButton   = UIButton.manenoButton(with: .circleMute)
    public let cancelButton = UIButton.manenoButton(with: .declineCall)
    
    public var timeText: String? {
        set { timeLabel.text = newValue }
        get { timeLabel.text }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    deinit {
        stopTimer()
    }
    
    public override var intrinsicContentSize: CGSize {
        /* - hide to follow the design, will need it if user speaks more that hours
         let width = Constants.spacing * 2 + Constants.leadingSpace * 2
        let textWidth = timeText?.width(with: Constants.textStyle) ?? 0
        let width = (width + textWidth) * FontMetrics.scaler */
        
        let height = (Constants.buttonHeight + Constants.leadingSpace * 2)

        return CGSize(width: 200, height: height)
    }
    
    private func setupUI() {
        muteButton.heightAnchor.constraint(equalToConstant: Constants.buttonHeight).isActive = true
        muteButton.widthAnchor.constraint(equalToConstant: Constants.buttonHeight).isActive = true
        
        cancelButton.heightAnchor.constraint(equalToConstant: Constants.buttonHeight).isActive = true
        cancelButton.widthAnchor.constraint(equalToConstant: Constants.buttonHeight).isActive = true
        
        layer.borderWidth = Constants.borderWidth
        layer.borderColor = UIColor.v2_manenoWhite.cgColor
        
        timeLabel.textColor = UIColor.v2_manenoWhite
        timeLabel.font = Constants.textStyle.scaled()
                
        setupStackView()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
    }
    
    private func setupStackView() {
        stackView.axis         = .horizontal
        stackView.distribution = .equalSpacing
        stackView.addArrangedSubview(muteButton)
        stackView.addArrangedSubview(timeLabel)
        stackView.addArrangedSubview(cancelButton)
        
        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.leadingSpace).isActive = true
        stackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        stackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }
    
    public func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(runTimer), userInfo: nil, repeats: true)
    }
    
    public func stopTimer() {
        timer?.invalidate()
        lastValue = nil
    }
    
    @objc private func runTimer() {
        if let lastValue = self.lastValue {
            self.lastValue = lastValue + 1
        } else {
            lastValue = 0
        }
    }
}
