//
//  CoinsNavigationBarView.swift
//  ManenoUI
//
//  Created by Evgeniya on 27.04.2022.
//

import UIKit

public enum CoinsNavigationBarStyle {
    case onlyCoins
    case diamondsAndCoins
}

public class CoinsNavigationBarView: UIView {
    private let coinsStack    = UIStackView()
    private let diamondsStack = UIStackView()
    private let contentStack  = UIStackView()

    private let coinsLabel  = UILabel()
    private let diamondsLabel = UILabel()
    
    private let button = UIButton()
    
    public var coinsFont: UIFont {
        set { coinsLabel.font = newValue }
        get { coinsLabel.font }
    }
    
    public var coinsTextColor: UIColor {
        set { coinsLabel.textColor  = newValue }
        get { coinsLabel.textColor  }
    }
    
    public var diamondsFont: UIFont {
        set { diamondsLabel.font = newValue }
        get { diamondsLabel.font }
    }
    
    public var diamondsTextColor: UIColor {
        set { diamondsLabel.textColor  = newValue }
        get { diamondsLabel.textColor  }
    }
    
    private enum Constants {
        static let contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        static let imageHeight       : CGFloat = ManenoUI.isIphone ? 14.0 : 33.0
        static let contentSpacing    : CGFloat = ManenoUI.isIphone ? 8.0 : 20.0
        static let textSpacing       : CGFloat = ManenoUI.isIphone ? 2.0 : 8.0
    }
    
    public var coins: String? {
        set { coinsLabel.text = newValue }
        get { coinsLabel.text }
    }
    
    public var diamonds: String? {
        set { diamondsLabel.text = newValue }
        get { diamondsLabel.text }
    }
    
    public override var intrinsicContentSize: CGSize {
        get {
            let coinsWidth = coinsLabel.calculateSizeNotAttributed().width
            let diamondsWidth = diamondsLabel.calculateSizeNotAttributed().width
            let viewWidth = Constants.contentInset.left + coinsWidth + Constants.contentSpacing + diamondsWidth + Constants.contentInset.right + Constants.textSpacing * 2
            return CGSize(width: viewWidth, height: Constants.imageHeight)
        }
    }
    public init(style: CoinsNavigationBarStyle = .diamondsAndCoins) {
        super.init(frame: CGRect(origin: .zero, size: CGSize(width: 150, height: 40)))
        switch style {
        case .onlyCoins:
            setupCoinsStackView()
        case .diamondsAndCoins:
            setupCoinsStackView()
            setupDiamondStackView()
        }
        setupStackView()
        addContent(with: style)
        setupButton()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupDiamondStackView() {
        let img = UIImage.Colored.manenoDiamond
        let diamondImageView = UIImageView(image: img)
        if ManenoUI.isIphone {
            diamondImageView.translatesAutoresizingMaskIntoConstraints = false
            diamondImageView.widthAnchor.constraint(equalToConstant: 14.0).isActive = true
        }
        diamondImageView.contentMode = .scaleAspectFit
        
        diamondsLabel.font = ManenoTextStyle.subheading1.font
        diamondsLabel.textColor = .white
        
        diamondsStack.spacing = Constants.textSpacing
        
        diamondsStack.addArrangedSubview(diamondImageView)
        diamondsStack.addArrangedSubview(diamondsLabel)
    }
    
    private func setupCoinsStackView() {
        let coinImageView = UIImageView(image: .Colored.manenoMoney)
        
        if ManenoUI.isIphone {
            coinImageView.translatesAutoresizingMaskIntoConstraints = false
            coinImageView.widthAnchor.constraint(equalToConstant: 14.0).isActive = true
        }
        
        coinImageView.contentMode = .scaleAspectFit
        coinsStack.addArrangedSubview(coinImageView)
        
        coinsLabel.font = ManenoTextStyle.subheading1.font
        coinsLabel.textColor = .white
        
        coinsStack.spacing = Constants.textSpacing
        coinsStack.addArrangedSubview(coinsLabel)
    }

    private func setupStackView() {
        contentStack.spacing = Constants.contentSpacing
        addSubview(contentStack)
        contentStack.pinToSuperview(with: Constants.contentInset)
    }
    
    private func addContent(with style: CoinsNavigationBarStyle) {
        switch style {
        case .onlyCoins:
            contentStack.addArrangedSubview(coinsStack)
        case .diamondsAndCoins:
            contentStack.addArrangedSubview(coinsStack)
            contentStack.addArrangedSubview(diamondsStack)
        }
    }

    private func setupButton() {
        button.setTitle(nil, for: .normal)
        addSubview(button)
        button.pinToSuperview()
    }
    
    public func addTarget(_ target: AnyObject?, action: Selector) {
        button.addTarget(target, action: action, for: .touchUpInside)
    }
}
