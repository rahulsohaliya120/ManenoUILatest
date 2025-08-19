//
//  TreasureRewardsView.swift
//  ManenoUI
//
//  Created by Krystyna Afanasieva on 28.12.2022.
//

import UIKit

public enum RewardType {
    case clothes
    case coin
    case food
}

public class TreasureRewardsViewModel {
    let rewards: [TreasureRewardViewModel]
    
   public init(rewards: [TreasureRewardViewModel]) {
        self.rewards = rewards
    }
}

public class TreasureRewardViewModel {
    let text: String
    let image: UIImage?
    let imageURL: URL?
    let type: RewardType
    
    public init(text: String, image: UIImage? = nil, imageURL: URL? = nil, type: RewardType) {
        self.text = text
        self.image = image
        self.imageURL = imageURL
        self.type = type
    }
}

public class TreasureRewardsView: UIView {
    var isPhone = false
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var mainStackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 20.0
        }
        
        var rewardSize: CGFloat {
            return self == .device(iphone: true) ? 120.0 : 200.0
        }
    }
    
    private var model: TreasureRewardsViewModel?
    private let contentStackView = UIStackView()
    private let topStackView = UIStackView()
    private let bottomStackView = UIStackView()
    var views = [TreasureRewardView]()
    public init(isPhone: Bool, model: TreasureRewardsViewModel) {
        self.isPhone = isPhone
        self.model = model
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        guard let rewards = model?.rewards else { return }
        for reward in rewards {
            if reward.type == .clothes {
                views.insert(TreasureRewardView(model: reward, isPhone: isPhone), at: 0)
            } else {
                views.append(TreasureRewardView(model: reward, isPhone: isPhone))
            }
        }
        for (index, view) in views.enumerated() {
            if index == 0 {
                topStackView.addArrangedSubview(view)
                view.heightAnchor.constraint(lessThanOrEqualToConstant: Constants.device(iphone: isPhone).rewardSize).isActive = true
                view.widthAnchor.constraint(equalTo: view.heightAnchor, multiplier: 1).isActive = true
            } else {
                bottomStackView.addArrangedSubview(view)
            view.heightAnchor.constraint(lessThanOrEqualToConstant: Constants.device(iphone: isPhone).rewardSize).isActive = true
                view.widthAnchor.constraint(equalTo: view.heightAnchor, multiplier: 1).isActive = true
            }
        }
        contentStackView.alignment    = .center
        contentStackView.distribution = .fillEqually
        contentStackView.axis         = .vertical
        contentStackView.spacing = 0
        topStackView.alignment    = .center
        topStackView.distribution = .fillEqually
        topStackView.axis         = .horizontal
        
        bottomStackView.alignment    = .center
        bottomStackView.distribution = .fillEqually
        bottomStackView.axis         = .horizontal
        bottomStackView.spacing = Constants.device(iphone: isPhone).rewardSize * 0.7
        contentStackView.addArrangedSubview(topStackView)
        contentStackView.addArrangedSubview(bottomStackView)
        addSubview(contentStackView)
        contentStackView.pinToSuperview()
    }
}

public class TreasureRewardView: UIView {
    
    private let rewardView = RewardCountView(frame: .zero)
    private let contentStackView = UIStackView()
    private let contentView = UIView()
    
    var isPhone = false
    
   let model: TreasureRewardViewModel
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var padding: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 25.0
        }
    }
    
    public init(model: TreasureRewardViewModel, isPhone: Bool) {
        self.model = model
        self.isPhone = isPhone
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func setupUI() {
        contentStackView.alignment    = .center
        contentStackView.distribution = .fillEqually
        contentStackView.axis         = .horizontal
        
        contentStackView.distribution = .equalSpacing
        contentStackView.axis         = .horizontal
        
        
        contentStackView.addArrangedSubview(rewardView)
        rewardView.pinToSuperview()
        contentView.addSubview(contentStackView)
        contentStackView.pinToSuperview()
        addSubview(contentView)
        contentView.pinToSuperview()
        rewardView.setup(model: model, isPhone: isPhone)
    }
}
public class RewardCountView: UIView {
    
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var countLabel: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var countView: RoundedView!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initialSetup()
    }
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var cornerRadius: CGFloat {
            return self == .device(iphone: true) ? 8.0 : 16.0
        }
        
    }
    
    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        initialSetup()
    }

    private func initialSetup() {
        let bundle = Bundle(for: TreasureRewardView.self)
        guard let xibView = bundle.loadNibNamed("RewardCountView", owner: self, options: nil)?[0] as? UIView else { return }
        xibView.frame = bounds
        xibView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(xibView)
        backgroundColor = UIColor.clear
    }
    
    public func setup(model: TreasureRewardViewModel, isPhone: Bool) {
        contentView.backgroundColor = UIColor.v2_manenoWhite
        contentView.alpha = 0.8
        contentView.layer.cornerRadius = Constants.device(iphone: isPhone).cornerRadius
        countView.layer.borderColor = UIColor.v2_manenoVioletDark.cgColor
        countView.layer.borderWidth = 2.0
        countView.layer.borderColor = UIColor.v2_manenoRed.cgColor
        countView.isHidden = model.type == .clothes ? true : false
        if let image = model.image {
            imageView.image = image
        } else {
            loadImage(model.imageURL?.absoluteString ?? "")
        }
        countLabel.text = model.text
        countLabel.font = isPhone ? ManenoTextStyle.heading5.font : ManenoTextStyle.heading1.font
        countLabel.textColor = .v2_manenoOrange
    }
    
    private func loadImage(_ imageURL: String) {
        ImageService.image(from: imageURL) { image in
            guard let image = image else { return }
            
            DispatchQueue.main.async { [weak self] in
                self?.imageView.image = image
            }
        }
    }
}
