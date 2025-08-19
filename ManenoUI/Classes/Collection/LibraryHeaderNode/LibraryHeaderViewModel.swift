//
//  LibraryHeaderViewModel.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 31.03.2023.
//

import Foundation
import UIKit

public class LibraryHeaderViewModel: NSObject {
    let isIphone: Bool
    let cloudImage: UIImage
    var badgeTitle: String
    var bookTitle: String
    var bookAuthor: String?
    var bookThumnailLink: String
    var buttonTitle: String
    var currentPage: Int? {
        guard let percentComplete = percentComplete else { return nil }
        guard let totalPages = totalPages else { return nil }
        guard percentComplete > 0 else { return 0 }
        let current: CGFloat = CGFloat(percentComplete) / 100.0 * CGFloat(totalPages)
        return Int(current)
    }
    var totalPages: Int?
    var percentComplete: Int?
    var averageRating: Double?
    var dimensionHeight: Int?
    var dimensionWidth: Int?

    var isLoading: Bool = false {
        didSet {
            guard oldValue != isLoading else { return }
            onLoadingStateUpdate?(isLoading)
        }
    }
    public var collapsed = false {
        didSet {
            guard oldValue != collapsed else { return }
            onDidChangeState?()
        }
    }
    var onLoadingStateUpdate: ((Bool) -> Void)?
    public var onDidUpdate: (() -> Void)?
    public var onDidChangeState: (() -> Void)?
    let pagesSuffix: String

    public init(
        isIphone: Bool,
        bookTitle: String,
        badgeTitle: String,
        bookAuthor: String?,
        bookThumnailLink: String,
        buttonTitle: String,
        totalPages: Int?,
        percentComplete: Int?,
        averageRating: Double?,
        pagesSuffix: String,
        cloudImage: UIImage
    ) {
        self.isIphone = isIphone
        self.bookTitle = bookTitle
        self.badgeTitle = badgeTitle
        self.bookAuthor = bookAuthor
        self.bookThumnailLink = bookThumnailLink
        self.buttonTitle = buttonTitle
        self.totalPages = totalPages
        self.percentComplete = percentComplete
        self.averageRating = averageRating
        self.pagesSuffix = pagesSuffix
        self.cloudImage = cloudImage
        super.init()
    }

    public init(
        isIphone: Bool,
        cloudImage: UIImage,
        pagesSuffix: String
    ) {
        self.isIphone = isIphone
        self.cloudImage = cloudImage
        self.bookTitle = ""
        self.bookAuthor = nil
        self.bookThumnailLink = ""
        self.buttonTitle = ""
        self.badgeTitle = ""
        self.totalPages = nil
        self.percentComplete = nil
        self.averageRating = 0
        self.pagesSuffix = pagesSuffix
        super.init()
    }

    public func update(
        badgeTitle: String,
        bookTitle: String,
        bookAuthor: String?,
        bookThumnailLink: String,
        buttonTitle: String,
        totalPages: Int?,
        percentComplete: Int?,
        averageRating: Double?,
        dimensionHeight: Int?,
        dimensionWidth: Int?
    ) {
        self.bookTitle = bookTitle
        self.bookAuthor = bookAuthor
        self.bookThumnailLink = bookThumnailLink
        self.buttonTitle = buttonTitle
        self.totalPages = totalPages
        self.percentComplete = percentComplete
        self.averageRating = averageRating
        self.badgeTitle = badgeTitle
        self.dimensionWidth = dimensionWidth
        self.dimensionHeight = dimensionHeight
        onDidUpdate?()
    }
}
