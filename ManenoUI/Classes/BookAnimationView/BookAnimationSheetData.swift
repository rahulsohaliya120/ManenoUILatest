//
//  BookAnimationSheetData.swift
//  ManenoUI
//
//  Created by Evgeniya on 17.09.2020.
//

import Foundation
import UIKit

public struct BookAnimationSheetData: Equatable {
    public enum ImageAlign {
        case center
        case fullScreen
    }
    
    //left sheet side
    let leftImage: UIImage?
    let leftColor: UIColor?
    let leftImageInsets: UIEdgeInsets?
    let leftImageAlign: ImageAlign
    
    //right sheet side
    let rightImage: UIImage?
    let rigthColor: UIColor?
    let rightImageInsets: UIEdgeInsets?
    let rightImageAlign: ImageAlign
    
    let contentInsets: UIEdgeInsets
    
    public init(leftColor: UIColor, rightColor: UIColor, contentInsets: UIEdgeInsets = .zero) {
        self.leftImage  = nil
        self.leftColor  = leftColor
        self.leftImageAlign = .fullScreen
        self.leftImageInsets = .zero
        
        self.rightImage = nil
        self.rigthColor = rightColor
        self.rightImageAlign = .fullScreen
        self.rightImageInsets = .zero
        
        self.contentInsets = contentInsets
    }
    
    public init(leftImage: UIImage?, leftColor: UIColor?, leftImageAlign: ImageAlign,
                rightImage: UIImage?, rigthColor: UIColor?, righImageAlign: ImageAlign,
                contentInsets: UIEdgeInsets = .zero) {
        self.leftImage  = leftImage
        self.leftColor  = leftColor
        self.leftImageInsets = nil
        self.leftImageAlign = leftImageAlign
        
        self.rightImage = rightImage
        self.rigthColor = rigthColor
        self.rightImageInsets = nil
        self.rightImageAlign = righImageAlign
        
        self.contentInsets = contentInsets
    }
    
    public init(leftImage: UIImage?, leftColor: UIColor?, leftImageInsets: UIEdgeInsets,
                rightImage: UIImage?, rigthColor: UIColor?, rightImageInsets: UIEdgeInsets,
                contentInsets: UIEdgeInsets = .zero) {
        self.leftImage  = leftImage
        self.leftColor  = leftColor
        self.leftImageInsets = leftImageInsets
        self.leftImageAlign = .fullScreen

        self.rightImage = rightImage
        self.rigthColor = rigthColor
        self.rightImageInsets = rightImageInsets
        self.rightImageAlign = .fullScreen
        
        self.contentInsets = contentInsets
    }
}
