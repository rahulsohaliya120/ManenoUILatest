//
//  RoundedLabel.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 19.07.2022.
//

import UIKit

public class RoundedLabel: UILabel {
    var onLayoutFinish: ((CGRect) -> ())?
    
    public override var intrinsicContentSize: CGSize {
        if let font = attributedText?.attFont() {
            let calculateSize = attributedText?.calculateSizeToFit(with: font.lineHeight)
            return calculateSize ?? super.intrinsicContentSize
        } else {
            return super.intrinsicContentSize
        }
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
        onLayoutFinish?(bounds)
    }
}
