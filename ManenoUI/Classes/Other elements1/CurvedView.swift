//
//  CurvedView.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 07.12.2022.
//

import Foundation
import UIKit

public class CurvedView: UIView {
    private var maskType: UIBezierPath.CategoriesType? = nil
    private var shapeMask  = CAShapeLayer()

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    public func setup(maskType: UIBezierPath.CategoriesType) {
        self.maskType = maskType
        backgroundColor = .clear
        updateSize()
        layer.mask = shapeMask
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
        updateSize()
      }

    private func updateSize() {
        let viewSize = bounds.size
        guard let maskType = maskType else { return }
        DispatchQueue.executeInMainThread {
            let bezierPath = UIBezierPath.categoriesPath(for: viewSize, type: maskType)
            self.shapeMask.path = bezierPath.cgPath
            self.shapeMask.frame = CGRect(origin: .zero, size: viewSize)
        }
    }


}
