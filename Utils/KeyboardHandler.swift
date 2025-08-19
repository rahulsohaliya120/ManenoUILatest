//
//  KeyboardHandler.swift
//  ManenoUI
//
//  Created by Evgeniya on 27.08.2021.
//

import Foundation
import UIKit

public class KeyboardHandler: NSObject {
    public var keyboardWillAppear: ((_ height: CGFloat, _ animationDuration: CGFloat) -> ())?
    public var keyboardWillDisappear: ((_ animationDuration: CGFloat) -> ())?
    private(set) var height : CGFloat = 0
    
    override public init() {
        super.init()
        self.setupKeyboardObserver()
    }
    
    fileprivate func setupKeyboardObserver() {
        NotificationCenter.default.addObserver(self, selector: #selector(Self.keyboardWillShow(notification:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(Self.keyboardWillHide(notification:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    @objc private func keyboardWillShow(notification: NSNotification) {
        guard let height = self.heightForKeyboardFromNotification(notification: notification),
              let duration = self.animationDurationForKeyboardFromNotification(notificaiton: notification) else {
            return
        }
        self.height = height
        self.keyboardWillAppear?(height, duration)
    }
    
    @objc private func keyboardWillHide(notification: NSNotification) {
        guard let animationDuration = self.animationDurationForKeyboardFromNotification(notificaiton: notification) else {
            return
        }
        self.height = 0
        self.keyboardWillDisappear?(animationDuration)
    }
    
    private func heightForKeyboardFromNotification(notification: NSNotification) -> CGFloat? {
        guard let info = notification.userInfo as? [String : AnyObject], let kbFrame = info[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue else {
            return nil
        }
        let keyboardFrame = kbFrame.cgRectValue
        return keyboardFrame.size.height
    }
    
    private func animationDurationForKeyboardFromNotification(notificaiton: NSNotification) -> CGFloat? {
        guard let info = notificaiton.userInfo as? [String : AnyObject], let value = info[UIResponder.keyboardAnimationDurationUserInfoKey] as? NSValue else {
            return nil
        }
        
        var duration:CGFloat = 0
        value.getValue(&duration)
        return duration
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
        self.keyboardWillDisappear = nil
        self.keyboardWillAppear = nil
    }
}
