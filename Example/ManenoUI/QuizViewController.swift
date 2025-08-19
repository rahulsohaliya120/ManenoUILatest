//
//  QuizViewController.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 18.02.2022.
//  Copyright © 2022 CocoaPods. All rights reserved.
//

import ManenoUI
import UIKit
import ManenoAccessibility

class QuizViewController: UIViewController {
//    var onContinue: ((ReadingLevelDetails) -> Void)?

    @IBOutlet private var verticalStackView: UIStackView!

    @IBOutlet private var contentView: UIView!
    @IBOutlet private var widthDragonContainerConstraint: NSLayoutConstraint!
    @IBOutlet private var dragonContainerView: UIView!
    @IBOutlet private var progressBarView: QuizProgressBarView!
    @IBOutlet private var circleProgressView: CircleProgressIndicatorView!
    @IBOutlet private var timerLabel: UILabel!

    private let timer = CountdownTimer()
    private var optionsView: QuizOptionsView!
    private var continueButton: PrimaryButtonSmall!
    
    var vm = QuizViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        setupLocalizationUpdates()
        setupAccessibility()
        setupNotification()
        rotateContentViews()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupContinueVisibility()
    }
    
    private func setup() {
        view.backgroundColor = .v2_manenoBackgroundLight
        contentView.layer.cornerRadius = 32.0
        dragonContainerView.layer.cornerRadius = 16.0
        dragonContainerView.clipsToBounds = true
        
        setupProgressBar()
        setupButtons()
        setupOptinsView()
        setupTimerView()
        restartTimer()
//        setupVMCallbacks()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        runTimer()
    }
    
    private func runTimer() {
        circleProgressView.forseReset()
        timer.run()
        circleProgressView.startAnimation()
    }
    
    private func setupTimerView() {
        timerLabel.textAlignment = .center
        timerLabel.numberOfLines = 2
        timerLabel.textColor = .v2_manenoTextPrimary
        timerLabel.font = ManenoTextStyle.paragraphBold1.font
        
        circleProgressView.animationDuration = vm.duration
        timer.deadline = vm.duration
        circleProgressView.indicatorColor = .v2_manenoRed
        circleProgressView.backgroundColor = .clear
        
        timer.didStop = { [weak self] in
//            self?.timerLabel.text = nil
        }
        
        timer.updateTime = { [weak self] (timeStr, time) in
            guard let s = self else { return }
            s.timerLabel.text = "\(s.vm.timerPrefix)\n \(timeStr ?? "")"
        }
    }
    
    fileprivate func setupContinueVisibility() {
        continueButton.isEnabled = vm.isContinueEnabled
    }
    
    private func setupProgressBar() {
        progressBarView.delegate = self
        progressBarView.title    = vm.progressBarPrefix
    }
    
    private func setupOptinsView() {
        //fix correct bounds update on rotate screen
        optionsView?.removeFromSuperview()
        optionsView = QuizOptionsView(isPhone: UIDevice.current.userInterfaceIdiom == .phone)
        optionsView.delegate = self
        optionsView.backgroundColor = .clear
        verticalStackView.insertArrangedSubview(optionsView, at: 0)
        updateOptionsContent()
    }
    
    private func restartTimer() {
        circleProgressView.forseReset()
        timer.stop()
    }
    
    private func reloadOptionsView() {
        let isLandscape = UIDevice.current.orientation == .landscapeLeft || UIDevice.current.orientation == .landscapeRight
        let newNumberItemsInRow = isLandscape ? 3 : 2
        let needsReload = optionsView.numberOfOptionsInRow != newNumberItemsInRow

        if needsReload {
            setupOptinsView()
        } else {
            optionsView.reload()
            updateOptionsContent()
        }
    }
    
    private func updateOptionsContent() {
        let isLandscape = UIDevice.current.orientation == .landscapeLeft || UIDevice.current.orientation == .landscapeRight
        let newNumberItemsInRow = isLandscape ? 3 : 2
        optionsView.numberOfOptionsInRow = newNumberItemsInRow
        optionsView.title    = vm.questionText
        optionsView.subtitle = vm.descriptionText
    }
    
    
    private func setupButtons() {
        continueButton = PrimaryButtonSmall(frame: .zero, configuration: vm.continueButtonConfig)
        continueButton.setTitle(vm.continueButtonText, for: .normal)
        continueButton.addTarget(self, action: #selector(onContinue(_:)), for: .touchUpInside)
        continueButton.contentEdgeInsets = UIEdgeInsets(top: 17.0, left: 120.0, bottom: 17.0, right: 120.0)
        setupContinueVisibility()
        
        verticalStackView.addArrangedSubview(continueButton)
        continueButton?.translatesAutoresizingMaskIntoConstraints = false
        continueButton.heightAnchor.constraint(equalToConstant: 66.0).isActive = true
    }

    private func setupVMCallbacks() {
    }

    private func setupAccessibility() {
        //TODO: Do on a later stage
    }

    private func setupLocalizationUpdates() {
        //TODO: Do on a later stage
    }

    @objc func onContinue(_ sender: UIButton) {
        vm.onNext()
        reloadOptionsView()
        progressBarView.reload()
        setupContinueVisibility()
        runTimer()
    }

    private func setupNotification() {
        NotificationCenter.default.addObserver(forName: UIDevice.orientationDidChangeNotification,
                                               object: nil,
                                               queue: .main,
                                               using: didRotate(_:))
    }

    @objc private func didRotate(_ name: Notification) -> () {
        rotateContentViews()
    }

    private func rotateContentViews() {
        switch UIDevice.current.orientation {
        case .landscapeLeft, .landscapeRight:
            widthDragonContainerConstraint.constant = 570.0
            
        case .portrait, .portraitUpsideDown:
            ManenoLog("Portrait")
            widthDragonContainerConstraint.constant = 440.0            

        default:
            ManenoLog("other (such as face up & down)")
        }
        reloadOptionsView()
    }

    deinit {
        timer.stop()
        circleProgressView.stopAnimation()
        removeNotification()
    }

    private func removeNotification() {
        NotificationCenter.default.removeObserver(self)
    }

//    func update(_ model: ReadingLevelDetails?) {
//        vm.update(model)
//    }
}

extension QuizViewController: QuizProgressBarVieDelegate {
    func numberOfItems(for progressBarView: QuizProgressBarView) -> Int {
        return vm.maxNumberOfSteps
    }
    
    func status(for progressBarView: QuizProgressBarView, itemNumber: Int) -> QuizProgressView.Status {
        let currentStep = vm.currentStep
        if itemNumber < currentStep {
            return .success
        } else if itemNumber == currentStep {
            return .inProgress
        } else {
            return .none
        }
    }
}

extension QuizViewController: QuizOptionsViewDelegate {
    func isSelected(for optionsView: QuizOptionsView, itemIndex: Int) -> Bool {
        return vm.isSelected(at: itemIndex)
    }
    
    func numberOfItems(for optionsView: QuizOptionsView) -> Int {
        return vm.numberOfItems()
    }
    
    func didSelect(for optionsView: QuizOptionsView, itemIndex: Int) {
        vm.didSelect(at: itemIndex)
        optionsView.reload()
        setupContinueVisibility()
    }
    
    func title(for optionsView: QuizOptionsView, itemIndex: Int) -> String {
        return vm.title(for: itemIndex)
    }
    
    func canSelect(for optionsView: QuizOptionsView, itemIndex: Int) -> Bool {
        return true
    }
    
    func isCorrect(for optionsView: QuizOptionsView, itemIndex: Int) -> Bool {
        return true
    }
}
