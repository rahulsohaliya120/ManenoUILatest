//
//  KidsLevelView.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.12.2021.
//

import UIKit

public class KidsLevelView: UIView {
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
                                     size: CGSize(width: 500, height: 170))
        let userLevelView1 = UserLevelView2(frame:userLevelFrame)
        userLevelView1.delegate = self
        userLevelView1.title    = "For kids in practice"
        userLevelView1.subtitle = "36 hours / week"
        userLevelView1.levelDescription = "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint."
        userLevelView1.isSelected = true
        userLevelView1.frame = userLevelFrame
        stackView.addArrangedSubview(userLevelView1)
        
        
        let userLevelView2 = UserLevelView2(frame:userLevelFrame)
        userLevelView2.delegate = self
        userLevelView2.title    = "For kids in practice"
        userLevelView2.subtitle = "36 hours / week"
        userLevelView2.levelDescription = "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint."
        userLevelView2.isSelected = false
        userLevelView2.frame = userLevelFrame
        stackView.addArrangedSubview(userLevelView2)

        let userLevelView3 = UserLevelView2(frame:userLevelFrame)
        userLevelView3.delegate = self
        userLevelView3.title    = "For kids in practice"
        userLevelView3.subtitle = "36 hours / week"
        userLevelView3.levelDescription = "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint."
        userLevelView3.isSelected = false
        userLevelView3.frame = userLevelFrame
        stackView.addArrangedSubview(userLevelView3)
    }
}

extension KidsLevelView: UserLevelViewDelegate {
    public func onInfoTapped(_ userView: UIView) { }
    public func onViewTapped(_ userView: UIView) {
        for subview in stackView.arrangedSubviews {
            guard let userLevelView = subview as? UserLevelView2 else { continue }
            if userLevelView.isSelected {
                userLevelView.isSelected = false
            } else {
                userLevelView.isSelected = userLevelView == userView
            }
        }
    }
}
