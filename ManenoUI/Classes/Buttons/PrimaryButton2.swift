//
//  PrimaryButton2.swift
//  ManenoUI
//
//  Created by Evgeniya on 25.06.2020.
//

import UIKit

public class PrimaryButton2: BaseShapeButton {
    override var shadowColor: UIColor { return UIColor.manenoButtonShadow }
    override var type: UIBezierPath.ControlType { .primary2 }
    
    public override func setup() {
        super.setup()
        setTitleColor(UIColor.manenoButtonTextColor, for: .normal)
    }
}
