//
//  MenuButton.swift
//  ManenoUI
//
//  Created by Evgeniya on 11.07.2020.
//

import UIKit

public class MenuButton: BaseShapeButton {    
    override var shadowColor: UIColor { return .color(from: "#23385B", alpha: 0.7) }
    override var type: UIBezierPath.ControlType { .menu }
    public override var borderWidth: CGFloat { return 0.0 }
    
    public override func setup() {
        super.setup()
        let img = UIImage.image(named: "manenoUI_menu")
        setImage(img, for: .normal)
    }
    
    override func setupShadow() {
        guard showShadow else { return }
        layer.shadowPath    = shadowBezierPath
        layer.shadowOpacity = isEnabled ? 1.0 : 0.1
        layer.shadowRadius  = 30.0
        layer.shadowColor   = shadowColor.cgColor
    }
}
