//
//  FakeCellData.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 05.09.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import UIKit

enum FakeCellData {
    static let authors   = ["Alisson Moore", "Sarah McCarrie", "Johnathan Swift", "Homer", "Bob Charlton"]
    static let bookNames = ["Surprising", "My darkness weakend", "The Gulliver", "The Odyssey", "Bob the artist"]
    static let bookURLs = ["https://marketplace.canva.com/EADao_WlUts/1/0/251w/canva-red-yellow-blue-monster-illustration-children%27s-storybook-fantasy-kindle-cover-QlrR2V6t-1M.jpg",
                           "https://imagesvc.meredithcorp.io/v3/mm/image?url=https%3A%2F%2Fstatic.onecms.io%2Fwp-content%2Fuploads%2Fsites%2F6%2F2015%2F04%2Fsorcerers-stone_0.jpg",
                           "https://marketplace.canva.com/EADaoyWt4NM/1/0/251w/canva-man-with-elephant-children%27s-book-cover-BACu8yAVBWI.jpg",
                           "https://i.pinimg.com/originals/f2/39/0f/f2390f4e71bb934a9005786190634405.jpg",
                           "https://bookcover4u.com/pro/Children-book-cover-design-P1477806791CHB-Under-the-ocean-ocean-kids-book-cover-design-creatspace-kindleunder-the-ocean.jpg",
                           "https://encrypted-tbn0.gstatic.com/images?q=tbn%3AANd9GcTzGojw8I8Xum9kR3iSXFv5dU7bdUa_e68DAw&usqp=CAU",
                           "https://d1csarkz8obe9u.cloudfront.net/posterpreviews/book-cover-design-for-children-s-book-flyer-template-de3994c2e8ee0bd3b9f7ffdda08b08ed_screen.jpg?ts=1561521995",
                           "https://d1csarkz8obe9u.cloudfront.net/posterpreviews/story-book-cover-design-template-b0ede8edd61b90145a0a9dc6b8e3ae6c_screen.jpg?ts=1561398437"]
    
    static func randomURL() -> String {
        let index = Int.random(in: 0..<bookURLs.count)
        return bookURLs[index]
    }
    
    static func randomAuthor() -> String {
        let index = Int.random(in: 0..<authors.count)
        return authors[index]
    }
    
    static func randomBookName() -> String {
        let index = Int.random(in: 0..<bookNames.count)
        return bookNames[index]
    }
    
    static func randomProgress() -> CGFloat {
        return CGFloat.random(in: 0.1...1)
    }
    
    static func randomIsAudioEnabled() -> Bool {
        return Bool.random()
    }
}
