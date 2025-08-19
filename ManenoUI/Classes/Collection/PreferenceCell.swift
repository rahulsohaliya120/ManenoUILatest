//
//  PreferenceCell.swift
//  ManenoUI
//
//  Created by Kristina Afanasieva on 20.09.2022.
//

import UIKit

public class PreferenceCell: UICollectionViewCell {
    
    @IBOutlet weak var textLabel: UILabel!
    
    var isPhone = UIDevice.current.userInterfaceIdiom == .phone
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        var cellRadius: CGFloat {
            return self == .device(iphone: true) ? 12.0 : 28.0
        }
        
        var titleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.subheading5.font : ManenoTextStyle.paragraphBold1.font
        }
    }
    
    
    public override func awakeFromNib() {
        super.awakeFromNib()
        setupSubviews()
    }
    
    public func setup(_ item: String?) {
        setupUI()
        textLabel.text = item
        setupSubviews()
    }
    
    private func setupUI() {
        textLabel.font = Constants.device(iphone: isPhone).titleFont
        textLabel.textColor = .v2_manenoTextPrimary
    }
    
    private func setupSubviews() {
        contentView.layer.cornerRadius = Constants.device(iphone: isPhone).cellRadius
    }
}
