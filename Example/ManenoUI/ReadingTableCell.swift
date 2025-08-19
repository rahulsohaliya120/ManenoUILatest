//
//  ReadingTableCellVM.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 06.07.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit
import Lottie

class ReadingTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { ReadingTableCell.self }
    let configuration: Configuration
    
    var showUserList: ((UIView) -> ())?
    
    enum Configuration {
        case `default`
        case custom
        case clockIndicator
    }
    
    init(configuration: Configuration) {
        self.configuration = configuration
    }
}


class ReadingTableCell: UITableViewCell, BaseCellProtocol {
    private let tabBar = ManenoReadingBarView(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
    private var narrationButton: ManenoDoubleSideButton?
    private var speedButton: ManenoDoubleSideButton?
    private var musicButton: ManenoDoubleSideButton?


    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    private func setup() {
        guard let vm = viewModel as? ReadingTableCellVM else { return }
        contentView.addSubview(tabBar)
        tabBar.translatesAutoresizingMaskIntoConstraints = false
        tabBar.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0).isActive = true
        tabBar.centerXAnchor.constraint(equalTo: contentView.centerXAnchor).isActive = true
        tabBar.bottomAnchor.constraint(equalTo: contentView.bottomAnchor).isActive = true
        backgroundColor = .v2_manenoBackgroundDark

        switch vm.configuration {
        case .default:
            tabBar.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20).isActive = true

            speedButton = tabBar.addSpeedButton(to: .left)
            speedButton!.text = "Reading speed x1"
            speedButton!.addLeftTarget(self, action: #selector(onSpeedLeft(_:)), for: .touchUpInside)
            speedButton!.addRightTarget(self, action: #selector(onSpeedRight(_:)), for: .touchUpInside)

            let counterLabel = tabBar.addCounterLabel()
            counterLabel.leftText = "2.00 "
            counterLabel.rightText = "/ 56.00"
            
            _ = tabBar.addBackwardButton()
            _ = tabBar.addPlayButton()
            _ = tabBar.addForwardButton()
            _ = tabBar.addSleepTimerButton()

        case .custom:
            tabBar.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20).isActive = true

            let counterLabel = tabBar.addCounterLabel()
            counterLabel.leftText = "35 "
            counterLabel.rightText = "/ 50 pages"

            speedButton = tabBar.addSpeedButton(to: .center)
            speedButton!.text = "1.5x"

            narrationButton = tabBar.addNarrationButton()
            narrationButton!.addTarget(self, action: #selector(onNarration(_:)), for: .touchUpInside)

            musicButton = tabBar.addMusicButton()
            musicButton!.text = "Music"
            musicButton!.addTarget(self, action: #selector(onMusic(_:)), for: .touchUpInside)
            
            tabBar.slider.value = 0.7
            tabBar.slider.addTarget(self, action: #selector(onSliderChanged(_:)), for: .valueChanged)
            
        case .clockIndicator:
            clipsToBounds = false
            contentView.clipsToBounds = false
            tabBar.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 50).isActive = true
            let animationView = AnimationView()
            animationView.loopMode = .loop
            animationView.animation =  Animation.named("Dragon")
            animationView.contentMode = .scaleAspectFit
            animationView.play()
            let clockIndicatorControl = tabBar.addClockIndicator(contentView: animationView)
            clockIndicatorControl.timeText = "0h : 4m : 2s"
            clockIndicatorControl.addTarget(self, action: #selector(onClockIndicator(_:)), for: .touchUpInside)

            let callPanelView = tabBar.addCallPanel()
            callPanelView.muteButton.addTarget(self, action: #selector(onMute(_:)), for: .touchUpInside)
            callPanelView.cancelButton.addTarget(self, action: #selector(onDecline(_:)), for: .touchUpInside)
            callPanelView.startTimer()
            
            
            let undoButton = tabBar.addUndoButton()
            undoButton.addTarget(self, action: #selector(onUndo(_:)), for: .touchUpInside)

            let userCallingPanel = tabBar.addUsersPanel()
            userCallingPanel.delegate = self
            userCallingPanel.quizzButton.addTarget(self, action: #selector(onQuizz(_:)), for: .touchUpInside)
            userCallingPanel.startTimer()
        }
    }
    
    @objc func onNarration(_ control: UIControl) {
        self.narrationButton!.isSelected = !self.narrationButton!.isSelected
        print("On narration")
    }
    
    @objc func onMusic(_ control: UIControl) {
        guard let vm = viewModel as? ReadingTableCellVM else { return }
        vm.showUserList?(control)
        print("On music")
    }
    
    @objc func onSpeedLeft(_ control: UIControl) {
        let defaultValue: CGFloat = 30.0
        if tabBar.contentInsets.left == defaultValue {
            tabBar.contentInsets = UIEdgeInsets(top: 0, left: 165, bottom: 0, right: 165)
            tabBar.sliderInset   = (165, 165)
        } else {
            tabBar.contentInsets = UIEdgeInsets(top: 0, left: defaultValue, bottom: 0, right: defaultValue)
            tabBar.sliderInset   = (0, 0)
        }
    }
    
    @objc func onSpeedRight(_ control: UIControl) {
        print("speedRight")
    }
    
    @objc func onSliderChanged(_ slider: UISlider) {
        print("onSliderChanged")
    }
    
    @objc func onClockIndicator(_ slider: UISlider) {
        print("onClockIndicator")
    }
    
    @objc func onMute(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        print("onMute")
    }
    
    @objc func onDecline(_ sender: UIButton) {
        print("onDecline")
    }
    
    @objc func onUndo(_ sender: UIButton) {
        print("onUndo")
    }
    
    @objc func onQuizz(_ sender: UIButton) {
        print("onQuizz")
    }
}


extension ReadingTableCell: CallRecordingViewDelegate {
    func numberOfUsers(_ recordingView: CallRecordingView) -> Int {
        return 4
    }
    
    func userBarView(_ recordingView: CallRecordingView, at index: Int) -> UserPicBarView {
        let userPicView = UserPicBarView()
        userPicView.badge = index + 1
        userPicView.userURL = URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci")

        switch index {
        case 0:
            userPicView.position = .left
            userPicView.state = .active

        case 1:
            userPicView.position = .right
            userPicView.state = .disable
            
        case 2:
            userPicView.position = .right
            userPicView.state = .disable
            
        case 3:
            userPicView.badge = nil
            userPicView.position = .right
            userPicView.state = .deactive
            
        default:
            break
        }
        return userPicView
    }
}
