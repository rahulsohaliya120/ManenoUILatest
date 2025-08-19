//
//  CAGradientLayer+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.06.2020.
//

import UIKit

extension CAGradientLayer {
    public enum Direction {
        case topLeftToBottomRight
        case topRightToBottomLeft
        case topToBottom
        case bottomToTop
        
        func gradientPoint() -> (CGPoint, CGPoint) {
            switch self {
            case .topLeftToBottomRight:
                return (CGPoint(x: 0.0, y: 0.0), CGPoint(x: 1.0, y: 1.0))
            case .topRightToBottomLeft:
                return (CGPoint(x: 1.0, y: 0.0), CGPoint(x: 1.0, y: 0.0))
            case .topToBottom:
                return (CGPoint(x: 0.0, y: 0.0), CGPoint(x: 0.0, y: 1.0))
            case .bottomToTop:
                return (CGPoint(x: 0.0, y: 1.0), CGPoint(x: 0.0, y: 0.0))
            }
        }
    }
    
    public class func gradient(_ colors: [UIColor], direction: Direction) -> CAGradientLayer {
        let (startPoint, endPoint) = direction.gradientPoint()
        let gradient        = CAGradientLayer()
        gradient.startPoint = startPoint
        gradient.endPoint   = endPoint
        gradient.colors     = colors.map({ $0.cgColor })
        return gradient
    }
}
