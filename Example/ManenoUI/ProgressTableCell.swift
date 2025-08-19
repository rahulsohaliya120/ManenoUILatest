//
//  ProgressTableCell.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 11.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//
import UIKit
import ManenoUI
import AsyncDisplayKit

class ProgressTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { ProgressTableCell.self }
    let style: ManenoProgressView.Style
    
    init(style: ManenoProgressView.Style) {
        self.style = style
    }
}

class ProgressTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet fileprivate weak var bgView: UIView!
    fileprivate let progressView = ManenoProgressView(frame: CGRect(origin: .zero, size: CGSize(width: 10.0, height: 300.0)))
    fileprivate let destinationImageView = UIImageView(image: UIImage(named: "close"))
    
    private let closeImageHeight: CGFloat = 20.0
    
    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        bgView.addSubview(progressView)
        progressView.pinToSuperview(with: 10.0, topInset: 5.0)
        progressView.delegate = self
        progressView.progress = 0.5
        progressView.isTouchable = true
        
        destinationImageView.isHidden = true
        contentView.addSubview(destinationImageView)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        destinationImageView.isHidden = true
    }
    private func setup() {
        guard let vm = viewModel as? ProgressTableCellVM else { return }
        progressView.style = vm.style
    }
}

extension ProgressTableCell: ProgressProtocol {
    func touchBegan(sender: UIView, event: UIEvent?) {
        guard sender == progressView else { return }
        guard let touch = event?.allTouches?.first else { return }
        let location = touch.location(in: bgView)
        destinationImageView.frame = CGRect(origin: .zero, size: CGSize(width: closeImageHeight, height: closeImageHeight))
        destinationImageView.center = CGPoint(x: location.x, y: bgView.frame.origin.y - closeImageHeight / 2)
        destinationImageView.isHidden = false
    }
    
    func touchChanged(sender: UIView, event: UIEvent?) {
        guard sender == progressView else { return }
        guard let touch = event?.allTouches?.first else { return }
        let location = touch.location(in: bgView)
        destinationImageView.frame = CGRect(origin: .zero, size: CGSize(width: closeImageHeight, height: closeImageHeight))
        destinationImageView.center = CGPoint(x: location.x, y: bgView.frame.origin.y - closeImageHeight / 2)
        destinationImageView.isHidden = false
    }
    
    func touchEnd(sender: UIView, event: UIEvent?) {
        guard sender == progressView else { return }
        destinationImageView.isHidden = true
    }
}
