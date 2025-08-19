//
//  UITabBarItem+UIKit.swift
//  ManenoUI
//
//  Created by Evgeniya on 31.07.2021.
//

import UIKit

extension UITabBarItem {
     public enum TabBarItemType {
        case profile
        case challenges
        case notifications
        case settings
    }

    public class func barItem(with itemType: TabBarItemType) -> UITabBarItem {
        let tabBarItem = UITabBarItem()
        switch itemType {
        case .profile:
            tabBarItem.title = "Profile"
            tabBarItem.image = UIImage.Fill.manenoProfile
            
        case .challenges:
            tabBarItem.title = "Challenges"
            tabBarItem.image = UIImage.Fill.manenoRocket
            
        case .notifications:
            tabBarItem.title = "Notifications"
            tabBarItem.image = UIImage.Fill.manenoNotification
            tabBarItem.selectedImage = UIImage.Fill.manenoNotificationOn

        case .settings:
            tabBarItem.title = "Settings"
            tabBarItem.image = UIImage.Fill.manenoSettings
        }
        return tabBarItem
    }
}
