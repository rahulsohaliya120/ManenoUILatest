//
//  ProgressProtocol.swift
//  ManenoUI
//
//  Created by Evgeniya on 11.07.2020.
//

import Foundation
import UIKit

public protocol ProgressProtocol: AnyObject {
    func touchBegan(sender: UIView, event: UIEvent?)
    func touchChanged(sender: UIView, event: UIEvent?)
    func touchEnd(sender: UIView, event: UIEvent?)
}
