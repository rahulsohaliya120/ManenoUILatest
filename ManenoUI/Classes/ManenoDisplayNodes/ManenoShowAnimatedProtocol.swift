//
//  ManenoShowAnimatedProtocol.swift
//  ManenoUI
//
//  Created by Evgeniya on 12.09.2020.
//

import Foundation

public protocol ManenoShowAnimatedProtocol {
    var animationDuration: Double { get }
    func showComponents(_ animated: Bool)
}
