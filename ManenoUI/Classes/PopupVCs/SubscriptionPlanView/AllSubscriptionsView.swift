//
//  AllSubscriptionsView.swift
//  ManenoUI
//
//  Created by Evgeniya on 26.03.2022.
//
 
import UIKit

public class AllSubscriptionsView: UIView {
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
        setupSubscriptionsViews()
    }
    
    private func setupStackView() {
        stackView.axis         = .vertical
        stackView.distribution = .fillEqually
        stackView.spacing      = 16.0
        addSubview(stackView)
        stackView.pinToSuperview()
    }

    private func setupSubscriptionsViews() {
        let subscriptionFrame =  CGRect(origin: .zero,
                                     size: CGSize(width: 443, height: 92))
        let subscriptionView1 = SubscriptionPlanView(frame:subscriptionFrame, isPhone: UIDevice.current.userInterfaceIdiom == .phone)
        subscriptionView1.delegate = self
        subscriptionView1.title    = "168 $/year - annualy"
        subscriptionView1.subtitle = "14$ / month"
        subscriptionView1.sale     = "Save 10%"
        subscriptionView1.isSelected = true
        subscriptionView1.frame = subscriptionFrame
        stackView.addArrangedSubview(subscriptionView1)
        
        
        let subscriptionView2 = SubscriptionPlanView(frame: subscriptionFrame, isPhone: UIDevice.current.userInterfaceIdiom == .phone)
        subscriptionView2.delegate = self
        subscriptionView2.title    = "16 $/Month"
        subscriptionView2.subtitle = "monthly"
        subscriptionView2.isSelected = false
        subscriptionView2.frame = subscriptionFrame
        stackView.addArrangedSubview(subscriptionView2)
    }
}

extension AllSubscriptionsView: SubscriptionPlanDelegate {
    public func onInfoTapped(_ subscriptionView: UIView) { }
    public func onViewTapped(_ subscriptionView: UIView) {
        for subview in stackView.arrangedSubviews {
            guard let paywallView = subview as? SubscriptionPlanView else { continue }
            if paywallView.isSelected {
                paywallView.isSelected = false
            } else {
                paywallView.isSelected = subscriptionView == paywallView
            }
        }
    }
}
