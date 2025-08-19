//
//  PrimaryButtonBig.swift
//  ManenoUI
//
//  Created by Evgeniya on 26.05.2021.
//

import UIKit

public class PrimaryButtonBig: BaseShapeButton {
    override var shadowColor: UIColor { return UIColor.manenoButtonShadow }
    override var type: UIBezierPath.ControlType { .v2_primaryBig }

    public required init(frame: CGRect, configuration: BaseShapeButtonConfiguration = .v2_default) {
        super.init(frame: frame, configuration: configuration)
    }
    
    required init?(coder: NSCoder) {
        super.init(frame: .zero, configuration: .v2_default)
    }
}
