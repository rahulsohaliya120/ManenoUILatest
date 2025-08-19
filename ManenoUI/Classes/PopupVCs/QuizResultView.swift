//
//  QuizResultView.swift
//  ManenoUI
//
//  Created by Kristina Afanasieva on 13.07.2022.
//

import UIKit

public class QuizResultViewViewModel: NSObject {
    let quizName: String
    let coinsTitle: String
    let coinsReward: Int
    let results: PopupResultQuizViewModel
    
    @objc public init(quizName: String,
                      coinsTitle: String,
                      coinsReward: Int,
                      results: PopupResultQuizViewModel) {
        self.quizName = quizName
        self.coinsTitle = coinsTitle
        self.coinsReward = coinsReward
        self.results = results
        super.init()
    }
}

public class QuizResultView: UIView {
    
    var isPhone = false
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var mainStackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 20.0
        }
        
        var coinsStackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 5.0
        }
        
        var contentStackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 12.0 : 24.0
        }
        
        var titleStyle: ManenoTextStyle {
            return self == .device(iphone: true) ? ManenoTextStyle.heading6: ManenoTextStyle.heading4
        }
        
        var quizGameResultViewHeight: CGFloat {
            return self == .device(iphone: true) ? 44.0 : 64.0
        }
        var contentSize: CGSize {
            return self == .device(iphone: true) ? CGSize(width: 300, height: 250) : CGSize(width: 420, height: 400)
        }
    }
    private var model: QuizResultViewViewModel?
    private let contentStackView = UIStackView()
    private let coinsStackView = UIStackView()
    private let resultsStackView = UIStackView()
    private let coinsTitleLabel = UILabel()
    private let coinsTitleStackView = UIStackView()
    private let countView = CoinCountView(frame: .zero)
    private lazy var optionsResultView = PopupResultQuizView(isPhone: isPhone, model: model?.results)
    lazy var quizGameResultView = QuizGameResultView(frame: .zero, isPhone: isPhone)
    
    var is4Inches: Bool = UIDevice.IS_4_INCHES()
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public var coins: Int? {
        didSet {
            countView.setup(coins: coins ?? 0, isPhone: isPhone)
            quizGameResultView.coins = coins ?? 0
        }
    }
    
    public init(isPhone: Bool, model: QuizResultViewViewModel) {
        self.isPhone = isPhone
        self.model = model
        super.init(frame: .zero)
        setupUI()
    }
    
    public override var intrinsicContentSize: CGSize {
        return Constants.device(iphone: isPhone).contentSize
    }
    
    private func setupUI() {
        self.coins = model?.coinsReward
        quizGameResultView.text = model?.quizName
        coinsTitleLabel.text = model?.coinsTitle
        setupStacks()
        coinsTitleLabel.textColor = .v2_manenoTextPrimary
        coinsTitleLabel.font = is4Inches ? ManenoTextStyle.subheading2.font : Constants.device(iphone: isPhone).titleStyle.font
        
        coinsTitleStackView.addArrangedSubview(coinsTitleLabel)
        coinsTitleStackView.addArrangedSubview(countView)
        resultsStackView.addArrangedSubview(optionsResultView)
        
        coinsStackView.addArrangedSubview(coinsTitleStackView)
        coinsStackView.addArrangedSubview(quizGameResultView)
        contentStackView.addArrangedSubview(resultsStackView)
        contentStackView.addArrangedSubview(coinsStackView)
        addSubview(contentStackView)
        contentStackView.pinToSuperview()
        
        quizGameResultView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).quizGameResultViewHeight).isActive = true
        quizGameResultView.widthAnchor.constraint(equalTo: contentStackView.widthAnchor, multiplier: 1).isActive = true
        optionsResultView.widthAnchor.constraint(equalTo: contentStackView.widthAnchor, multiplier: 1).isActive = true
    }
    
    private func setupStacks() {
        
        contentStackView.alignment    = .leading
        contentStackView.distribution = .fillEqually
        contentStackView.axis         = .vertical
        contentStackView.spacing      = Constants.device(iphone: isPhone).mainStackViewSpacing
        
        
        coinsStackView.alignment    = .leading
        coinsStackView.distribution = .fill
        coinsStackView.axis         = .vertical
        coinsStackView.spacing      = Constants.device(iphone: isPhone).contentStackViewSpacing
        
        coinsTitleStackView.alignment    = .center
        coinsTitleStackView.distribution = .equalSpacing
        coinsTitleStackView.axis         = .horizontal
        contentStackView.spacing      = Constants.device(iphone: isPhone).coinsStackViewSpacing
    }
    
}

public class QuizGameResultView: UIView {
    
    private let titleLabel = UILabel()
    private let checkImageView = UIImageView()
    private let countView = CoinCountView(frame: .zero)
    private let contentStackView = UIStackView()
    private let contentView = UIView()
    private let titleStackView = UIStackView()
    
    var isPhone = false
    
    public var text: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public var coins: Int? {
        didSet {
            countView.setup(coins: coins ?? 0, isPhone: isPhone)
        }
    }
    
    var is4Inches: Bool = UIDevice.IS_4_INCHES()
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var padding: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 25.0
        }
        var imageSize: CGFloat {
            return self == .device(iphone: true) ? 16.0 : 35.0
        }
        
        var cornerRadius: CGFloat {
            return self == .device(iphone: true) ? 8.0 : 16.0
        }
        
    }
    
    public init(frame: CGRect, isPhone: Bool) {
        self.isPhone = isPhone
        super.init(frame: frame)
        setupUI()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        contentStackView.alignment    = .center
        contentStackView.distribution = .fillEqually
        contentStackView.axis         = .horizontal
        
        contentStackView.distribution = .equalSpacing
        contentStackView.axis         = .horizontal
        
        titleStackView.alignment    = .center
        titleStackView.distribution = .equalSpacing
        titleStackView.axis         = .horizontal
        titleStackView.spacing      = is4Inches ? 5 : 18
        titleStackView.backgroundColor = .clear
        
        checkImageView.image = UIImage.Fill.manenoCheck
        titleLabel.font = isPhone ? ( is4Inches ? ManenoTextStyle.paragraphBold7.font : ManenoTextStyle.paragraphBold6.font ): ManenoTextStyle.paragraphBold1.font
        titleStackView.addArrangedSubview(checkImageView)
        checkImageView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).imageSize).isActive = true
        checkImageView.widthAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).imageSize).isActive = true
        titleStackView.addArrangedSubview(titleLabel)
        
        contentStackView.addArrangedSubview(titleStackView)
        contentStackView.addArrangedSubview(countView)
        contentView.addSubview(contentStackView)
        contentStackView.pinToSuperview(with: UIEdgeInsets(top: 0, left: Constants.device(iphone: isPhone).padding, bottom: 0, right: -Constants.device(iphone: isPhone).padding))
        addSubview(contentView)
        contentView.pinToSuperview()
    
        contentView.backgroundColor = UIColor.v2_manenoBlue
        contentView.layer.cornerRadius = Constants.device(iphone: isPhone).cornerRadius
    }
}
