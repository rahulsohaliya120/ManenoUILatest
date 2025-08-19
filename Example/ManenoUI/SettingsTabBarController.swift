//
//  SettingsTabBarController.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 28.07.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI

class SettingsTabBarController: UITabBarController {
    @IBOutlet weak var manenoTabBar: ManenoSettingsTabBar!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .v2_manenoBackgroundDark
        manenoTabBar?.backgroundColor = .v2_manenoGreyDark

        let vc1 = UIViewController()
        let vc2 = UIViewController()
        let vc3 = UIViewController()
        let vc4 = UIViewController()

        vc1.tabBarItem = UITabBarItem.barItem(with: .profile)
        vc2.tabBarItem = UITabBarItem.barItem(with: .challenges)
        vc3.tabBarItem = UITabBarItem.barItem(with: .notifications)
        vc4.tabBarItem = UITabBarItem.barItem(with: .settings)

        viewControllers = [vc1, vc2, vc3, vc4]
        setViewControllers(viewControllers, animated: true)
    }
    
    override func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
        print("Item did select")
        viewControllers?[2].tabBarItem?.badgeValue = "5"
    }
}
