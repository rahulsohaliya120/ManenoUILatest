//
//  ManenoDisplayProtocolCell.swift
//  ManenoUI
//
//  Created by Evgeniya on 05.09.2020.
//

import Foundation
public enum ManenoBookCellNodeState {
    case wait
    case showAnimated
    case forceShow
}

public protocol ManenoDisplayProtocol {
    var didAppearAnimation: ManenoBookCellNodeState { get set }
    func willDisplay(with delay: Double)
    func didEndDisplay()
}
