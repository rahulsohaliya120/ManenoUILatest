//
//  UIViewController+Accessibilities.swift
//  Maneno
//
//  Created by Evgeniya on 25.02.2021.
//  Copyright © 2021 Knowlge Aps. All rights reserved.
//

import UIKit

public extension Thread {
    @objc static func executeInMainThread(_ block: @escaping () -> Void) {
        if Thread.current.isMainThread  {
            block()
        } else {
            DispatchQueue.main.async(execute: block)
        }
    }
}

public extension UIView {
    @objc func accessibilityFocuse() {
        Thread.executeInMainThread {
            UIAccessibility.post(notification: UIAccessibility.Notification.layoutChanged, argument: self)
            UIAccessibility.post(notification: UIAccessibility.Notification.screenChanged, argument: self);
        }
    }
    
    @objc func accessibilityChanged() {
        Thread.executeInMainThread {
            UIAccessibility.post(notification: UIAccessibility.Notification.layoutChanged, argument: self)
        }
    }
    
    @objc func findSuperviewOf(classType: UIView.Type) -> UIView? {
        if type(of: self) == classType {
          return self
        } else if let currentSuperview = self.superview {
            return currentSuperview.findSuperviewOf(classType: classType)
        } else {
            return nil
        }
    }
}


public extension UILabel {
    @objc func announcmentNotification() {
        let stringToSay: String
        if let attString = self.attributedText?.string {
            stringToSay = attString
        } else {
            stringToSay = self.text ?? ""
        }
        
        (stringToSay as NSString).announcmentNotification()
    }
    
    @objc func announcmentInterruptNotification() {
        let stringToSay: String
        if let attString = self.attributedText?.string {
            stringToSay = attString
        } else {
            stringToSay = self.text ?? ""
        }
        
        (stringToSay as NSString).announcmentInterruptNotification()
    }
}

public extension String {
    func announcmentNotification() {
        (self as NSString).announcmentNotification()
    }
}


public extension NSString {
    @objc func announcmentNotification() {
        if #available(iOS 11.0, *) {
            let attStr = NSAttributedString(string: self as String,
                                            attributes: [NSAttributedString.Key(
                                                            rawValue: NSAttributedString.Key.accessibilitySpeechQueueAnnouncement.rawValue) : true,
                                                         NSAttributedString.Key(
                                                            rawValue: NSAttributedString.Key.accessibilitySpeechLanguage.rawValue) : NSLocale.current.languageCode!])
            UIAccessibility.post(notification: UIAccessibility.Notification.announcement, argument: attStr)
        } else {
            // Fallback on earlier versions
        }
    }
    
    @objc func announcmentInterruptNotification() {
        if #available(iOS 11.0, *) {
            let attStr = NSAttributedString(string: self as String,
                                            attributes: [NSAttributedString.Key(
                                                            rawValue: NSAttributedString.Key.accessibilitySpeechQueueAnnouncement.rawValue) : false,
                                                         NSAttributedString.Key(
                                                            rawValue: NSAttributedString.Key.accessibilitySpeechLanguage.rawValue) : NSLocale.current.languageCode!])
            UIAccessibility.post(notification: UIAccessibility.Notification.announcement, argument: attStr)
        } else {
            // Fallback on earlier versions
        }
    }
}
