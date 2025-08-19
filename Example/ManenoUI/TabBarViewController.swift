//
//  TabBarViewController.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 17.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class ManenoTabBarVC: UITabBarController {
    @IBOutlet weak var manenoTabBar: ManenoTabBar!
    let animationNames = ["Dragon", "Book", "Play_button", "Bell", "Buddy"]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .v2_manenoBackgroundDark
        manenoTabBar?.backgroundColor = .v2_manenoGreyDark
        
        let vc1 = UIViewController()
        let vc2 = UIViewController()
        let vc3 = UIViewController()
        let vc4 = UIViewController()
        let vc5 = UIViewController()
        
        vc1.tabBarItem = UITabBarItem(title: nil, image: nil, tag: 1)
        vc2.tabBarItem = UITabBarItem(title: nil, image: nil, tag: 2)
        vc3.tabBarItem = UITabBarItem(title: nil, image: nil, tag: 3)
        vc4.tabBarItem = UITabBarItem(title: nil, image: nil, tag: 4)
        vc5.tabBarItem = UITabBarItem(title: nil, image: nil, tag: 5)
        
        viewControllers = [vc1, vc2, vc3, vc4, vc5]
        setViewControllers(viewControllers, animated: true)
        manenoTabBar?.dataSource = self
        manenoTabBar?.setupUI()
    }
    
    override func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
        print("Item did select")
    }
}

extension ManenoTabBarVC: ManenoTabBarDataSource {
    func tabBarAnimationView(_ tabBar: ManenoTabBar, for index: Int) -> UIView? {
        let lottieView = LottieAnimationView()
        lottieView.animationName = animationNames[index]
        
        var isPlayBtnIndex = false
        let middle = self.manenoNumberOfItems(in: tabBar) / 2
        if middle == index {
            isPlayBtnIndex = true
        }
        
        if !isPlayBtnIndex {
            lottieView.highlightedProgress = 0.5
        }
        
        return lottieView
    }
    
    func manenoNumberOfItems(in tabBar: ManenoTabBar) -> Int {
        return animationNames.count
    }
}
