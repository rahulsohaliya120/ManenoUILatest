//
//  UIViewController+ManenoUI.swift
//  lottie-ios
//
//  Created by Evgeniya on 25.08.2021.
//

import UIKit

extension UIViewController {
    public func presentPopup(_ vc: UIViewController) {
        if presentedViewController == nil {
            vc.modalTransitionStyle = .crossDissolve
            vc.modalPresentationStyle = .overCurrentContext
            
            present(vc, animated: true, completion: nil)
        } else {
            print("Can't pressent one more alert")
        }
    }
    
    public func presentPopupInMainWindow(_ vc: UIViewController) {
        let mainVC = UIApplication.shared.windows.first?.rootViewController
        mainVC?.presentPopup(vc)
    }
}
