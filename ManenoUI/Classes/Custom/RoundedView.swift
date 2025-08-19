//
//  RoundedView.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 19.10.2021.
//

import Foundation
import UIKit

public class RoundedView: UIView {
    public override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
        clipsToBounds = true
    }
}
