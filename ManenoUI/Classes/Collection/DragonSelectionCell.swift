//
//  DragonSelectionCell.swift
//  ManenoUI
//
//  Created by Denis Ryzhkov on 16.08.2022.
//

import UIKit

class DragonSelectionCell: UICollectionViewCell {

    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var imageContainerBorderWidth: CGFloat {
            return self == .device(iphone: true) ? 1 : 3
        }
        
        var levelLabelBorderWidth: CGFloat {
            return self == .device(iphone: true) ? 1 : 2
        }
        
        var levelLabelFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraphBold5.font : ManenoTextStyle.paragraphBold1.font
        }
        
        var starFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraphBold8.font : ManenoTextStyle.subheading3.font
        }
    }
    
    // MARK: - Outlets
    @IBOutlet weak var dragonImageViewContainer: UIView!
    @IBOutlet weak var dragonImageView: UIImageView!
    @IBOutlet weak var progressBorderView: UIView!
    @IBOutlet weak var levelLabel: UILabel!
    
    @IBOutlet weak var progressContainerView: UIView!
    var progressForegroundContainerView: UIView = RoundedView()
    var progressBackgroundView: ManenoRadientGradientView!
    var progressForegroundView: ManenoRadientGradientView!
    
    @IBOutlet weak var progressBackgroundViewTopConstraint: NSLayoutConstraint!
    @IBOutlet weak var progressBackgroundViewBottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var progressBackgroundViewLeadingConstraint: NSLayoutConstraint!
    @IBOutlet weak var progressBackgroundViewTrailingConstraint: NSLayoutConstraint!
    
    // MARK: - Properties
    
    // MARK: - Lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
        setupStaticUI()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        progressBackgroundView?.removeFromSuperview()
        //TODO: Setup placeholder for image
    }
    
    // MARK: - Public
    public func setup(levelText: String?, levelProgress: Double?, imageURL: String?, imageName: String? = nil, isIphone: Bool) {
        levelLabel.text = levelText
        setupUI(isIphone: isIphone)
        setupProgressViews(levelProgress: levelProgress)
        if let imageURL = imageURL {
            loadImage(imageURL)
        } else if let imageName = imageName {
            dragonImageView.image = UIImage(named: imageName)
        }
    }

    // MARK: - Configuration
    private func setupStaticUI() {
        dragonImageViewContainer.layer.borderColor = UIColor.v2_manenoBlue2.cgColor
        progressBorderView.layer.borderColor = UIColor.white.cgColor
        
        progressBackgroundView = ManenoRadientGradientView(colors: UIColor.v2_manenoBlueColors)
        
        //progressForegroundView
        progressForegroundView = ManenoRadientGradientView(colors: UIColor.v2_manenoOrangeColors)
        progressForegroundView.translatesAutoresizingMaskIntoConstraints = false
        progressForegroundContainerView.addSubview(progressForegroundView)
        NSLayoutConstraint.activate([
            progressForegroundView.topAnchor.constraint(equalTo: progressForegroundContainerView.topAnchor),
            progressForegroundView.bottomAnchor.constraint(equalTo: progressForegroundContainerView.bottomAnchor),
            progressForegroundView.leadingAnchor.constraint(equalTo: progressForegroundContainerView.leadingAnchor),
            progressForegroundView.trailingAnchor.constraint(equalTo: progressForegroundContainerView.trailingAnchor)
        ])
    }
    
    private func setupUI(isIphone: Bool) {
        let constantsDevice = Constants.device(iphone: isIphone)
        
        dragonImageViewContainer.layer.borderWidth = constantsDevice.imageContainerBorderWidth
        progressBorderView.layer.borderWidth = constantsDevice.levelLabelBorderWidth
        levelLabel.font = constantsDevice.levelLabelFont
        
        progressBackgroundViewTopConstraint.constant = constantsDevice.levelLabelBorderWidth
        progressBackgroundViewBottomConstraint.constant = constantsDevice.levelLabelBorderWidth
        progressBackgroundViewLeadingConstraint.constant = constantsDevice.levelLabelBorderWidth
        progressBackgroundViewTrailingConstraint.constant = constantsDevice.levelLabelBorderWidth
    }
    
    private func setupProgressViews(levelProgress: Double?) {
        guard let levelProgress = levelProgress else {
            progressBorderView.isHidden = true
            return
        }
        
        progressBorderView.isHidden = false
        
        //progressBackgroundView
        progressBackgroundView.translatesAutoresizingMaskIntoConstraints = false
        progressContainerView.addSubview(progressBackgroundView)
        
        NSLayoutConstraint.activate([
            progressBackgroundView.topAnchor.constraint(equalTo: progressContainerView.topAnchor),
            progressBackgroundView.bottomAnchor.constraint(equalTo: progressContainerView.bottomAnchor),
            progressBackgroundView.leadingAnchor.constraint(equalTo: progressContainerView.leadingAnchor),
            progressBackgroundView.trailingAnchor.constraint(equalTo: progressContainerView.trailingAnchor)
        ])
        
        //progressForegroundView
        progressForegroundContainerView.translatesAutoresizingMaskIntoConstraints = false
        progressContainerView.addSubview(progressForegroundContainerView)
        
        NSLayoutConstraint.activate([
            progressForegroundContainerView.topAnchor.constraint(equalTo: progressContainerView.topAnchor),
            progressForegroundContainerView.bottomAnchor.constraint(equalTo: progressContainerView.bottomAnchor),
            progressForegroundContainerView.leadingAnchor.constraint(equalTo: progressContainerView.leadingAnchor),
            progressForegroundContainerView.widthAnchor.constraint(equalTo: progressContainerView.widthAnchor, multiplier: levelProgress)
        ])
    }
    
    private func loadImage(_ imageURL: String) {
        ImageService.image(from: imageURL) { image in
            guard let image = image else { return }
            
            DispatchQueue.main.async { [weak self] in
                self?.dragonImageView.image = image
            }
        }
    }
}
