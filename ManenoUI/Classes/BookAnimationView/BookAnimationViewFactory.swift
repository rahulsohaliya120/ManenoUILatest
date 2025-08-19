//
//  BookAnimationViewFactory.swift
//  ManenoUI
//
//  Created by Evgeniya on 26.09.2020.
//

import Foundation
import UIKit

public class BookAnimationViewFactory {
    public static let bookAspectRatio: CGFloat = 0.82

    public class func launchOpenBookAnimationView(bookWidth: CGFloat, coverImage: UIImage?,
                                           leftImage: UIImage?, rightImage: UIImage?) -> BookAnimationView {
        let bookHeight = bookAspectRatio * bookWidth
        let bookView = BookAnimationView(frame: CGRect(x: 0, y: 0, width: bookWidth, height: bookHeight),
                                     numberOfSheets: 4,
                                     coverImage: coverImage,
                                     coverBgColor: #colorLiteral(red: 0.9529411793, green: 0.6862745285, blue: 0.1333333403, alpha: 1),
                                     leftImage: leftImage,
                                     rightImage: rightImage,
                                     initialState: .close)
        bookView.animationPoints = [0, 0.05, 0.2, 0.4,
                                    0.6, 0.8, 0.85, 0.9]
        bookView.rotationPoints = [0, 0.2, 0.3, 0.42,
                                   0.6, 0.4, 0.2, 0]
        return bookView
    }
}
