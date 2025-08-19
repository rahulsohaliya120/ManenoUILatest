//
//  AccessibilityHandler.swift
//  Maneno
//
//  Created by Evgeniya on 01.10.2020.
//  Copyright © 2020 Knowlge Aps. All rights reserved.
//

import UIKit
import Foundation

@objc public class AccessibilityHandler: NSObject {
    @objc public var contentSizeDidChange: (() -> ())?
    @objc public var reduceMotionDidChange: (() -> ())?
    @objc public var reduceTransparencyDidChange: (() -> ())?
    @objc public var announcementDidFinish: ((String) -> ())?

    
    @objc public var isMotionReduceEnabled: Bool {
        return UIAccessibility.isReduceMotionEnabled
    }
    
    @objc public var isVoiceOverEnabled: Bool {
        return UIAccessibility.isVoiceOverRunning
    }
    
    @objc public var isTransparencyEnabled: Bool {
        return UIAccessibility.isReduceTransparencyEnabled
    }
    
    @objc public var isContrastEnabled: Bool {
//        if #available(iOS 13.0, *) {
//            let contrast = UITraitCollection.current.accessibilityContrast
//            return contrast == UIAccessibilityContrast.high
//        } else {
//            return false
//        }
        //Thomas asked to switch on contrast for all the time
        return true
    }

    public override init() {
        super.init()
        setupObserver()
    }
    
    deinit {
        removeObserver()
    }
    
    private func setupObserver() {
        NotificationCenter.default.addObserver(self, selector: #selector(preferredContentSizeChanged(_:)),name: UIContentSizeCategory.didChangeNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(willResignActive(_:)), name: UIApplication.didBecomeActiveNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(reduceMotion(_:)), name: UIAccessibility.reduceMotionStatusDidChangeNotification, object: nil)

        NotificationCenter.default.addObserver(self, selector: #selector(reduceTransparency(_:)), name: UIAccessibility.reduceTransparencyStatusDidChangeNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(announcementFinished(_:)), name: UIAccessibility.announcementDidFinishNotification, object: nil)
    }
    
    private func removeObserver() {
        NotificationCenter.default.removeObserver(self)
    }
    
    @objc func preferredContentSizeChanged(_ notification: Notification) {
        contentSizeDidChange?()
    }
    
    @objc func willResignActive(_ notification: Notification) {
        contentSizeDidChange?()
    }
    
    @objc func reduceMotion(_ notification: Notification) {
        reduceMotionDidChange?()
    }
    
    @objc func reduceTransparency(_ notification: Notification) {
        reduceTransparencyDidChange?()
    }
    
    @objc func announcementFinished(_ notification: Notification) {
        guard let string = notification.userInfo?[UIAccessibility.announcementStringValueUserInfoKey] as? String else { return }
        announcementDidFinish?(string)
    }
}
