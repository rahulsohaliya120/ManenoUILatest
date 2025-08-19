//
//  RoundedButton.swift
//  ManenoUI
//
//  Created by Evgeniya on 25.08.2021.
//
import UIKit
import ManenoAccessibility

public class RoundedButton: UIButton {
    private var statesAndColors = [UIControl.State.RawValue : UIColor]()
    private var isIphone: Bool = false
    private lazy var shadowView: UIView = { UIView(frame: self.bounds) }()
    
    public var showShadow: Bool = false {
        didSet {
            if showShadow {
                addShadowViewIfNeeded()
            } else {
                shadowView.removeFromSuperview()
            }
        }
    }
    
    public override var isSelected: Bool {
        didSet {
            updateBorderColor(isPhone: self.isIphone)
        }
    }
    
    public func setBorder(_ color: UIColor, for state: UIControl.State, isPhone: Bool = false) {
        if isPhone {
            self.isIphone = true
        }
        statesAndColors[state.rawValue] = color
        updateBorderColor(isPhone: self.isIphone)
    }
    
    private func updateBorderColor(isPhone: Bool = false) {
        if isSelected, let borderColor = statesAndColors[UIControl.State.selected.rawValue] {
            layer.borderColor = borderColor.cgColor
            layer.borderWidth = self.isIphone ? 2 : 4
        } else if let normalBorderColor = statesAndColors[UIControl.State.normal.rawValue] {
            layer.borderWidth = self.isIphone ? 2 : 4
            layer.borderColor = normalBorderColor.cgColor
        } else {
            layer.borderWidth = 0
        }
    }
    
    private func addShadowViewIfNeeded() {
        guard shadowView.superview == nil else { return }
        shadowView.isUserInteractionEnabled = false
        shadowView.backgroundColor = .clear
        shadowView.addShadow()
        self.superview?.insertSubview(shadowView, belowSubview: self)
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = min(bounds.size.width, bounds.size.height) / 2
        shadowView.layer.shadowPath = UIBezierPath(roundedRect: self.frame, cornerRadius: self.frame.height / 2).cgPath
        
        if self.superview != nil && showShadow {
            addShadowViewIfNeeded()
        }
    }
}

extension UIButton {
    func centerVertically(padding: CGFloat = 15.0, top: CGFloat = 30.0) {
        guard let imageViewSize = self.imageView?.frame.size,
            let titleLabelSize = self.titleLabel?.frame.size else {
            return
        }
        
        let totalHeight = imageViewSize.height + titleLabelSize.height + padding
        
        self.imageEdgeInsets = UIEdgeInsets(
            top: -(totalHeight - imageViewSize.height),
            left: 0.0,
            bottom: 0.0,
            right: -titleLabelSize.width
        )
        
        self.titleEdgeInsets = UIEdgeInsets(
            top: 0.0,
            left: -imageViewSize.width,
            bottom: -(totalHeight - titleLabelSize.height),
            right: 0.0
        )
        
        self.contentEdgeInsets = UIEdgeInsets(
            top: top,
            left: 0.0,
            bottom: titleLabelSize.height,
            right: 0.0
        )
    }
}

extension RoundedButton {
    static func roundedButton(with image: UIImage?,
                              title: String?,
                              size: CGSize,
                              additionalEdge: UIEdgeInsets = .zero, fontType: Bool = false) -> RoundedButton {
        let btn = RoundedButton(frame: CGRect(origin: .zero, size: size))
        btn.clipsToBounds     = true
        btn.setImage(image, for: .normal)
        var font = ManenoTextStyle.subheading3.font.scaled()
        if fontType {
            font = ManenoTextStyle.subheading5.font
        }
        btn.setTitleColor(.v2_manenoWhite, for: .normal)
        btn.titleLabel?.font = font
        btn.setTitle(title, for: .normal)
        
        let imgSize = image?.size ?? .zero
        btn.imageView?.contentMode = .scaleAspectFit
        let titleWidth  = title?.width(with: font.lineHeight, font: font) ?? 0
        let leftMargin  = (size.width - imgSize.width - titleWidth - additionalEdge.left - additionalEdge.right) / 2
        let topMargin   = (size.height - max(imgSize.height, font.lineHeight)) / 2
        
        btn.contentEdgeInsets = UIEdgeInsets(top: topMargin + additionalEdge.top, left: leftMargin + additionalEdge.left, bottom: topMargin + additionalEdge.bottom, right: leftMargin + additionalEdge.right)
        return btn
    }
}
