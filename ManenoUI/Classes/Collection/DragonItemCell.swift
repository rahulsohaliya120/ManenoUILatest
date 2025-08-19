//
//  DragonItemCell.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 17.08.2021.
//

import UIKit
import Foundation

public enum DragonItemState {
    case non
    case normal
    case quantity
    case already
}

public class DragonItemCell: UICollectionViewCell {
    enum Constant {
        static var xpBadgeSideOffset: CGFloat = 4.0
    }
    
    @IBOutlet var roundedBackground: RoundedBackgroundContentView!
    @IBOutlet public var itemIcon: UIImageView!
    var qtyBadge: UIButton?
    var xpBadge: UIButton?
    var checkmarkBadge: UIButton?
    var state: DragonItemState?
    var isCompact = false

    public func setup(with state: DragonItemState,
                      icon: UIImage?,
                      qty: Int? = nil,
                      xp: Int? = nil,
                      isCompact: Bool) {
        setupSubviewsIfNeeded(isCompact: isCompact)
        self.state = state
        itemIcon.image = icon ?? nil
        if let qty = qty {
            qtyBadge?.setTitle("\(qty)", for: .normal)
        }
        if let xp = xp {
            xpBadge?.setTitle("+\(xp)", for: .normal)
            xpBadge?.isHidden = false
        } else {
            xpBadge?.isHidden = true
        }
        prepareForState(state)
    }
    
    private func prepareForState(_ state: DragonItemState) {
        switch state {
        case .non:
            checkmarkBadge?.isHidden = true
            qtyBadge?.isHidden = true
            itemIcon.isHidden = true
            xpBadge?.isHidden = true
            roundedBackground.setupDashedLayer(isDashed: true)
        case .normal:
            checkmarkBadge?.isHidden = true
            qtyBadge?.isHidden = true
            itemIcon.isHidden = false
            roundedBackground.setupDashedLayer(isDashed: false)
        case .already:
            checkmarkBadge?.isHidden = false
            qtyBadge?.isHidden = true
            itemIcon.isHidden = false
            xpBadge?.isHidden = true
            roundedBackground.setupDashedLayer(isDashed: false)
        case .quantity:
            checkmarkBadge?.isHidden = true
            qtyBadge?.isHidden = false
            itemIcon.isHidden = false
            roundedBackground.setupDashedLayer(isDashed: false)
        }
    }
    
    private func setupSubviewsIfNeeded(isCompact: Bool) {
        guard qtyBadge == nil else { return }
        qtyBadge = UIButton.manenoButton(with: .numberWhiteBlue(isCompact: isCompact))
        addSubview(qtyBadge!)
        qtyBadge?.translatesAutoresizingMaskIntoConstraints = false
        qtyBadge?.isUserInteractionEnabled = false
        qtyBadge?.topAnchor.constraint(equalTo: topAnchor, constant: 0).isActive = true
        qtyBadge?.rightAnchor.constraint(equalTo: rightAnchor, constant: 0).isActive = true
        qtyBadge?.heightAnchor.constraint(equalTo: qtyBadge!.widthAnchor, multiplier: 1.0).isActive = true
        
        xpBadge = UIButton.manenoButton(with: .numberOrangeWhite(isCompact: isCompact))
        addSubview(xpBadge!)
        xpBadge?.translatesAutoresizingMaskIntoConstraints = false
        xpBadge?.isUserInteractionEnabled = false
        xpBadge?.heightAnchor.constraint(equalTo: xpBadge!.widthAnchor, multiplier: 1.0).isActive = true
        if isCompact {
            xpBadge?.rightAnchor.constraint(equalTo: roundedBackground.rightAnchor, constant: Constant.xpBadgeSideOffset).isActive = true
            xpBadge?.bottomAnchor.constraint(equalTo: roundedBackground.bottomAnchor, constant: 0).isActive = true
        } else {
            xpBadge?.rightAnchor.constraint(equalTo: roundedBackground.rightAnchor, constant: -Constant.xpBadgeSideOffset).isActive = true
            xpBadge?.bottomAnchor.constraint(equalTo: roundedBackground.bottomAnchor, constant: -Constant.xpBadgeSideOffset).isActive = true
        }
        
        checkmarkBadge = UIButton.manenoButton(with: .checkWhiteGreen)
        checkmarkBadge?.isSelected = true
        addSubview(checkmarkBadge!)
        checkmarkBadge?.translatesAutoresizingMaskIntoConstraints = false
        checkmarkBadge?.isUserInteractionEnabled = false
        checkmarkBadge?.centerYAnchor.constraint(equalTo: roundedBackground.topAnchor, constant: 15.0).isActive = true
        checkmarkBadge?.centerXAnchor.constraint(equalTo: roundedBackground.centerXAnchor, constant: 20.0).isActive = true
        checkmarkBadge?.widthAnchor.constraint(equalToConstant: 20.0).isActive = true
        checkmarkBadge?.heightAnchor.constraint(equalTo: checkmarkBadge!.widthAnchor, multiplier: 1.0).isActive = true
        
        roundedBackground.setupDashedLayer(isDashed: false)
    }
}

class RoundedBackgroundContentView: UIView {
    enum Constants {
        static let cornerRadius = 16.0
    }
    var dashedLayer: CALayer?

    public init() {
        let frame = CGRect(origin: .zero, size: CGSize(width: 40, height: 22))
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    public override func layoutSubviews() {
        superview?.layoutSubviews()
        dashedLayer?.frame = bounds
        (dashedLayer as? CAShapeLayer)?.path = UIBezierPath.roundedPath(rect: bounds, radius: Constants.cornerRadius).cgPath
    }
    
    func setupDashedLayer(isDashed: Bool) {
        let lineDashPattern: [NSNumber]? = isDashed ? [5.5, 5.5] : nil
        if let dashedLayer = dashedLayer as? CAShapeLayer {
            dashedLayer.lineDashPattern = lineDashPattern
            return
        }
        dashedLayer = addLineDashedStroke(pattern: lineDashPattern, radius: 16.0, color: UIColor.v2_manenoSail.cgColor, width: 1.5)
    }
}
