//
//  PrimaryButton1.swift
//  ManenoUI
//
//  Created by Evgeniya on 25.06.2020.
//

import UIKit

public class PrimaryButton1: BaseShapeButton {
    override var shadowColor: UIColor { return UIColor.manenoButtonShadow }
    override var type: UIBezierPath.ControlType { .primary1 }
    
    public override func setup() {
        super.setup()
        setTitleColor(.manenoButtonTextColor, for: .normal)
    }
}
