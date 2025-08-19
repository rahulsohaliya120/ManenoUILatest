//
//  CoinCountView.swift
//  ManenoUI
//
//  Created by Kristina Afanasieva on 13.07.2022.
//

import Foundation
import UIKit

public class CoinCountView: UIView {
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var coinCountLabel: UILabel!
    @IBOutlet weak var coinCountView: RoundedView!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initialSetup()
    }
    
    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        initialSetup()
    }

    private func initialSetup() {
        let bundle = Bundle(for: CoinCountView.self)
        guard let xibView = bundle.loadNibNamed("CoinCountView", owner: self, options: nil)?[0] as? UIView else { return }
        xibView.frame = bounds
        xibView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(xibView)
        backgroundColor = UIColor.clear
    }
    
    
    public func setup(coins: Int, isPhone: Bool) {
        coinCountView.layer.borderColor = UIColor.v2_manenoVioletDark.cgColor
        coinCountView.layer.borderWidth = 1.0
        imageView.image = UIImage.Colored.manenoMoney
        coinCountLabel.text = "\(coins)"
        coinCountLabel.font = isPhone ? ManenoTextStyle.paragraphBold1.font : ManenoTextStyle.subheading3.font
    }
}
