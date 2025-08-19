//
//  SliderTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 11.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI
import AsyncDisplayKit

class SliderTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { SliderTableCell.self }
}

class SliderTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet fileprivate weak var bgView: UIView!
    fileprivate let slider = ManenoSlider(frame: CGRect(origin: .zero, size: CGSize(width: 10.0, height: 300.0)))
    fileprivate let destinationImageView = UIImageView(image: UIImage(named: "close"))
    var viewModel: BaseTableCellViewModel?

    private let closeImageHeight: CGFloat = 20.0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        bgView.addSubview(slider)
        slider.pinToSuperview(with: 10.0, topInset: 5.0)
        slider.delegate = self
        slider.value = 0.5
        
        destinationImageView.isHidden = true
        contentView.addSubview(destinationImageView)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        destinationImageView.isHidden = true
    }
}

extension SliderTableCell: ProgressProtocol {
    func touchBegan(sender: UIView, event: UIEvent?) {
        guard sender == slider else { return }
        guard let touch = event?.allTouches?.first else { return }
        let location = touch.location(in: bgView)
        destinationImageView.frame = CGRect(origin: .zero, size: CGSize(width: closeImageHeight, height: closeImageHeight))
        destinationImageView.center = CGPoint(x: location.x, y: bgView.frame.origin.y - closeImageHeight / 2)
        destinationImageView.isHidden = false
    }
    
    func touchChanged(sender: UIView, event: UIEvent?) {
        guard sender == slider else { return }
        guard let touch = event?.allTouches?.first else { return }
        let location = touch.location(in: bgView)
        destinationImageView.frame = CGRect(origin: .zero, size: CGSize(width: closeImageHeight, height: closeImageHeight))
        destinationImageView.center = CGPoint(x: location.x, y: bgView.frame.origin.y - closeImageHeight / 2)
        destinationImageView.isHidden = false
    }
    
    func touchEnd(sender: UIView, event: UIEvent?) {
        guard sender == slider else { return }
        destinationImageView.isHidden = true
    }
}
