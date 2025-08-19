//
//  ResultQuizViewCell.swift
//  ManenoUI
//
//  Created by Evgeniya on 08.09.2021.
//

import UIKit

public class ResultQuizViewCell: UICollectionViewCell {
    private let bgView         = UIView()
    private let badgeImageView = UIImageView()
    private let countLabel     = UILabel()
    private let textLabel      = UILabel()
    private let stackView      = UIStackView()
    private var dashedLayer: CALayer?
    
    var isPhone = UIDevice.current.userInterfaceIdiom == .phone
    
    public enum Constants: Equatable {
        case device(iphone: Bool)
        
        var countFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.heading6.font : ManenoTextStyle.heading4.font
        }
        
        var subitleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraphBold7.font : ManenoTextStyle.paragraphBold3.font
        }
        static let cornerRadius: CGFloat = 16.0
        static let cellHeight: CGFloat = {
            return 42//countFont.lineHeight + 4 * 2
        }()
        static let cellWidth: CGFloat = {
            return cellHeight * 5.5
        }()
        
        var badgeWidth: CGFloat {
            return self == .device(iphone: true) ? 18.0 : 32.0
        }
        
        var stackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? -5 : -20
        }
    }
    
    public enum Style {
        case accepted
        case disabled
    }
    
    var is4Inches = UIDevice.IS_4_INCHES()
    
    var style: Style = .disabled {
        didSet {
            updateState()
        }
    }
    
    public var text: String? {
        set { textLabel.text = newValue }
        get { textLabel.text }
    }
    
    public var count: String? {
        set { countLabel.text = newValue }
        get { countLabel.text }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    init() {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    private func setupUI() {
        addSubview(bgView)
        
        bgView.translatesAutoresizingMaskIntoConstraints = false
        bgView.pinToSuperview(with: UIEdgeInsets(top: Constants.cornerRadius/2, left: 0,
                                                 bottom: 0, right: 0))
        
        addSubview(badgeImageView)
        badgeImageView.translatesAutoresizingMaskIntoConstraints = false
        
        badgeImageView.layer.cornerRadius = Constants.device(iphone: isPhone).badgeWidth / 2
        badgeImageView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).badgeWidth).isActive = true
        badgeImageView.widthAnchor.constraint(equalTo: badgeImageView.heightAnchor).isActive = true
        badgeImageView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        badgeImageView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        
        stackView.distribution = .fill
        stackView.axis         = .vertical
        stackView.alignment    = .center
        stackView.spacing      = Constants.device(iphone: isPhone).stackViewSpacing
        
        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        stackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        stackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        
        countLabel.font =  is4Inches ? ManenoTextStyle.subheading2.font : Constants.device(iphone: isPhone).countFont
        countLabel.textColor = .v2_manenoTextPrimary
        stackView.addArrangedSubview(countLabel)
        
        textLabel.font =  is4Inches ? ManenoTextStyle.paragraphBold8.font : Constants.device(iphone: isPhone).subitleFont
        textLabel.textColor = .v2_manenoTextPrimary
        stackView.addArrangedSubview(textLabel)
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        dashedLayer?.frame = bgView.bounds
    }
    
    private func updateState() {
        switch style {
        case .accepted:
            badgeImageView.image = UIImage.Colored.manenoCheckOn
            setupDashedLayer(isDashed: false)
            
        case .disabled:
            badgeImageView.image = UIImage.Colored.manenoCloseRed
            setupDashedLayer(isDashed: true)
        }
    }
    
    private func setupDashedLayer(isDashed: Bool) {
        dashedLayer?.frame = bgView.bounds
        let lineDashPattern: [NSNumber]? = isDashed ? [5.5, 5.5] : nil
        if let dashedLayer = dashedLayer as? CAShapeLayer {
            dashedLayer.lineDashPattern = lineDashPattern
            return
        }
        let dashedLayerBounds = CGRect(origin: .zero, size: CGSize(width: bounds.width,
                                                                   height: bounds.height - Constants.cornerRadius/2))
        let dashedLayer = CAShapeLayer()
        dashedLayer.strokeColor = UIColor.v2_manenoSail.cgColor
        dashedLayer.lineDashPattern = lineDashPattern
        dashedLayer.frame = dashedLayerBounds
        dashedLayer.fillColor = UIColor.white.cgColor
        dashedLayer.lineWidth = 3
        dashedLayer.path = UIBezierPath(roundedRect: dashedLayerBounds,
                                        byRoundingCorners: .allCorners,
                                        cornerRadii: CGSize(width: Constants.cornerRadius,
                                                            height: Constants.cornerRadius)).cgPath
        bgView.layer.insertSublayer(dashedLayer, at: 0)
        self.dashedLayer = dashedLayer
    }
}
