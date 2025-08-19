//
//  FeaturesDescriptionsView.swift
//  ManenoUI
//
//  Created by Evgeniya on 27.03.2022.
//

import UIKit

public class FeaturesDescriptionsView: UIView {
    
    var isPhone: Bool = false
    
    private let bgView = UIView()
    private let shadowView = UIView()

    private let contentStackView = UIStackView()
    
    var descriptionModels: [(String, UIImage?)]? {
        didSet {
            guard let models = descriptionModels?.compactMap({ FeatureView.FeatureModel(name: $0.0, icon: $0.1) }) else { return }
            setupDescriptions(models)
        }
    }

    public init(frame: CGRect, isPhone: Bool) {
        self.isPhone = isPhone
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .clear
        
        setupBackground()
        setupStackView()
    }
    
    private func setupStackView() {
        contentStackView.axis         = .vertical
        contentStackView.distribution = .fillEqually
        contentStackView.spacing      = 0.0
        
        bgView.addSubview(contentStackView)
        contentStackView.pinToSuperview()
    }
    
    private func setupBackground() {
        let edges = UIEdgeInsets(top: 5, left: 5, bottom: -5, right: -5)
        shadowView.backgroundColor = .clear
        bgView.backgroundColor = .v2_manenoWhite
        addSubview(shadowView)
        shadowView.pinToSuperview(with: edges)
        
        addSubview(bgView)
        bgView.pinToSuperview(with: edges)
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        bgView.cornerRadius(byRoundingCorners: [.allCorners], radius: 9.0)
        shadowView.addRoundedShadow(radius: 9.0)
    }
    
    private func setupDescriptions(_ models: [FeatureView.FeatureModel]) {
        _ = contentStackView.arrangedSubviews.map({ $0.removeFromSuperview() })
        
        for model in models {
            let featureView = FeatureView(model: model, isPhone: isPhone)
            contentStackView.addArrangedSubview(featureView)
        }
    }
}
