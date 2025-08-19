//
//  UIBezierPath +ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.06.2020.
//

import UIKit

extension UIBezierPath {
    public enum PopupType {
        case arrow
        case arrow1
        case quizArrow
        
        public func controlPoints() -> (CGSize, [[CGPoint]]) {
            switch self {
            case .arrow:
                let oldSize = CGSize(width: 176.67, height: 65.0)
                let controlPoints = [[CGPoint(x: 177, y: 0)],
                                     [CGPoint(x: 177, y: 0.45), CGPoint(x: 177, y: 0), CGPoint(x: 177, y: 0.15)],
                                     [CGPoint(x: 175.6, y: 1.99), CGPoint(x: 176.55, y: 0.98), CGPoint(x: 176.09, y: 1.49)],
                                     [CGPoint(x: 132.84, y: 46.08)],
                                     [CGPoint(x: 58.99, y: 56.71), CGPoint(x: 113.08, y: 66.45), CGPoint(x: 82.57, y: 70.08)],
                                     [CGPoint(x: 46.58, y: 47.4), CGPoint(x: 54.57, y: 54.2), CGPoint(x: 50.4, y: 51.1)],
                                     [CGPoint(x: 45.38, y: 46.2), CGPoint(x: 46.17, y: 47), CGPoint(x: 45.77, y: 46.6)],
                                     [CGPoint(x: 0.33, y: 0), CGPoint(x: 45.38, y: 46.2), CGPoint(x: 9.29, y: 9.18)],
                                     [CGPoint(x: 177.0, y: 0), CGPoint(x: 177.0, y: 0), CGPoint(x: 177.0, y: 0)]
                ]
                return (oldSize, controlPoints)
                
            case .arrow1:
                let oldSize = CGSize(width: 44.0, height: 17.0)
                
                let controlPoints = [[CGPoint(x: 44, y: -1)],
                                     [CGPoint(x: 44, y: 0.36), CGPoint(x: 44, y: -1), CGPoint(x: 44, y: 0.49)],
                                     [CGPoint(x: 24.16, y: 15.22), CGPoint(x: 39.2, y: 3.95), CGPoint(x: 24.16, y: 15.22)],
                                     [CGPoint(x: 19.71, y: 15.23), CGPoint(x: 22.83, y: 16.22), CGPoint(x: 21.04, y: 16.22)],
                                     [CGPoint(x: 12.22, y: 9.63), CGPoint(x: 19.71, y: 15.23), CGPoint(x: 16.29, y: 12.67)],
                                     [CGPoint(x: 0, y: 0.5), CGPoint(x: 7.68, y: 6.24),  CGPoint(x: 2.33, y: 2.24)],
                                     [CGPoint(x: 0, y: -1), CGPoint(x: 0, y: -0.43), CGPoint(x: 0, y: -1)]
                                     ]
                return (oldSize, controlPoints)
                
            case .quizArrow:
                let oldSize = CGSize(width: 63.0, height: 27.0)
                let controlPoints = [[CGPoint(x: 63.0, y: 0.0)],
                                     [CGPoint(x: 63, y: 1.1), CGPoint(x: 63, y: 0), CGPoint(x: 63, y: 0.4)],
                                     [CGPoint(x: 51.7, y: 1.19), CGPoint(x: 56.03, y: 1.15), CGPoint(x: 51.7, y: 1.19)],
                                     [CGPoint(x: 41.9, y: 4.21), CGPoint(x: 48.24, y: 1.22), CGPoint(x: 44.81, y: 2.15)],
                                     [CGPoint(x: 21.53, y: 25.86), CGPoint(x: 34.64, y: 9.36), CGPoint(x: 27.23, y: 16.45)],
                                     [CGPoint(x: 17.26, y: 24.83), CGPoint(x: 20.36, y: 27.53), CGPoint(x: 17.25, y: 27.51)],
                                     [CGPoint(x: 17.66, y: 21.66), CGPoint(x: 17.26, y: 24.37), CGPoint(x: 17.43, y: 23.24)],
                                     [CGPoint(x: 18.38, y: 16.47), CGPoint(x: 17.87, y: 20.23), CGPoint(x: 18.14, y: 18.44)],
                                     [CGPoint(x: 5.09, y: 1.55), CGPoint(x: 19.45, y: 7.81), CGPoint(x: 12.96, y: 1.49)],
                                     [CGPoint(x: 2.25, y: 1.22), CGPoint(x: 4.11, y: 1.56), CGPoint(x: 3.16, y: 1.44)],
                                     [CGPoint(x: 0, y: 0), CGPoint(x: 0, y: 0.15), CGPoint(x: 0, y: 0)],
                                     [CGPoint(x: 63.0, y: 0.0)]]
                 return (oldSize, controlPoints)
            }
        }
    }
    
    
    public enum TabBarType {
        case tabBar
        
        public func controlPoints() -> (CGSize, [[CGPoint]]) {
            switch self {
            case .tabBar:
                let oldSize = CGSize(width: 143.0, height: 31.0)
                
                let controlPoints = [
                    [CGPoint(x: 72, y: 1)],
                    [CGPoint(x: 94.3, y: 5.12),CGPoint(x: 79.84, y: 1), CGPoint(x: 87.35, y: 2.45)],
                    [CGPoint(x: 115.08, y: 15.64), CGPoint(x: 100.18, y: 6.87), CGPoint(x: 110.49, y: 12.37)],
                    [CGPoint(x: 143.46, y: 31), CGPoint(x: 124.33, y: 22.22), CGPoint(x: 134.49, y: 27.51)],
                    [CGPoint(x: 144.0, y: 31), CGPoint(x: 144.0, y: 31), CGPoint(x: 144.0, y: 31)],
                    [CGPoint(x: 144.0, y: 32), CGPoint(x: 144.0, y: 32), CGPoint(x: 144.0, y: 32)],
                    [CGPoint(x: 1, y: 32), CGPoint(x: 1, y: 32), CGPoint(x: 1, y: 32)],
                    [CGPoint(x: 1, y: 30.82), CGPoint(x: 1, y: 30.82), CGPoint(x: 1, y: 30.82)],
                    [CGPoint(x: 1.41, y: 30.66), CGPoint(x: 1.41, y: 30.66), CGPoint(x: 1.41, y: 30.66)],
                    [CGPoint(x: 28.92, y: 15.64), CGPoint(x: 10.17, y: 27.17), CGPoint(x: 19.97, y: 22.01)],
                    [CGPoint(x: 49.7, y: 5.12), CGPoint(x: 33.51, y: 12.37), CGPoint(x: 43.82, y: 6.87)],
                    [CGPoint(x: 71.19, y: 1.01), CGPoint(x: 56.41, y: 2.55), CGPoint(x: 63.64, y: 1.1)],
                    [CGPoint(x: 72.1, y: 1), CGPoint(x: 72.1, y: 1), CGPoint(x: 72.1, y: 1)]
                ]
                return (oldSize, controlPoints)
            }
        }
    }
    
    public enum CategoriesType {
        case categories1
        case categories2
        case categories3
        case categoriesNoRounding
        case collectionsHorizontal
        case collectionsVertical
        case collectionsBig

        // REGEX to match output from PainCode -> /CGPoint[^\)]+.|, |\n/g
        func controlPoints() -> (CGSize, [[CGPoint]]) {
            switch self {
            case .categories1:
                let oldSize = CGSize(width: 170.0, height: 75.0)
                let controlPoints = [
                    [CGPoint(x: 156.9, y: 4.85)],
                    [CGPoint(x: 12.18, y: 4.21), CGPoint(x: 120.64, y: 0), CGPoint(x: 55.47, y: -2.78)],
                    [CGPoint(x: 0.29, y: 17.31), CGPoint(x: 5.61, y: 5.28), CGPoint(x: 0.65, y: 10.66)],
                    [CGPoint(x: 0.91, y: 55.01), CGPoint(x: -0.43, y: 30.3), CGPoint(x: 0.37, y: 43.8)],
                    [CGPoint(x: 13.96, y: 70.39), CGPoint(x: 1.28, y: 62.52), CGPoint(x: 6.56, y: 69.07)],
                    [CGPoint(x: 154.07, y: 69.72), CGPoint(x: 65.67, y: 79.56), CGPoint(x: 103.48, y: 72.73)],
                    [CGPoint(x: 169.69, y: 53.57), CGPoint(x: 162.65, y: 69.21), CGPoint(x: 169.48, y: 62.16)],
                    [CGPoint(x: 169.3, y: 17.46), CGPoint(x: 169.99, y: 41.1), CGPoint(x: 170.35, y: 29)],
                    [CGPoint(x: 156.9, y: 4.85), CGPoint(x: 168.7, y: 10.84), CGPoint(x: 163.49, y: 5.73)]
                ]
                return (oldSize, controlPoints)
                
            case .categories2:
                let oldSize = CGSize(width: 227.0, height: 111.0)
                let controlPoints = [
                    [CGPoint(x: 204.89, y: 7.32)],
                    [CGPoint(x: 23.65, y: 2.99), CGPoint(x: 139.9, y: 0.46), CGPoint(x: 94.77, y: -2.8)],
                    [CGPoint(x: 1.13, y: 24.96), CGPoint(x: 11.77, y: 3.96), CGPoint(x: 2.09, y: 13.08)],
                    [CGPoint(x: 1.46, y: 85.8), CGPoint(x: -0.69, y: 47.43), CGPoint(x: -0.12, y: 69.25)],
                    [CGPoint(x: 25.28, y: 108.54), CGPoint(x: 2.56, y: 99.08), CGPoint(x: 12.96, y: 108.1)],
                    [CGPoint(x: 205.68, y: 108.39), CGPoint(x: 113.92, y: 111.67), CGPoint(x: 131.93, y: 112.02)],
                    [CGPoint(x: 225.53, y: 88.46), CGPoint(x: 216.32, y: 107.87), CGPoint(x: 224.86, y: 99.09)],
                    [CGPoint(x: 224.81, y: 24.36), CGPoint(x: 226.73, y: 69.27), CGPoint(x: 228.44, y: 44.92)],
                    [CGPoint(x: 204.81, y: 7.32), CGPoint(x: 223.12, y: 14.75), CGPoint(x: 214.6, y: 8.25)]
                ]
                return (oldSize, controlPoints)

            case .categories3:
                let oldSize = CGSize(width: 146.0, height: 65.0)
                let controlPoints = [
                    [CGPoint(x: 133.39, y: 5.01)],
                    [CGPoint(x: 11.84, y: 4.46), CGPoint(x: 102.73, y: 0.99), CGPoint(x: 48.3, y: -1.28)],
                    [CGPoint(x: 1.21, y: 16.14), CGPoint(x: 5.96, y: 5.38), CGPoint(x: 1.52, y: 10.19)],
                    [CGPoint(x: 1.74, y: 46.5), CGPoint(x: 0.67, y: 26.59), CGPoint(x: 1.29, y: 37.4)],
                    [CGPoint(x: 13.45, y: 60.23), CGPoint(x: 2.07, y: 53.22), CGPoint(x: 6.82, y: 59.08)],
                    [CGPoint(x: 130.78, y: 59.61), CGPoint(x: 56.69, y: 67.73), CGPoint(x: 88.67, y: 62.15)],
                    [CGPoint(x: 144.76, y: 45.16), CGPoint(x: 138.46, y: 59.15), CGPoint(x: 144.57, y: 52.85)],
                    [CGPoint(x: 144.46, y: 16.26), CGPoint(x: 145.01, y: 34.69), CGPoint(x: 145.24, y: 25.28)],
                    [CGPoint(x: 133.39, y: 5.01), CGPoint(x: 143.95, y: 10.34), CGPoint(x: 139.29, y: 5.78)]
                ]
                return (oldSize, controlPoints)

            // Most flexible way of creating clip path for rounded banners and images
            // IMPORTAINT NOTE: Please add corner radius at the top of this path
            case .categoriesNoRounding:
                let oldSize = CGSize(width: 960.0, height: 368.0)
                let controlPoints = [
                    [CGPoint(x: 10.21, y: 5.05)],
                    [CGPoint(x: 480, y: -0.03), CGPoint(x: 10.21, y: 5.05), CGPoint(x: 296.45, y: -0.03)],
                    [CGPoint(x: 949.79, y: 5.05), CGPoint(x: 663.55, y: -0.03), CGPoint(x: 949.79, y: 5.05)],
                    [CGPoint(x: 960, y: 183.97), CGPoint(x: 949.79, y: 5.05), CGPoint(x: 960, y: 114.08)],
                    [CGPoint(x: 949.79, y: 362.9), CGPoint(x: 960, y: 253.87), CGPoint(x: 949.79, y: 362.9)],
                    [CGPoint(x: 480, y: 367.98), CGPoint(x: 949.79, y: 362.9), CGPoint(x: 663.55, y: 367.98)],
                    [CGPoint(x: 10.21, y: 362.9), CGPoint(x: 296.45, y: 367.98), CGPoint(x: 10.21, y: 362.9)],
                    [CGPoint(x: 0, y: 183.97), CGPoint(x: 10.21, y: 362.9), CGPoint(x: 0, y: 253.87)],
                    [CGPoint(x: 10.21, y: 5.05), CGPoint(x: 0, y: 114.08), CGPoint(x: 10.21, y: 5.05)]
                ]
                return (oldSize, controlPoints)

            case .collectionsHorizontal:
                let oldSize = CGSize(width: 959, height: 367)
                let controlPoints = [
                    [CGPoint(x: 951.03, y: 38.19)],
                    [CGPoint(x: 958.5, y: 185), CGPoint(x: 954.06, y: 75.83), CGPoint(x: 958.5, y: 138.93)],
                    [CGPoint(x: 951.03, y: 331.81), CGPoint(x: 958.5, y: 231.07), CGPoint(x: 954.06, y: 294.17)],
                    [CGPoint(x: 916.73, y: 363.96), CGPoint(x: 949.59, y: 349.83), CGPoint(x: 934.81, y: 363.67)],
                    [CGPoint(x: 479, y: 368.5), CGPoint(x: 836.95, y: 365.27), CGPoint(x: 625.33, y: 368.5)],
                    [CGPoint(x: 41.27, y: 363.96), CGPoint(x: 332.67, y: 368.5), CGPoint(x: 121.06, y: 365.27)],
                    [CGPoint(x: 6.97, y: 331.81), CGPoint(x: 23.19, y: 363.67), CGPoint(x: 8.41, y: 349.83)],
                    [CGPoint(x: -0.5, y: 185), CGPoint(x: 3.94, y: 294.17), CGPoint(x: -0.5, y: 231.07)],
                    [CGPoint(x: 6.97, y: 38.19), CGPoint(x: -0.5, y: 138.93), CGPoint(x: 3.94, y: 75.83)],
                    [CGPoint(x: 41.27, y: 6.04), CGPoint(x: 8.41, y: 20.17), CGPoint(x: 23.19, y: 6.33)],
                    [CGPoint(x: 479, y: 1.5), CGPoint(x: 121.06, y: 4.73), CGPoint(x: 332.67, y: 1.5)],
                    [CGPoint(x: 916.73, y: 6.04), CGPoint(x: 625.33, y: 1.5), CGPoint(x: 836.95, y: 4.73)],
                    [CGPoint(x: 951.03, y: 38.19), CGPoint(x: 934.81, y: 6.33), CGPoint(x: 949.59, y: 20.17) ]
                ]
                return (oldSize, controlPoints)

            case .collectionsVertical:
                let oldSize = CGSize(width: 587, height: 760)
                let controlPoints = [
                    [CGPoint(x: 581.39, y: 44.35)],
                    [CGPoint(x: 586.78, y: 381), CGPoint(x: 583.1, y: 112.12), CGPoint(x: 586.78, y: 270.32)],
                    [CGPoint(x: 581.39, y: 717.64), CGPoint(x: 586.78, y: 491.68), CGPoint(x: 583.1, y: 649.88)],
                    [CGPoint(x: 548.15, y: 751.85), CGPoint(x: 580.92, y: 736.04), CGPoint(x: 566.53, y: 750.87)],
                    [CGPoint(x: 293.28, y: 760.5), CGPoint(x: 492.02, y: 754.86), CGPoint(x: 375.73, y: 760.5)],
                    [CGPoint(x: 38.41, y: 751.85), CGPoint(x: 210.83, y: 760.5), CGPoint(x: 94.54, y: 754.86)],
                    [CGPoint(x: 5.17, y: 717.64), CGPoint(x: 20.03, y: 750.87), CGPoint(x: 5.64, y: 736.04)],
                    [CGPoint(x: -0.22, y: 381), CGPoint(x: 3.46, y: 649.88), CGPoint(x: -0.22, y: 491.68)],
                    [CGPoint(x: 5.17, y: 44.35), CGPoint(x: -0.22, y: 270.32), CGPoint(x: 3.46, y: 112.12)],
                    [CGPoint(x: 38.41, y: 10.15), CGPoint(x: 5.64, y: 25.96), CGPoint(x: 20.03, y: 11.13)],
                    [CGPoint(x: 293.28, y: 1.5), CGPoint(x: 94.54, y: 7.14), CGPoint(x: 210.83, y: 1.5)],
                    [CGPoint(x: 548.15, y: 10.15), CGPoint(x: 375.73, y: 1.5), CGPoint(x: 492.02, y: 7.14)],
                    [CGPoint(x: 581.39, y: 44.35), CGPoint(x: 566.53, y: 11.13), CGPoint(x: 580.92, y: 25.96)]
                ]
                return (oldSize, controlPoints)

            case .collectionsBig:
                let oldSize = CGSize(width: 959, height: 759)
                let controlPoints = [
                    [CGPoint(x: 949.7, y: 43.51)],
                    [CGPoint(x: 958.5, y: 379.98), CGPoint(x: 952.5, y: 111.37), CGPoint(x: 958.5, y: 269.4)],
                    [CGPoint(x: 949.7, y: 716.45), CGPoint(x: 958.5, y: 490.57), CGPoint(x: 952.5, y: 648.59)],
                    [CGPoint(x: 915.77, y: 750.15), CGPoint(x: 948.94, y: 734.92), CGPoint(x: 934.24, y: 749.52)],
                    [CGPoint(x: 479, y: 759.48), CGPoint(x: 835.27, y: 752.87), CGPoint(x: 624.75, y: 759.48)],
                    [CGPoint(x: 42.23, y: 750.15), CGPoint(x: 333.25, y: 759.48), CGPoint(x: 122.73, y: 752.87)],
                    [CGPoint(x: 8.3, y: 716.45), CGPoint(x: 23.76, y: 749.52), CGPoint(x: 9.06, y: 734.92)],
                    [CGPoint(x: -0.5, y: 379.98), CGPoint(x: 5.49, y: 648.59), CGPoint(x: -0.5, y: 490.57)],
                    [CGPoint(x: 8.3, y: 43.51), CGPoint(x: -0.5, y: 269.4), CGPoint(x: 5.49, y: 111.37)],
                    [CGPoint(x: 42.23, y: 9.82), CGPoint(x: 9.06, y: 25.05), CGPoint(x: 23.76, y: 10.44)],
                    [CGPoint(x: 479, y: 0.48), CGPoint(x: 122.73, y: 7.09), CGPoint(x: 333.25, y: 0.48)],
                    [CGPoint(x: 915.77, y: 9.82), CGPoint(x: 624.75, y: 0.48), CGPoint(x: 835.27, y: 7.09)],
                    [CGPoint(x: 949.7, y: 43.51), CGPoint(x: 934.24, y: 10.44), CGPoint(x: 948.94, y: 25.05)]
                ]
                return (oldSize, controlPoints)
            }
        }
    }
    
    public enum ControlType {
        case primary1
        case primary2
        case circle
        case roundedRect
        case customRoundedRect(Int)
        case heart

        case menu
        case v2_primarySmall
        case v2_primaryBig
        
        case bookTop
        case bookBottom
        case textfield
        
        //note: for future.don't used for now
        case temp1
        
        func controlPoints() -> (CGSize, [[CGPoint]]) {
            switch self {
            case .primary1:
                let oldSize = CGSize(width: 199.47, height: 67.22)
                let controlPoints = [[CGPoint(x: 0.66, y: 37.37)],
                                     [CGPoint(x: 23.92, y: 66.43),  CGPoint(x: 2.05, y: 51.93),   CGPoint(x: 5.34, y: 63.28)],
                                     [CGPoint(x: 172.62, y: 59.68), CGPoint(x: 42.49, y: 69.59),  CGPoint(x: 153.01, y: 62.39)],
                                     [CGPoint(x: 196.59, y: 43.21), CGPoint(x: 192.24, y: 56.97), CGPoint(x: 194.57, y: 50.13)],
                                     [CGPoint(x: 198.93, y: 16.56), CGPoint(x: 198.61, y: 36.3),  CGPoint(x: 200.4, y: 21.45)],
                                     [CGPoint(x: 188.58, y: 8.07),  CGPoint(x: 197.46, y: 11.67), CGPoint(x: 196.19, y: 10.35)],
                                     [CGPoint(x: 44.06, y: 0.61),   CGPoint(x: 180.97, y: 5.78),  CGPoint(x: 89.58, y: -2.26)],
                                     [CGPoint(x: 6.45, y: 9.42),    CGPoint(x: 26.99, y: 1.69),   CGPoint(x: 15.73, y: 1.69)],
                                     [CGPoint(x: 0.66, y: 37.37),   CGPoint(x: -0.37, y: 15.11),  CGPoint(x: -0.74, y: 22.82)]]
                return (oldSize, controlPoints)
                
            case .primary2:
                let oldSize = CGSize(width: 192.24, height: 57)
                let controlPoints = [[CGPoint(x: 191.7, y: 29.33)],
                                     [CGPoint(x: 168.1, y: 57.17), CGPoint(x: 190.37, y: 41.67),CGPoint(x: 185.88, y: 54.49)],
                                     [CGPoint(x: 25.71, y: 51.44), CGPoint(x: 150.32, y: 59.84),CGPoint(x: 44.48, y: 53.74)],
                                     [CGPoint(x: 2.76, y: 37.48),  CGPoint(x: 6.93, y: 49.14),  CGPoint(x: 4.69, y: 43.34)],
                                     [CGPoint(x: 0.52, y: 14.88),  CGPoint(x: 0.82, y: 31.62),  CGPoint(x: -0.89, y: 19.03)],
                                     [CGPoint(x: 10.43, y: 7.68), CGPoint(x: 1.92, y: 10.73), CGPoint(x: 3.14, y: 9.61)],
                                     [CGPoint(x: 148.37, y: 0.14), CGPoint(x: 17.71, y: 5.74), CGPoint(x: 100.01, y: 0.14)],
                                     [CGPoint(x: 185.66, y: 5.22), CGPoint(x: 167.2, y: 0.14), CGPoint(x: 176.77, y: -1.34)],
                                     [CGPoint(x: 191.7, y: 29.33), CGPoint(x: 192.19, y: 10.04), CGPoint(x: 193.04, y: 16.99)]]
                return (oldSize, controlPoints)
                
            case .circle:
                let oldSize = CGSize(width: 55.0, height: 54.0)
                let controlPoints = [[CGPoint(x: 28.0, y: 54.0)],
                                     [CGPoint(x: 55, y: 27.5), CGPoint(x: 43.13, y: 54), CGPoint(x: 55, y: 43.45)],
                                     [CGPoint(x: 28, y: 0), CGPoint(x: 55, y: 11.55), CGPoint(x: 43.46, y: 0)],
                                     [CGPoint(x: 0, y: 27.5), CGPoint(x: 12.54, y: 0), CGPoint(x: 0, y: 9.22)],
                                     [CGPoint(x: 28, y: 54), CGPoint(x: 0, y: 45.78), CGPoint(x: 12.87, y: 54)]]
                return (oldSize, controlPoints)
                
            case .roundedRect:
                let oldSize = CGSize(width: 134.0, height: 44.0)
                return (oldSize, [[CGPoint]]())
                
            case .customRoundedRect(_):
                let oldSize = CGSize(width: 134.0, height: 44.0)
                return (oldSize, [[CGPoint]]())
                
            case .heart:
                let oldSize = CGSize(width: 58.8, height: 53.03)
                let controlPoints = [[CGPoint(x: 58.79, y: 15.68)],
                                     [CGPoint(x: 29.54, y: 51.03), CGPoint(x: 60.62, y: 32.34), CGPoint(x: 34.95, y: 51.03)],
                                     [CGPoint(x: 0.1, y: 15.68), CGPoint(x: 22.11, y: 51.03), CGPoint(x: -1.73, y: 30.57)],
                                     [CGPoint(x: 29.45, y: 6.38), CGPoint(x: 1.86, y: 1.41), CGPoint(x: 18.44, y: -4.78)],
                                     [CGPoint(x: 58.79, y: 15.68), CGPoint(x: 40.45, y: -4.78), CGPoint(x: 56.96, y: -1.06)]]
                return (oldSize, controlPoints)

            case .menu:
                let oldSize = CGSize(width: 54.0, height: 54.0)
                let controlPoints = [[CGPoint(x: 6.99, y: 7.12)],
                                     [CGPoint(x: 50.04, y: 9.91), CGPoint(x: 19.85, y: -4.06), CGPoint(x: 45.71, y: -1.27)],
                                     [CGPoint(x: 48.92, y: 45.7), CGPoint(x: 56.75, y: 27.25), CGPoint(x: 53.95, y: 37.87)],
                                     [CGPoint(x: 28.79, y: 53.52), CGPoint(x: 46.69, y: 49.17), CGPoint(x: 41.09, y: 51.85)],
                                     [CGPoint(x: 3.07, y: 44.02), CGPoint(x: 16.49, y: 55.2), CGPoint(x: 6.89, y: 52.41)],
                                     [CGPoint(x: 6.99, y: 7.12), CGPoint(x: 0.28, y: 37.87), CGPoint(x: -3.63, y: 18.86)]]
                return (oldSize, controlPoints)
                
            case .v2_primarySmall:
                let oldSize = CGSize(width: 226.0, height: 59.0)
                let controlPoints = [[ CGPoint(x: 17.5, y: 3.79)],
                                     [ CGPoint(x: 95.66, y: 0.1),    CGPoint(x: 31.02, y: 0.74),   CGPoint(x: 60.33, y: -0.37)],
                                     [ CGPoint(x: 211.39, y: 6.01),  CGPoint(x: 131.09, y: 0.57),  CGPoint(x: 172.83, y: 2.63)],
                                     [ CGPoint(x: 226, y: 23.3),     CGPoint(x: 220.07, y: 6.76),  CGPoint(x: 226.93, y: 14.48)],
                                     [ CGPoint(x: 208.37, y: 50.41), CGPoint(x: 224.86, y: 34.14), CGPoint(x: 221.67, y: 46.22)],
                                     [ CGPoint(x: 196.47, y: 52.53), CGPoint(x: 205.99, y: 51.16), CGPoint(x: 201.83, y: 51.86)],
                                     [ CGPoint(x: 176.54, y: 54.44), CGPoint(x: 191.05, y: 53.19), CGPoint(x: 184.26, y: 53.84)],
                                     [ CGPoint(x: 122.27, y: 57.52), CGPoint(x: 161.1, y: 55.66),  CGPoint(x: 141.86, y: 56.72)],
                                     [ CGPoint(x: 27.67, y: 58.03),  CGPoint(x: 83.16, y: 59.11),  CGPoint(x: 42.39, y: 59.63)],
                                     [ CGPoint(x: 0.48, y: 32.22),   CGPoint(x: 12.08, y: 56.35),  CGPoint(x: 2.64, y: 44.39)],
                                     [ CGPoint(x: 2.89, y: 14.64),   CGPoint(x: -0.6, y: 26.12),   CGPoint(x: 0.11, y: 19.84)],
                                     [ CGPoint(x: 17.5, y: 3.79),    CGPoint(x: 5.7, y: 9.39),     CGPoint(x: 10.56, y: 5.35)]
                                     ]
                return (oldSize, controlPoints)

            case .v2_primaryBig:
                let oldSize = CGSize(width: 416.0, height: 66.0)
                let controlPoints = [[CGPoint(x: 35.36, y: 4.2)],
                                     [CGPoint(x: 404.77, y: 9.88), CGPoint(x: 82.06, y: -0.18), CGPoint(x: 290.78, y: -4.49)],
                                     [CGPoint(x: 418.72, y: 27.55), CGPoint(x: 413.38, y: 10.96), CGPoint(x: 419.7, y: 18.9)],
                                     [CGPoint(x: 411.93, y: 47.97), CGPoint(x: 417.94, y: 34.45), CGPoint(x: 416.42, y: 41.74)],
                                     [CGPoint(x: 388.02, y: 61.84), CGPoint(x: 407.4, y: 54.26), CGPoint(x: 400.02, y: 59.22)],
                                     [CGPoint(x: 365.56, y: 64.39), CGPoint(x: 383.95, y: 62.73), CGPoint(x: 376.11, y: 63.58)],
                                     [CGPoint(x: 326.05, y: 66.66), CGPoint(x: 354.95, y: 65.2), CGPoint(x: 341.48, y: 65.97)],
                                     [CGPoint(x: 217.12, y: 69.66), CGPoint(x: 295.19, y: 68.04), CGPoint(x: 256.45, y: 69.13)],
                                     [CGPoint(x: 104.53, y: 69.27), CGPoint(x: 177.78, y: 70.18), CGPoint(x: 137.83, y: 70.14)],
                                     [CGPoint(x: 31.6, y: 63.85), CGPoint(x: 71.31, y: 68.4), CGPoint(x: 44.5, y: 66.7)],
                                     [CGPoint(x: 0, y: 32.48), CGPoint(x: 11.7, y: 59.45), CGPoint(x: 0.08, y: 46.01)],
                                     [CGPoint(x: 8.78, y: 14.01), CGPoint(x: -0.04, y: 25.71), CGPoint(x: 2.85, y: 19.13)],
                                     [CGPoint(x: 35.36, y: 4.2), CGPoint(x: 14.69, y: 8.91), CGPoint(x: 23.52, y: 5.31)]
                ]
                return (oldSize, controlPoints)
                
            case .bookTop:
                let oldSize = CGSize(width: 137.0, height: 186.0)
                let controlPoints = [
                    [CGPoint(x: 6.75, y: 0)],
                    [CGPoint(x: 132.75, y: 0.47), CGPoint(x: 6.75, y: 0), CGPoint(x: 132.75, y: 0.47)],
                    [CGPoint(x: 134.95, y: 1.15), CGPoint(x: 133.53, y: 0.48), CGPoint(x: 134.3, y: 0.71)],
                    [CGPoint(x: 135.22, y: 1.33), CGPoint(x: 135.22, y: 1.33), CGPoint(x: 135.22, y: 1.33)],
                    [CGPoint(x: 137, y: 4.65),  CGPoint(x: 136.33, y: 2.07), CGPoint(x: 137, y: 3.32)],
                    [CGPoint(x: 137, y: 9), CGPoint(x: 137, y: 4.65), CGPoint(x: 137, y: 6.2)],
                    [CGPoint(x: 0, y: 9), CGPoint(x: 0, y: 9), CGPoint(x: 0, y: 9)],
                    [CGPoint(x: 0, y: 2.65), CGPoint(x: 0, y: 4.94), CGPoint(x: 0, y: 2.65)],
                    [CGPoint(x: 0.79, y: 1.67), CGPoint(x: 0, y: 2.18), CGPoint(x: 0.33, y: 1.77)],
                    [CGPoint(x: 4.75, y: 0.8), CGPoint(x: 4.75, y: 0.8), CGPoint(x: 4.75, y: 0.8)],
                    [CGPoint(x: 4.95, y: 0.73), CGPoint(x: 4.82, y: 0.78),CGPoint(x: 4.89, y: 0.76)],
                    [CGPoint(x: 6.32, y: 0.09), CGPoint(x: 6.32, y: 0.09), CGPoint(x: 6.32, y: 0.09)],
                    [CGPoint(x: 6.75, y: 0), CGPoint(x: 6.45, y: 0.03), CGPoint(x: 6.6, y: -0)]
                ]
                return (oldSize, controlPoints)
                
                
            case .bookBottom:
                let oldSize = CGSize(width: 137.0, height: 186.0)
                let controlPoints = [
                    [CGPoint(x: 137, y: 0)],
                    [CGPoint(x: 137, y: 3.69), CGPoint(x: 137, y: 0), CGPoint(x: 137, y: 1.74)],
                    [CGPoint(x: 136.02, y: 6.05), CGPoint(x: 137, y: 4.57), CGPoint(x: 136.65, y: 5.42)],
                    [CGPoint(x: 135.4, y: 6.65), CGPoint(x: 135.4, y: 6.65), CGPoint(x: 135.4, y: 6.65)],
                    [CGPoint(x: 134.55, y: 7), CGPoint(x: 135.18, y: 6.88), CGPoint(x: 134.87, y: 7)],
                    [CGPoint(x: 133.55, y: 7.54), CGPoint(x: 134.15, y: 7), CGPoint(x: 133.77, y: 7.2)],
                    [CGPoint(x: 133.03, y: 8.33), CGPoint(x: 133.03, y: 8.33), CGPoint(x: 133.03, y: 8.33)],
                    [CGPoint(x: 131.79, y: 9), CGPoint(x: 132.75, y: 8.75), CGPoint(x: 132.29, y: 9)],
                    [CGPoint(x: 6.27, y: 9), CGPoint(x: 6.27, y: 9), CGPoint(x: 6.27, y: 9)],
                    [CGPoint(x: 4.92, y: 8.76), CGPoint(x: 5.81, y: 9), CGPoint(x: 5.35, y: 8.92)],
                    [CGPoint(x: 1.32, y: 7.48), CGPoint(x: 1.32, y: 7.48), CGPoint(x: 1.32, y: 7.48)],
                    [CGPoint(x: 0, y: 5.6), CGPoint(x: 0.53, y: 7.19), CGPoint(x: 0, y: 6.44)],
                    [CGPoint(x: 0, y: 0), CGPoint(x: 0, y: 3.05), CGPoint(x: 0, y: 0)],
                    [CGPoint(x: 137, y: 0), CGPoint(x: 137, y: 0), CGPoint(x: 137, y: 0)]
                ]
                return (oldSize, controlPoints)
                
            case .textfield:
                let oldSize = CGSize(width: 469.0, height: 62.0)
                let controlPoints = [
                    [CGPoint(x: 462, y: 31)],
                    [CGPoint(x: 459.84, y: 13.43), CGPoint(x: 462, y: 25.67), CGPoint(x: 460.95, y: 19.02)],
                    [CGPoint(x: 444.06, y: 0.76), CGPoint(x: 458.33, y: 5.9), CGPoint(x: 451.67, y: 0.8)],
                    [CGPoint(x: 231, y: 0), CGPoint(x: 408.71, y: 0.56), CGPoint(x: 303.25, y: 0)],
                    [CGPoint(x: 17.94, y: 0.76), CGPoint(x: 158.75, y: 0), CGPoint(x: 53.29, y: 0.56)],
                    [CGPoint(x: 2.16, y: 13.43), CGPoint(x: 10.33, y: 0.8), CGPoint(x: 3.67, y: 5.9)],
                    [CGPoint(x: 0, y: 31), CGPoint(x: 1.05, y: 19.02), CGPoint(x: 0, y: 25.67)],
                    [CGPoint(x: 2.16, y: 48.57), CGPoint(x: 0, y: 36.33), CGPoint(x: 1.05, y: 42.98)],
                    [CGPoint(x: 17.94, y: 61.24), CGPoint(x: 3.67, y: 56.1), CGPoint(x: 10.33, y: 61.2)],
                    [CGPoint(x: 231, y: 62), CGPoint(x: 53.29, y: 61.44), CGPoint(x: 158.75, y: 62)],
                    [CGPoint(x: 444.06, y: 61.24), CGPoint(x: 303.25, y: 62), CGPoint(x: 408.71, y: 61.44)],
                    [CGPoint(x: 459.84, y: 48.57), CGPoint(x: 451.67, y: 61.2), CGPoint(x: 458.33, y: 56.1)],
                    [CGPoint(x: 462, y: 31), CGPoint(x: 460.95, y: 42.98), CGPoint(x: 462, y: 36.33)]
                ]
                return (oldSize, controlPoints)
                
            case .temp1:
                let oldSize = CGSize(width: 396.0, height: 237.0)
                let controlPoints = [[CGPoint(x: 0.0, y: 111.62)],
                                     [CGPoint(x: 27.97, y: 24.48), CGPoint(x: 1.96, y: 61.96), CGPoint(x: 11.28, y: 32.91)],
                                     [CGPoint(x: 183.73, y: 0), CGPoint(x: 53, y: 11.84), CGPoint(x: 125.77, y: 0)],
                                     [CGPoint(x: 325.42, y: 16.48), CGPoint(x: 222.37, y: 0), CGPoint(x: 269.6, y: 5.49)],
                                     [CGPoint(x: 387.33, y: 55.81), CGPoint(x: 361.57, y: 24.44), CGPoint(x: 382.21, y: 37.55)],
                                     [CGPoint(x: 389.2, y: 170.02), CGPoint(x: 395, y: 83.2), CGPoint(x: 401.19, y: 119.14)],
                                     [CGPoint(x: 325.42, y: 233.62), CGPoint(x: 377.22, y: 220.9), CGPoint(x: 353.3, y: 229.27)],
                                     [CGPoint(x: 97.41, y: 232.71), CGPoint(x: 297.54, y: 237.97), CGPoint(x: 154.48, y: 238.43)],
                                     [CGPoint(x: 19.23, y: 189.7), CGPoint(x: 40.34, y: 226.99), CGPoint(x: 32.1, y: 215.07)],
                                     [CGPoint(x: -0, y: 111.62), CGPoint(x: 10.65, y: 172.79), CGPoint(x: 4.24, y: 146.76)],
                                     [CGPoint(x: 27.97, y: 24.48), CGPoint(x: 1.96, y: 61.96), CGPoint(x: 11.28, y: 32.91)]]
                return (oldSize, controlPoints)
            }
        }
    }
    
    func translate(by point: CGPoint) -> CGPath {
        let bezierPath = UIBezierPath()
        bezierPath.cgPath = self.cgPath
        bezierPath.apply(CGAffineTransform(translationX: point.x, y: point.y))
        
        return bezierPath.cgPath
    }
    
    public class func tabBarPath(for size: CGSize, xShift: CGFloat, yShift: CGFloat, type: TabBarType) -> UIBezierPath {
        let oldSize          = type.controlPoints().0
        let relatedXShift = xShift * oldSize.width/size.width
        let relatedYShift = yShift * oldSize.height/size.height
        let allControlPoints = type.controlPoints().1.map { pointControls in
            return pointControls.map({ CGPoint(x: $0.x + relatedXShift, y: $0.y + relatedYShift) })
        }
        
        let primaryControlPoints = self.calculateNewPrimaryPoints(for: size, oldSize: oldSize, allControlPoints: allControlPoints)
        return self.path(for: size, primaryControlPoints: primaryControlPoints)
    }
    
    class func popupsPath(for size: CGSize, type: PopupType) -> UIBezierPath {
        let oldSize          = type.controlPoints().0
        let allControlPoints = type.controlPoints().1
        
        let primaryControlPoints = self.calculateNewPrimaryPoints(for: size, oldSize: oldSize, allControlPoints: allControlPoints)
        return self.path(for: size, primaryControlPoints: primaryControlPoints)
    }
    
    public class func categoriesPath(for size: CGSize, type: CategoriesType) -> UIBezierPath {
        let oldSize          = type.controlPoints().0
        let allControlPoints = type.controlPoints().1
        
        let primaryControlPoints = self.calculateNewPrimaryPoints(for: size, oldSize: oldSize, allControlPoints: allControlPoints)
        return self.path(for: size, primaryControlPoints: primaryControlPoints)
    }
    
    public class func buttonPath(for size: CGSize, type: ControlType) -> UIBezierPath {
        switch type {
        case .roundedRect:
            return UIBezierPath(roundedRect: CGRect(x: 0, y: 0, width: size.width, height: size.height),
                                byRoundingCorners: [.topRight, .topLeft, .bottomLeft, .bottomRight],
                                cornerRadii: CGSize(width: size.height / 2, height: size.height / 2))

        case .customRoundedRect(let cornerRadius):
            return UIBezierPath(roundedRect: CGRect(x: 0, y: 0, width: size.width, height: size.height),
                                byRoundingCorners: [.topRight, .topLeft, .bottomLeft, .bottomRight],
                                cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        default:
            let oldSize          = type.controlPoints().0
            let allControlPoints = type.controlPoints().1
            
            let primaryControlPoints = self.calculateNewPrimaryPoints(for: size, oldSize: oldSize, allControlPoints: allControlPoints)
            return self.path(for: size, primaryControlPoints: primaryControlPoints)
        }
    }
    
    class func path(for size: CGSize, primaryControlPoints: [[CGPoint]]) -> UIBezierPath {
        let bezierPath = UIBezierPath()
        
        _ = primaryControlPoints.compactMap { (controlPoints) -> Void in
            guard let point = controlPoints.first else { return }
            
            if controlPoints.count > 1 {
                let controlPoint1 = controlPoints[1]
                let controlPoint2 = controlPoints[2]
                bezierPath.addCurve(to: point, controlPoint1: controlPoint1, controlPoint2: controlPoint2)
            } else {
                bezierPath.move(to: point)
            }
        }
        
        bezierPath.close()
        bezierPath.usesEvenOddFillRule = true
        
        return bezierPath
    }
    
    class func roundedPath(rect: CGRect, radius: CGFloat) -> UIBezierPath {
        return UIBezierPath(roundedRect: rect, byRoundingCorners: .allCorners, cornerRadii: CGSize(width: radius, height: radius))
    }

    //calculate absolute number to related number
    
    
    private class func calculateNewPrimaryPoints(for newSize: CGSize, oldSize: CGSize, allControlPoints: [[CGPoint]]) -> [[CGPoint]] {
        // this size and points have been taken from figma and paintCode
        
        let newControlPoints: [[CGPoint]] = allControlPoints.compactMap { (pointsArr) -> [CGPoint] in
            return pointsArr.compactMap { (point) -> CGPoint in
                let newY = point.y.calculateDirectValue(oldSize.height, newSize.height)
                
                let isDirectCalculating = point.x < oldSize.width / 2
                let newX: CGFloat
                if isDirectCalculating {
                    newX = point.x.calculateDirectValue(oldSize.width, newSize.width)
                } else {
                    newX = point.x.calculateInDirectValue(oldSize.width, newSize.width)
                }
                return CGPoint(x: newX, y: newY)
            }
        }
        
        return newControlPoints
    }
}


extension CGFloat {
    //calculate left side points
    fileprivate func calculateDirectValue(_ oldMaxNumber: CGFloat, _ newMaxNumber: CGFloat) -> CGFloat {
        return newMaxNumber * self / oldMaxNumber
    }
    
    //calculate right side points
    fileprivate func calculateInDirectValue(_ oldMaxNumber: CGFloat, _ newMaxNumber: CGFloat) -> CGFloat {
        let indirectNumber    = oldMaxNumber - self
        let indirectNewNumber = indirectNumber.calculateDirectValue(oldMaxNumber, newMaxNumber)
        return newMaxNumber - indirectNewNumber
    }
}
