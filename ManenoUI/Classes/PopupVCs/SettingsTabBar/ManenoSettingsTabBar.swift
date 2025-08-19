//
//  ManenoSettingsTabBar.swift
//  ManenoUI
//
//  Created by Evgeniya on 15.07.2021.
//

import Foundation
import UIKit
import ManenoAccessibility

public class ManenoSettingsTabBar: UITabBar {
    private enum Constants {
        static let centralBtnWidth: CGFloat = 115.0
        static let itemWidth: CGFloat = 60.0
        static let itemSpace: CGFloat = 74.0
        
        static var normalAttributes = {
            [NSAttributedString.Key.foregroundColor : Self.defaultColor,
             NSAttributedString.Key.font            : ManenoTextStyle.caption.font,
             NSAttributedString.Key.paragraphStyle  : Self.paragraphStyle] as [NSAttributedString.Key : Any]
        }()
        static var selectedAttributes = {
            [NSAttributedString.Key.foregroundColor : Self.selectedColor,
             NSAttributedString.Key.font            : ManenoTextStyle.paragraphBold4.font,
             NSAttributedString.Key.paragraphStyle  : Self.paragraphStyle] as [NSAttributedString.Key : Any]
        }()
        
        static var defaultColor: UIColor {
            return UIColor.v2_manenoGreyMuted
        }
        
        static var selectedColor: UIColor {
            return UIColor.v2_manenoWhite
        }
        
        private static var paragraphStyle: NSMutableParagraphStyle {
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .center
            return paragraphStyle
        }
    }

    private var observers = [NSKeyValueObservation]()
    private var allItemViews = [ManenoSetingsItemView]()
    private var didSetup = false
    
    public override var selectedItem: UITabBarItem? {
        didSet {
            setNeedsLayout()
            guard let selectedItem = selectedItem else { return }
            let index = self.items?.firstIndex(of: selectedItem) ?? 0
            allItemViews.forEach({ $0.isSelected = false })
            if index < allItemViews.count {
                allItemViews[index].isSelected = true
            }
        }
    }
    public override func layoutSubviews() {
        super.layoutSubviews()
        setupLayouts()
        addOverlayItemsView()
    }
    
    deinit {
        for observer in observers {
            observer.invalidate()
        }
    }
    
    public override func sizeThatFits(_ size: CGSize) -> CGSize {
        var sizeThatFits = super.sizeThatFits(size)
        var bottomPadding: CGFloat = 0
        if #available(iOS 13.0, *) {
            let window = UIApplication.shared.windows[0]
            bottomPadding = window.safeAreaInsets.bottom
        }
        sizeThatFits.height = 90.0 + bottomPadding
        return sizeThatFits
    }
    
    private func setupLayouts() {
        isTranslucent   = false
        barTintColor    = .v2_manenoBlueDark
        backgroundColor = .v2_manenoBlueDark
        itemSpacing     = Constants.itemSpace
    
        let barViews = subviews.filter({ $0 is UIControl })
        for i in 0..<barViews.count {
            let numberOfItems = CGFloat(self.items?.count ?? 0)
            let itemsWidth = (Constants.itemWidth * numberOfItems + Constants.itemSpace * (numberOfItems - 1))
            let offset = (UIScreen.main.bounds.size.width - itemsWidth) / 2
            let correctWidth = Constants.itemWidth
            let xOffset = CGFloat(i) * (Constants.itemSpace + Constants.itemWidth) + offset

            let yOffset: CGFloat = (self.bounds.height - correctWidth) / 2
            barViews[i].frame = CGRect(x: xOffset, y: yOffset, width: correctWidth, height: correctWidth)
        }
    }
    
    private func updateBadgeValue(for item: UITabBarItem) {
        let index = self.items?.firstIndex(of: item) ?? 0
        
        if let items = items {
            for item in items {
                guard let viewTabBar = item.value(forKey: "view") as? UIView else { continue }
                viewTabBar.subviews.forEach { subview in
                    if subview is ManenoSetingsItemView == false {
                        subview.alpha = 0.0
                        subview.isHidden = true
                    }
                }
            }
        }
        
        allItemViews.forEach({ $0.isSelected = false })
        if index < allItemViews.count {
            let barView = allItemViews[index]
            barView.badgeBorderColor = barTintColor
            barView.badgeValue = item.badgeValue
        }
    }
    
    private func addOverlayItemsView() {
        guard didSetup == false else { return }
        
        if let items = self.items {
            for item in items {
                let badgeObserver = item.observe(\.badgeValue) { [weak self] valueChangeItem, _ in
                    self?.updateBadgeValue(for: valueChangeItem)
                }
                observers.append(badgeObserver)
                didSetup = true
                let itemView = ManenoSetingsItemView()
                itemView.defaultText = NSAttributedString(string: item.title ?? "", attributes: Constants.normalAttributes)
                itemView.selectedText = NSAttributedString(string: item.title ?? "", attributes: Constants.selectedAttributes)
                
                let defaultImg = item.image?.scaleImage(to: CGSize(width: 28, height: 28))?.withRenderingMode(.alwaysTemplate)
                
                let selectedImage = item.selectedImage ?? item.image
                let newSelectedImage = selectedImage?.scaleImage(to: CGSize(width: 55, height: 55))?.withRenderingMode(.alwaysTemplate)

                itemView.defaultImage    = defaultImg
                itemView.defaultColor    = Constants.defaultColor
                itemView.selectedColor   = Constants.selectedColor
                itemView.selectedImage   = newSelectedImage
                itemView.isSelected      = item == selectedItem
                itemView.isUserInteractionEnabled = false
                
                guard let viewTabBar = item.value(forKey: "view") as? UIView else { continue }
                viewTabBar.subviews.forEach { subview in
                    subview.alpha = 0.0
                    subview.isHidden = true
                }
                viewTabBar.addSubview(itemView)
                itemView.translatesAutoresizingMaskIntoConstraints = false
                itemView.trailingAnchor.constraint(equalTo: viewTabBar.trailingAnchor).isActive = true
                itemView.leadingAnchor.constraint(equalTo: viewTabBar.leadingAnchor).isActive = true
                itemView.topAnchor.constraint(equalTo: viewTabBar.topAnchor).isActive = true
                itemView.bottomAnchor.constraint(equalTo: viewTabBar.bottomAnchor).isActive = true
                
                allItemViews.append(itemView)
            }
        }
    }
}
