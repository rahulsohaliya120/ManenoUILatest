//
//  UIImageView.swift
//  ManenoUI
//
//  Created by Evgeniya on 20.09.2020.
//

import UIKit

extension UIImageView {
    //insets is related value 
    func mergeImage(bottomImage: UIImage?, topImage: UIImage, topInsets: UIEdgeInsets) {
        let bottomBounds: CGRect
        if let img = bottomImage {
            bottomBounds = CGRect(origin: .zero, size: img.size)
        } else {
            bottomBounds = bounds
        }
        
        let imgWidth  = bottomBounds.width - topInsets.left * bottomBounds.width - topInsets.right * bottomBounds.width
        let imgHeight = bottomBounds.height - topInsets.top * bottomBounds.height - topInsets.bottom * bottomBounds.height
        let aboveFrame = CGRect(x: topInsets.left * bottomBounds.width, y: topInsets.top * bottomBounds.height, width: imgWidth, height: imgHeight)
        let image = bottomImage?.mergeImage(topImage: topImage, initialFrame: bottomBounds, topImageFrame: aboveFrame)
        self.image = image 
    }    
}
