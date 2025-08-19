//
//  SipmleViewCell.swift
//  ManenoUI
//
//  Created by Evgeniya on 28.12.2021.
//

import UIKit

public class SipmleViewCell: UICollectionViewCell {
    private let bgView = UIView()

    public var embeddedView: UIView? {
        didSet {
            bgView.subviews.forEach({ $0.removeFromSuperview() })
            if let contentView = embeddedView {
                bgView.addSubview(contentView)
                contentView.pinToSuperview()
            }
        }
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
        addSubview(bgView)
        bgView.pinToSuperview()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
    }
}

