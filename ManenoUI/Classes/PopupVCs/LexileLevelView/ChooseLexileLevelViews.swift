//
//  ChooseLexileLevelViews.swift
//  ManenoUI
//
//  Created by Evgeniya on 20.12.2021.
//

import UIKit

public class ChooseLexileLevelViews: UIView {
    private let stackView = UIStackView()
    
    public override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .clear
        setupStackView()
        setupLexileLevelViews()
    }
    
    private func setupStackView() {
        stackView.axis         = .vertical
        stackView.distribution = .fillProportionally
        stackView.spacing      = 16.0
        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        stackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
//        stackView.pinToSuperview()
    }
    
    private func setupLexileLevelViews() {
        
        let userLevelView1 = LexileLevelView()//(frame:userLevelFrameNotSelected)
        
        userLevelView1.title           = "Lexile level"
        userLevelView1.isSelected      = false
        userLevelView1.delegate        = self
        userLevelView1.isInfoHidden    = false
        userLevelView1.descriptionText = "LIX 11-15 is appropriate for a 3-years-old child"
        userLevelView1.progress        = 0.5
        userLevelView1.minValue        = 1
        userLevelView1.maxValue        = 35
        stackView.addArrangedSubview(userLevelView1)
        
        let userLevelView2 = LexileLevelView()
        
        userLevelView2.title    = "Lexile level"
        userLevelView2.isSelected = false
        userLevelView2.delegate = self
        userLevelView2.descriptionText = "LIX 11-15 is appropriate for a 3-years-old child"
        userLevelView2.progress = 0.5
        userLevelView2.minValue = 1
        userLevelView2.maxValue = 35
        stackView.addArrangedSubview(userLevelView2)
        
        let userLevelView3 = LexileLevelView()
        
        userLevelView3.title      = "Lexile level"
        userLevelView3.isSelected = false
        userLevelView3.delegate   = self
        userLevelView3.descriptionText = "LIX 11-15 is appropriate for a 3-years-old child"
        userLevelView3.progress = 0.5
        userLevelView3.minValue = 1
        userLevelView3.maxValue = 35

//        userLevelView3.frame = userLevelFrameNotSelected
        stackView.addArrangedSubview(userLevelView3)
    }
    
    private func expand(_ index: Int) {
        guard index < stackView.arrangedSubviews.count,
              let userLvlView = stackView.arrangedSubviews[index] as? LexileLevelView else { return }
        userLvlView.isSelected = true
        userLvlView.removeFromSuperview()
        UIView.animate(withDuration:0.2) {
            self.stackView.insertArrangedSubview(userLvlView, at: index)
            self.setNeedsLayout()
            self.layoutIfNeeded()
        }
        UIView.animate(withDuration: 0.1, delay: 0.1, options: []) {
            userLvlView.select()
        }
    }
    
    private func hide(_ index: Int) {
        guard index < stackView.arrangedSubviews.count,
              let userLvlView = stackView.arrangedSubviews[index] as? LexileLevelView else { return }
        userLvlView.isSelected = false
        userLvlView.removeFromSuperview()
        UIView.animate(withDuration: 0.2) {
            self.stackView.insertArrangedSubview(userLvlView, at: index)
            self.setNeedsLayout()
            self.layoutIfNeeded()
        }
        
        UIView.animate(withDuration: 0.1) {
            userLvlView.deselect()
        }
    }
}

extension ChooseLexileLevelViews: UserLevelViewDelegate {
    public func onInfoTapped(_ userView: UIView) {
        print("OnInfo")
    }
    
    public func onViewTapped(_ userView: UIView) {
        guard let lvlView = userView as? LexileLevelView,
              let index = stackView.arrangedSubviews.firstIndex(of: userView) else { return }
        
        if lvlView.isSelected {
            hide(index)
        } else {
            expand(index)
        }
    }
}
