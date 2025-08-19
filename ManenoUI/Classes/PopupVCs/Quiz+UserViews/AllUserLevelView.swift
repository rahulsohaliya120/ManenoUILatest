//
//  AllUserLevelView.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.12.2021.
//

import UIKit

public class AllUserLevelView: UIView {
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
        setupUserLevelViews()
    }
    
    private func setupStackView() {
        stackView.axis         = .vertical
        stackView.distribution = .fillEqually
        stackView.spacing      = 16.0
        addSubview(stackView)
        stackView.pinToSuperview()        
    }
    
    private func setupUserLevelViews() {
        let userLevelFrame =  CGRect(origin: .zero,
                                     size: CGSize(width: 500, height: 86))
        let userLevelView1 = UserLevelView(frame:userLevelFrame)
        userLevelView1.count    = 1
        userLevelView1.delegate = self
        userLevelView1.title    = "Low level"
        userLevelView1.subtitle = "Individual words"
        userLevelView1.isSelected = true
        userLevelView1.frame = userLevelFrame
        stackView.addArrangedSubview(userLevelView1)
        
        
        let userLevelView2 = UserLevelView(frame: userLevelFrame)
        userLevelView2.count    = 2
        userLevelView2.delegate = self
        userLevelView2.title    = "Low level"
        userLevelView2.subtitle = "Individual words"
        userLevelView2.isSelected = false
        userLevelView2.frame = userLevelFrame
        stackView.addArrangedSubview(userLevelView2)
        
        
        let userLevelView3 = UserLevelView(frame: userLevelFrame)
        userLevelView3.count    = 3
        userLevelView3.delegate = self
        userLevelView3.title    = "Low level"
        userLevelView3.subtitle = "Individual words"
        userLevelView3.isSelected = false
        userLevelView3.frame = userLevelFrame
        
        stackView.addArrangedSubview(userLevelView3)
    }
}

extension AllUserLevelView: UserLevelViewDelegate {
    public func onInfoTapped(_ userView: UIView) { }
    public func onViewTapped(_ userView: UIView) {
        for subview in stackView.arrangedSubviews {
            guard let userLevelView = subview as? UserLevelView else { continue }
            if userLevelView.isSelected {
                userLevelView.isSelected = false
            } else {
                userLevelView.isSelected = userLevelView == userView
            }
        }
    }
}
