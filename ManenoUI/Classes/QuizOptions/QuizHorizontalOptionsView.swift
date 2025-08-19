//
//  QuizHorizontalOptionsView.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 30.10.2023.
//

import Foundation
import UIKit

public class QuizHorizontalOptionsView: QuizOptionsView {
    var itemsInRow: Int?
    public override var numberOfOptionsInRow: Int {
        get {
            return itemsInRow ?? delegate?.numberOfItems(for: self) ?? 2
        }
        set {}
    }

    public override var intrinsicContentSize: CGSize {
        let optionSize = QuizOptionView.Constants.device(iphone: isPhone).size
        let width = optionSize.width * CGFloat(numberOfOptionsInRow) + (CGFloat(numberOfOptionsInRow) * Constants.device(iphone: isPhone).horizontalSpacing)


        let height = customRowHeight * CGFloat(numberOfRows) + (CGFloat(numberOfRows) * Constants.device(iphone: isPhone).verticalSpacing)
        return CGSize(width: width, height: height)
    }

    public init(isPhone: Bool, itemsInRow: Int? = nil) {
        self.itemsInRow = itemsInRow
        super.init(isPhone: isPhone)
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    // we don't need labels
    public override func setupLabels() {}
}
