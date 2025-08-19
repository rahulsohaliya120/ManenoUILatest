//
//  ManenoTabBar.swift
//  ManenoUI
//
//  Created by Evgeniya on 24.07.2021.
//

import UIKit

public protocol TabBarAnimationViewProtocol: AnyObject {
    func startAnimation()
    func stopAnimation()
}

public protocol ManenoTabBarDataSource: AnyObject {
    func tabBarAnimationView(_ tabBar: ManenoTabBar, for index: Int) -> UIView?
    func manenoNumberOfItems(in tabBar: ManenoTabBar) -> Int
}

public class ManenoTabBar: UITabBar {
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        var centralBtnWidth: CGFloat {
            return self == .device(iphone: true) ? 80.0 : 103.0
        }
        var itemWidth: CGFloat {
            return self == .device(iphone: true) ? 40.0 : 70.0
        }
        var itemSpace: CGFloat {
            return self == .device(iphone: true) ? 20.0 : 32.0
        }
        var tabBarHeight: CGFloat {
            return self == .device(iphone: true) ? 102.5 : 130.0
        }
    }

    private let fillLayer = CAShapeLayer()
    private let borderLayer = CAShapeLayer()
    
    public var isIphone: Bool = false
    
    private var defaultSize: CGSize {
        let height = bounds.height * 0.23
        let width = 4.6 * height
        return CGSize(width: width, height: height)
    }
    
    private var centralIndex: Int? {
        guard let count = self.dataSource?.manenoNumberOfItems(in: self) else { return nil }
        guard count > 0 else { return nil }
        if count % 2 == 0 {
            return nil
        } else {
            return count / 2
        }
    }

    public weak var dataSource: ManenoTabBarDataSource?
    
    public override var selectedItem: UITabBarItem? {
        didSet {
            if oldValue != selectedItem {
                let deselectedItem = oldValue
                stopAnimation(item: deselectedItem)
            }
            startAnimation()
        }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        layer.mask = fillLayer
        setupLayouts()
        setupBackgroundLayer()
        setupBorderLayer()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        layer.mask = fillLayer
        setupLayouts()
        setupBackgroundLayer()
        setupBorderLayer()
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        setupBackgroundLayer()
        setupLayouts()
        updateAnimationFrame()
        updateBorderLayer()
    }
    
    private func setupLayouts() {
        
        barTintColor  = .v2_manenoBlue2
        if #available(iOS 15.0, *) {
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = .v2_manenoBlue2
            scrollEdgeAppearance = appearance
            standardAppearance = appearance
        }
        itemWidth   = itemWidth
        itemSpacing = Constants.device(iphone: self.isIphone).itemSpace
    
        let barViews = subviews.filter({ $0 is UIControl })
        for i in 0..<barViews.count {
            
            let offset = (UIScreen.main.bounds.size.width - (Constants.device(iphone: self.isIphone).itemWidth * 4 + Constants.device(iphone: self.isIphone).centralBtnWidth + Constants.device(iphone: self.isIphone).itemSpace * 4)) / 2
            var centralButtonOffset: CGFloat = 0
            var correctWidth = Constants.device(iphone: self.isIphone).itemWidth
            
            if let centralIndex = self.centralIndex {
                centralButtonOffset = i <= centralIndex ? 0 : (Constants.device(iphone: self.isIphone).centralBtnWidth - Constants.device(iphone: self.isIphone).itemWidth)
                correctWidth = i == centralIndex ? Constants.device(iphone: self.isIphone).centralBtnWidth : Constants.device(iphone: self.isIphone).itemWidth
            }
            var xOffset = CGFloat(i) * (Constants.device(iphone: self.isIphone).itemSpace + Constants.device(iphone: self.isIphone).itemWidth) + offset
            xOffset += centralButtonOffset
            

            let yOffset: CGFloat = (self.bounds.height - correctWidth) / 2
            barViews[i].frame = CGRect(x: xOffset, y: yOffset, width: correctWidth, height: correctWidth)
        }
    }
    
    private func setupBackgroundLayer() {
        fillLayer.path = shapeLayerPath()
    }
    
    private func setupBorderLayer() {
        //setup Border for Mask
        borderLayer.path = shapeLayerPath()
        borderLayer.fillColor = UIColor.manenoBgTabbarGrey.cgColor
        layer.addSublayer(borderLayer)
    }
    
    private func updateBorderLayer() {
        borderLayer.path = shapeLayerPath(yShift: 1)
    }
    
    private func shapeLayerPath(yShift: CGFloat = 0) -> CGPath {
        let commonFrame = CGRect(x: 0, y: defaultSize.height + yShift,
                                 width: self.bounds.width, height: self.bounds.height - defaultSize.height - yShift)
        let frame = UIBezierPath(rect: commonFrame)
        let shiftX = (commonFrame.width - defaultSize.width)/2
        let capPath = UIBezierPath.tabBarPath(for: defaultSize,
                                                 xShift: shiftX,
                                                 yShift: yShift,
                                                 type: UIBezierPath.TabBarType.tabBar)
        frame.append(capPath)
        return frame.cgPath
    }
    
    private func updateAnimationFrame() {
        let barViews = subviews.filter({ $0 is UIControl })
        let animationViews = subviews.filter({ $0 is TabBarAnimationViewProtocol })
        
        guard barViews.count == animationViews.count else { return }
        
        for i in 0..<barViews.count {
            animationViews[i].frame = barViews[i].frame
        }
    }
    
    override open func sizeThatFits(_ size: CGSize) -> CGSize {
        guard let window = UIApplication.shared.keyWindow else {
            return super.sizeThatFits(size)
        }
        var sizeThatFits = super.sizeThatFits(size)
        if #available(iOS 11.0, *) {
            sizeThatFits.height = Constants.device(iphone: self.isIphone).tabBarHeight + window.safeAreaInsets.bottom
        } else {
            sizeThatFits.height = Constants.device(iphone: self.isIphone).tabBarHeight
        }
        return sizeThatFits
    }
    
    public func selectedIndex() -> Int {
        guard let allItems = self.items, let selectedItem = self.selectedItem,
              let selectedIndex = allItems.firstIndex(of: selectedItem) else { return 0 }
        return selectedIndex
    }
    
    public func stopAnimation(item: UITabBarItem?) {
        let animationViews = subviews.filter({ $0 is TabBarAnimationViewProtocol })
        guard let deselectedItem = item,
              let deselectedIndex = items?.firstIndex(of: deselectedItem),
              let lottieView = animationViews[deselectedIndex] as? TabBarAnimationViewProtocol else { return }
        lottieView.stopAnimation()
    }
    
    public func startAnimation() {
        let animationViews = subviews.filter({ $0 is TabBarAnimationViewProtocol })
        guard selectedIndex() < animationViews.count, let lottieView = animationViews[selectedIndex()] as? TabBarAnimationViewProtocol else { return }
        lottieView.startAnimation()
    }
    
    public func setupUI() {
        guard let count = self.dataSource?.manenoNumberOfItems(in: self) else { return }
        guard count == self.items?.count else {
            print("Wrong number of items. Number of items should equal to number Of animationView")
            return
        }

        for i in 0..<count {
            guard let animationView = self.dataSource?.tabBarAnimationView(self, for: i) else {
                fatalError("needs animation view at index \(i)")
            }
            animationView.isUserInteractionEnabled = false
            addSubview(animationView)
        }
        setupLayouts()
        startAnimation()
    }
}
