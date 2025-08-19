//
//  ManenoSegmentedControl.swift
//  ManenoUI
//
//  Created by Evgeniya on 11.06.2021.
//

import Foundation
import UIKit
public enum SegmentedControlType {
    case clean //White boarder, white text, transparent bg
    case darkBlue //Blue text, blue boarder, blue bg
}


public class ManenoSegmentedControl: UISegmentedControl {
    private let borderLayer = CALayer()
    public var type: SegmentedControlType = .clean {
        didSet {
            setupUI()
        }
    }
    
    public var style: ManenoTextStyle {
        switch type {
        case .clean:
            let font = ManenoUI.isIphone ? ManenoTextStyle.paragraphBold2.font : ManenoTextStyle.subheading3.font
            return ManenoTextStyle.custom(lightColor: .v2_manenoWhite, darkColor: .v2_manenoBlueDark, font: font)
        case .darkBlue:
            let font = ManenoUI.isIphone ? ManenoTextStyle.paragraphBold5.font : ManenoTextStyle.paragraphBold1.font
            return ManenoTextStyle.custom(lightColor: .v2_manenoWhite, darkColor: .v2_manenoBlueDark, font: font)
        }
    }
    
    public override var selectedSegmentIndex: Int {
        didSet {
            setupSelectedSegment()
        }
    }
    
    public init(items: [String]) {
        super.init(items: items)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    private func setupUI() {
        if #available(iOS 13.0, *) {
            self.selectedSegmentTintColor = .clear
        } else {
            tintColor = .clear
            backgroundColor = .clear
        }
        setTitleTextAttributes(style.attributes(), for: .normal)
        if type != .clean {
            setTitleTextAttributes(style.attributes(), for: .selected)
            setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.v2_manenoBlueDark,
                                    NSAttributedString.Key.font: style.font], for: .normal)
        }
        setDividerImage(nil, forLeftSegmentState: .normal, rightSegmentState: .normal, barMetrics: .default)
        setDividerImage(nil, forLeftSegmentState: .normal, rightSegmentState: .selected, barMetrics: .default)
        setDividerImage(nil, forLeftSegmentState: .selected, rightSegmentState: .normal, barMetrics: .default)
        isMomentary = false
        setupSelectedSegment()
    }
    
    public override func draw(_ rect: CGRect) {
        super.draw(rect)
        setupSelectedSegment()
    }
    
    private var animatedView: UIView? {
        if #available(iOS 13.0, *) {
            return subviews.filter { (temp) -> Bool in
                let dublicates = subviews.filter({ $0.frame.origin.x == temp.frame.origin.x })
                let isDublicatedView = dublicates.count > 1
                return isDublicatedView == false
            }.first
        } else {
            if selectedSegmentIndex == 0 {
                return subviews.filter { (temp) -> Bool in
                    let dublicates = subviews.filter({ $0.frame.origin.x == temp.frame.origin.x })
                    let isDublicatedView = dublicates.count > 1
                    return isDublicatedView == false
                }.last
            } else {
                return subviews.filter { (temp) -> Bool in
                    let dublicates = subviews.filter({ $0.frame.origin.x == temp.frame.origin.x })
                    let isDublicatedView = dublicates.count > 1
                    return isDublicatedView == false
                }.first
            }
        }
    }
    
    private func setupSelectedSegment() {
        if #available(iOS 13.0, *) {
            //hide default capped background and selected images
            subviews.forEach { (subview) in
                if let imgView = subview as? UIImageView, imgView.image != nil {
                    imgView.image = nil
                    imgView.alpha = 0.0
                }
                animatedView?.alpha = 1.0
            }
        } else {
            animatedView?.alpha = 1.0
        }
        
        guard let animatedView = animatedView else { return }
        animatedView.layer.addSublayer(borderLayer)
        animatedView.backgroundColor       = .clear//type == .clean ? .clear : .v2_manenoBlueDark
        animatedView.layer.backgroundColor = UIColor.clear.cgColor//type == .clean ? UIColor.clear.cgColor : UIColor.v2_manenoBlueDark.cgColor
        
        //add border view to selected view
        let borderFrame    = animatedView.bounds
        let newBorderFrame = borderFrame.inset(by: UIEdgeInsets(top: 3, left: 3, bottom: 3, right: 3))
        
        let xOrigin = (animatedView.bounds.width - newBorderFrame.width) / 2
        let yOrigin = (animatedView.bounds.height - newBorderFrame.height) / 2
        self.borderLayer.borderColor     = type == .clean ?  style.color.cgColor : UIColor.clear.cgColor
        self.borderLayer.borderWidth     = 2.0
        self.borderLayer.frame           = CGRect(origin: CGPoint(x: xOrigin, y: yOrigin), size: newBorderFrame.size)
        self.borderLayer.cornerRadius    = newBorderFrame.height / 2
        self.borderLayer.backgroundColor = type == .clean ? UIColor.clear.cgColor : UIColor.v2_manenoBlueDark.cgColor
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        setupSelectedSegment()
    }
}
