//
//  ProgressViewCell.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.11.2021.
//

import UIKit

class ProgressViewCell: UICollectionViewCell {
    private let bgView    = UIView()
    private let textLabel = UILabel()

    enum Constants {
        static let subitleFont = ManenoTextStyle.paragraphBold3.font
        static let cornerRadius: CGFloat = 6.0
    }
    
    public var text: String? {
        set { textLabel.text = newValue }
        get { textLabel.text }
    }

    public override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    init() {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        bgView.layer.cornerRadius = Constants.cornerRadius
        bgView.backgroundColor = .v2_manenoBlue
        
        addSubview(bgView)
        bgView.translatesAutoresizingMaskIntoConstraints = false
        bgView.pinToSuperview(with: UIEdgeInsets(top: Constants.cornerRadius/2, left: 0,
                                                 bottom: 0, right: 0))
        
        textLabel.font = Constants.subitleFont
        textLabel.textColor = .v2_manenoTextPrimary
        addSubview(textLabel)
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        
        textLabel.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        textLabel.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
    }
}
