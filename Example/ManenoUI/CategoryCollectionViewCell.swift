//
//  CategoryCollectionViewCell.swift
//  ManenoUI_Example
//
//  Created by Yura Zabolotin on 07.12.2022.
//  Copyright © 2022 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI

class CategoryCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var curvedBackground: CurvedView!
    @IBOutlet weak var checkmarkImageView: UIImageView!
    @IBOutlet weak var backgroundImageView: UIImageView!
    @IBOutlet weak var itemLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        setup()
    }

    func setup() {
        itemLabel.textColor = .v2_manenoTextPrimary
        itemLabel.font = ManenoTextStyle.button2.font
        checkmarkImageView.image = UIImage.Colored.manenoCheckOn
        backgroundImageView.contentMode = .scaleAspectFill
        updateContentView(selected: false)
        clipsToBounds = false
        curvedBackground.setup(maskType: .categories3)
    }

    func setupCell(with text: String, imageURL: URL) {
        itemLabel.text = text
    }

    func setupCell(with text: String, image: UIImage) {
        itemLabel.text = text
        backgroundImageView.image = image
    }

    override var isSelected: Bool {
        didSet {
            updateContentView(selected: isSelected)
        }
    }

    func updateContentView(selected: Bool) {
        checkmarkImageView.isHidden = !selected
    }
}
