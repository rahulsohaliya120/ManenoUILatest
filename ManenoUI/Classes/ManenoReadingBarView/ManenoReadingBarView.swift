//
//  ManenoReadingBarView.swift
//  ManenoUI
//
//  Created by Evgeniya on 06.07.2021.
//

import UIKit
import ManenoAccessibility

public class ManenoReadingBarView: UIView {
    //MARK: - private
    private var sliderLeadingConstraint: NSLayoutConstraint?
    private var sliderTrailingConstraint: NSLayoutConstraint?

    private var leadingConstarint: NSLayoutConstraint?
    private var trailingConstarint: NSLayoutConstraint?

    private let leftStackView   = UIStackView()
    private let centerStackView = UIStackView()
    private let rightStackView  = UIStackView()
    
    //MARK: - public
    public enum Position {
        case left
        case center
        case right
    }
    public let slider = UISlider()
    public var sliderInset: (leading: CGFloat, trailing: CGFloat) = (0, 0) {
        didSet {
            sliderLeadingConstraint?.constant = sliderInset.leading
            sliderTrailingConstraint?.constant = -sliderInset.trailing
        }
    }
    
    public var contentInsets: UIEdgeInsets = UIEdgeInsets(top: 0, left: 30.0, bottom: 0, right: 30.0) {
        didSet {
            leadingConstarint?.constant = contentInsets.left
            trailingConstarint?.constant = -contentInsets.right
        }
    }
    public var buttonSpacing: CGFloat {
        set {
            leftStackView.spacing = newValue
            centerStackView.spacing = newValue
            rightStackView.spacing = newValue
        }
        get { leftStackView.spacing }
    }
    
    public var isIphone: Bool = (UIDevice.current.userInterfaceIdiom == .phone)
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .dynamicColor(lightColor: .v2_manenoBlueLight,
                                        darkColor: .v2_manenoBlueDark)
        
        setupLeftStackView()
        setupCenterStackView()
        setupRightStackView()
        setupSlider()
    }
    
    private func setupLeftStackView() {
        let initialSpace: CGFloat = 8.0
        
        leftStackView.spacing      = initialSpace
        leftStackView.axis         = .horizontal
        leftStackView.distribution = .fillProportionally
        addSubview(leftStackView)
        leftStackView.translatesAutoresizingMaskIntoConstraints = false
        leadingConstarint = leftStackView.leadingAnchor.constraint(equalTo: leadingAnchor,
                                               constant: contentInsets.left)
        leadingConstarint!.isActive = true
        leftStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
    }
    
    private func setupCenterStackView() {
        centerStackView.spacing      = buttonSpacing
        centerStackView.axis         = .horizontal
        centerStackView.distribution = .fillProportionally
        addSubview(centerStackView)
        centerStackView.translatesAutoresizingMaskIntoConstraints = false
        centerStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        centerStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        leftStackView.trailingAnchor.constraint(lessThanOrEqualTo: centerStackView.leadingAnchor,
                                                constant: -5).isActive = true
    }
    
    private func setupRightStackView() {
        rightStackView.spacing      = buttonSpacing
        rightStackView.axis         = .horizontal
        rightStackView.distribution = .fillProportionally
        addSubview(rightStackView)
        rightStackView.translatesAutoresizingMaskIntoConstraints = false
        trailingConstarint = rightStackView.trailingAnchor.constraint(equalTo: trailingAnchor,
                                                 constant: -contentInsets.right)
        trailingConstarint!.isActive = true
        rightStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        rightStackView.leadingAnchor.constraint(greaterThanOrEqualTo: centerStackView.trailingAnchor,                                                constant: 5).isActive = true
    }
    
    private func setupSlider() {
        slider.maximumTrackTintColor = UIColor.v2_manenoWhite.withAlphaComponent(0.4)
        slider.minimumTrackTintColor = UIColor.v2_manenoWhite
        addSubview(slider)
        slider.translatesAutoresizingMaskIntoConstraints = false
        
        sliderLeadingConstraint = slider.leadingAnchor.constraint(equalTo: self.leadingAnchor)
        sliderLeadingConstraint!.isActive = true
        
        sliderTrailingConstraint = slider.trailingAnchor.constraint(equalTo: self.trailingAnchor)
        sliderTrailingConstraint!.isActive = true

        slider.topAnchor.constraint(equalTo: self.topAnchor, constant: -14).isActive = true
    }
    
    
    public func add(customView: UIView, to position: Position) {
        switch position {
        case .left:
            leftStackView.addArrangedSubview(customView)
            
        case .center:
            centerStackView.addArrangedSubview(customView)
            
        case .right:
            rightStackView.addArrangedSubview(customView)
        }
    }
}


extension ManenoReadingBarView {
    public func addNarrationButton() -> ManenoDoubleSideButton {
        let narrationButton = ManenoDoubleSideButton.manenoButton(with: .narration)
        narrationButton.backgroundColor = backgroundColor
        
        add(customView: narrationButton, to: .center)
        return narrationButton
    }
    
    public func addMusicButton() -> ManenoDoubleSideButton {
        let musicButton = ManenoDoubleSideButton.manenoButton(with: .music)
        musicButton.backgroundColor = backgroundColor

        add(customView: musicButton, to: .center)
        return musicButton
    }
    
    public func addSpeedButton(to position: Position = .left) -> ManenoDoubleSideButton {
        let speedButton = ManenoDoubleSideButton.manenoButton(with: .speedLarge)
        speedButton.backgroundColor = backgroundColor

        add(customView: speedButton, to: position)
        return speedButton
    }
    
    public func addCounterLabel() -> CounterLabel {
        let label = CounterLabel()
        add(customView: label, to: .left)
        return label
    }
    
    public func addPlayButton() -> ManenoDoubleSideButton {
        let playButton             = ManenoDoubleSideButton.manenoButton(with: .play)
        playButton.backgroundColor = backgroundColor
        add(customView: playButton, to: .center)
        return playButton
    }
    
    public func addBackwardButton() -> ManenoDoubleSideButton {
        let backwardButton             = ManenoDoubleSideButton.manenoButton(with: .backward)
        backwardButton.backgroundColor = backgroundColor
        add(customView: backwardButton, to: .center)
        return backwardButton
    }
    
    public func addForwardButton() -> ManenoDoubleSideButton {
        let forwardButton             = ManenoDoubleSideButton.manenoButton(with: .forward)
        forwardButton.backgroundColor = backgroundColor
        add(customView: forwardButton, to: .center)
        return forwardButton
    }
    
    public func addSleepTimerButton() -> ManenoDoubleSideButton {
        let sleepButton = ManenoDoubleSideButton.manenoButton(with: .sleepTimer)
        sleepButton.backgroundColor = backgroundColor
        add(customView: sleepButton, to: .right)
        return sleepButton
    }
    
    public func addClockIndicator(contentView: UIView) -> ManenoClockIndicatorView {
        let userPicControl = ManenoClockIndicatorView(frame: CGRect(x: 0, y: 0, width: 100, height: 120), contentView: contentView, isIphone: self.isIphone, type: .original)
        add(customView: userPicControl, to: .right)
        userPicControl.badge = "8"
        sliderInset = (0, 125)
        return userPicControl
    }
    
    public func addCallPanel() -> ManenoCallReadingView {
        let callPanelView = ManenoCallReadingView(frame: CGRect(x: 0, y: 0, width: 196, height: 64))
        add(customView: callPanelView, to: .left)
        return callPanelView
    }
    
    public func addUndoButton() -> RoundedButton {
        let undoButton = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 64, height: 64)))
        undoButton.setBackgroundImage(.manenoButtonUndo, for: .normal)
        add(customView: undoButton, to: .center)
        return undoButton
    }
    
    public func addUsersPanel() -> CallRecordingView {
        let callPanelView = CallRecordingView(frame: CGRect(x: 0, y: 0, width: 405, height: 64))
        add(customView: callPanelView, to: .center)
        return callPanelView
    }
}
