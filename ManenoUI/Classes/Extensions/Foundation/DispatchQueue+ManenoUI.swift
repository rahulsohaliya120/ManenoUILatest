//
//  DispatchQueue+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.07.2020.
//

import UIKit

public extension DispatchQueue {
    class func executeInMainThread(_ op: @escaping (() -> Void)) {
        if Thread.isMainThread {
            op()
        } else {
            DispatchQueue.main.async(execute: op)
        }
    }
    
    class func executeAfter(_ delay: Double, closure: @escaping (() -> Void)) {
        let when = DispatchTime.now() + delay
        DispatchQueue.main.asyncAfter(deadline: when, execute: closure)
    }
}
