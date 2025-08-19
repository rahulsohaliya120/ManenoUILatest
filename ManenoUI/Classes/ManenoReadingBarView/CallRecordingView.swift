//
//  CallRecordingView.swift
//  ManenoUI
//
//  Created by Evgeniya on 25.08.2021.
//

import UIKit

public protocol CallRecordingViewDelegate {
    func numberOfUsers(_ recordingView: CallRecordingView) -> Int
    func userBarView(_ recordingView: CallRecordingView, at index: Int) -> UserPicBarView
}

public class CallRecordingView: UIView {
    private let leftStackView = UIStackView()
    private let centerStackView = UIStackView()
    private let rightStackView = UIStackView()
    private let timeLabel = UILabel()

    private var _allUsers = [UserPicBarView]()
    private var timer: Timer?

    private var lastValue: Double? = 0 {
        didSet {
            text = lastValue?.timeString() ?? ""
        }
    }
    public var delegate: CallRecordingViewDelegate? {
        didSet {
            reloadData()
        }
    }
    
    public let quizzButton = RoundedButton(frame: CGRect(origin: .zero,
                                                         size: CGSize(width: 40, height: 40)))
    
    public var allUsers: [UserPicBarView] {
        return _allUsers
    }
    
    public var text: String? {
        set { timeLabel.text = newValue }
        get { timeLabel.text }
    }
    
    public override var intrinsicContentSize: CGSize {
        return CGSize(width: 405, height: 64)
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        timeLabel.textColor = .v2_manenoWhite
        timeLabel.font = ManenoTextStyle.paragraphBold4.font.scaled()
        
        layer.borderWidth = 2.0
        layer.borderColor = UIColor.v2_manenoWhite.cgColor
        
        quizzButton.setBackgroundImage(.manenoButtonQuizz, for: .normal)
        addSubview(quizzButton)
        quizzButton.translatesAutoresizingMaskIntoConstraints = false
        quizzButton.heightAnchor.constraint(equalTo: self.heightAnchor).isActive = true
        quizzButton.widthAnchor.constraint(equalTo: quizzButton.heightAnchor).isActive = true
        quizzButton.leadingAnchor.constraint(equalTo: self.leadingAnchor).isActive = true

        leftStackView.spacing      = -12
        leftStackView.axis         = .horizontal
        leftStackView.distribution = .fillProportionally
        addSubview(leftStackView)
        leftStackView.translatesAutoresizingMaskIntoConstraints = false
        leftStackView.leadingAnchor.constraint(equalTo: quizzButton.trailingAnchor, constant: 20.0).isActive = true
        leftStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
                
        rightStackView.spacing      = -12
        rightStackView.axis         = .horizontal
        rightStackView.distribution = .fillProportionally
        addSubview(rightStackView)
        rightStackView.translatesAutoresizingMaskIntoConstraints = false
        rightStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8.0).isActive = true
        rightStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        
        centerStackView.axis         = .horizontal
        centerStackView.distribution = .fillProportionally
        addSubview(centerStackView)
        centerStackView.translatesAutoresizingMaskIntoConstraints = false
        centerStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        centerStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }

    private func reloadData() {
        guard let delegate = self.delegate else { return }
        
        for i in 0..<delegate.numberOfUsers(self) {
            let userView = delegate.userBarView(self, at: i)
            switch userView.position {
            case .left:
                self.leftStackView.addArrangedSubview(userView)
                
            case .right:
                self.rightStackView.addArrangedSubview(userView)
            }
        }
        self.centerStackView.addArrangedSubview(timeLabel)
    }
    
    //MARK: - Timer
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

