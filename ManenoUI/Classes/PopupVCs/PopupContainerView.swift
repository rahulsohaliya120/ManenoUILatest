//
//  PopupContainerView.swift
//  lottie-ios
//
//  Created by Evgeniya on 29.12.2021.
//

import UIKit
import ManenoAccessibility

public class PopupContainerView: UIView {
    private var showScalerLayouts: Bool {
        return FontMetrics.scaler > 1.2
    }
    private let forceVertical: Bool
    private let stackView = UIStackView()
    
    let isPhone: Bool = UIDevice.current.userInterfaceIdiom == .phone
    
    public init(frame: CGRect, forceVertical: Bool) {
        self.forceVertical = forceVertical
        super.init(frame: .zero)
        setupUI()
    }
    
    public override var intrinsicContentSize: CGSize {
        var height: CGFloat = 0.0
        stackView.arrangedSubviews.forEach({ subview in
            let fittedHeight = subview.systemLayoutSizeFitting(bounds.size, withHorizontalFittingPriority: UILayoutPriority.defaultHigh, verticalFittingPriority: UILayoutPriority.defaultLow).height
            let intrinsicHeight = subview.intrinsicContentSize.height
            let subViewHeight = (intrinsicHeight > 0) ? intrinsicHeight : fittedHeight
            if showScalerLayouts || forceVertical {
                height += subViewHeight
            } else {
                height = max(subViewHeight, height)
            }
            
        })
        var width: CGFloat = 0.0
        stackView.arrangedSubviews.forEach({ subview in
            if showScalerLayouts || forceVertical {
                width = max(subview.intrinsicContentSize.width, width)
            } else {
                width += subview.intrinsicContentSize.width
            }
        })
        return CGSize(width: width, height: height)
    }
    
    required init?(coder: NSCoder) {
        self.forceVertical = false
        super.init(coder: coder)
        setupUI()
    }
    
    
    private func setupUI() {
        setupBgView()
        setupStackViews()
    }
    
    private func setupBgView() {
        clipsToBounds = false
        backgroundColor = .clear
    }
    
    private func setupStackViews() {
        stackView.axis         = showScalerLayouts || forceVertical ? .vertical : .horizontal
        stackView.spacing      = 1.0
        stackView.distribution = isPhone ? .fill : .fillEqually
        
        addSubview(stackView)
        stackView.pinToSuperview()
    }
    
    public func addContentSubview(_ view: UIView) {
        stackView.addArrangedSubview(view)
    }
}
