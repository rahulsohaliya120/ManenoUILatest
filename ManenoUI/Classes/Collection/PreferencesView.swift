//
//  PreferencesView.swift
//  ManenoUI
//
//  Created by Kristina Afanasieva on 20.09.2022.
//

import UIKit

public class PreferencesViewModel: NSObject {
    let preferencesTitle: String
    let preferences: [String]
    
    @objc public init(preferencesTitle: String,
                      preferences: [String]) {
        self.preferencesTitle = preferencesTitle
        self.preferences = preferences
        super.init()
    }
}

public class PreferencesView: UIView {

    private let titleLabel = UILabel()
    
    var model: PreferencesViewModel?
    var isPhone = false
    
    var is4Inches = UIDevice.IS_4_INCHES()
    
    private lazy var flowLayouts: UICollectionViewFlowLayout = {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = isPhone ? 8.0 : 16.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: is4Inches ? Constants.collectionViewSpacingSE : Constants.device(iphone: isPhone).collectionViewSpacing, bottom: 0, right: 0)
        layout.itemSize = Constants.device(iphone: isPhone).itemSize
        return layout
    }()
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var titleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.subheading5.font : ManenoTextStyle.heading6.font
        }
        
        var collectionViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 8.0 : 16.0
        }
        var collectionViewSpacingLeft: CGFloat {
            return self == .device(iphone: true) ? 12.0 : 28.0
        }
        var collectionViewSpacingTop: CGFloat {
            return self == .device(iphone: true) ? 8.0 : 20.0
        }
        
        var itemSize: CGSize {
            return self == .device(iphone: true) ? CGSize(width: 50, height: 25) : CGSize(width: 100, height: 50)
        }
        
        static var collectionViewSpacingSE: CGFloat = 5.0
    }
    
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: CGRect(origin: .zero,
                                                            size: CGSize(width: 500, height: 100)),
                                              collectionViewLayout: flowLayouts)
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        return collectionView
    }()
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public init(isPhone: Bool, model: PreferencesViewModel?) {
        self.model = model
        self.isPhone = isPhone
        super.init(frame: .zero)
        setupUI()
    }
    public override var intrinsicContentSize: CGSize {
        let itemCount = CGFloat(model?.preferences.count ?? 0)
        let height = titleLabel.font.lineHeight + (flowLayouts.itemSize.height * itemCount) + CGFloat(10.0) * itemCount
        let width = (flowLayouts.itemSize.width * itemCount) + (itemCount * Constants.device(iphone: isPhone).collectionViewSpacing)
      return CGSize(width: width, height: height)
    }
    
    private func setupUI() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font =  is4Inches ? ManenoTextStyle.paragraph6.font : Constants.device(iphone: isPhone).titleFont
        titleLabel.text = model?.preferencesTitle
        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.topAnchor.constraint(equalTo: topAnchor).isActive = true
        titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        
        addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        collectionView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 1).isActive = true
        collectionView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 0).isActive = true
        collectionView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 0).isActive = true
        collectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Constants.device(iphone: isPhone).collectionViewSpacing).isActive = true
        collectionView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true

        setupCollectionView()
    }
    
    private func setupCollectionView() {
        collectionView.isUserInteractionEnabled = true
        collectionView.backgroundColor = .clear
        collectionView.isScrollEnabled = true
        collectionView.showsHorizontalScrollIndicator = true
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(UINib(nibName: "PreferenceCell", bundle: nil), forCellWithReuseIdentifier: "PreferenceCell")
    }
}

extension PreferencesView: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return model?.preferences.count ?? 0
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let collectionCell = collectionView.dequeueReusableCell(withReuseIdentifier: "PreferenceCell", for: indexPath) as? PreferenceCell else { return UICollectionViewCell() }
        
        collectionCell.setup(model?.preferences[indexPath.row])
        return collectionCell
    }
    
    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let textSize = (model?.preferences[indexPath.row] ?? "").size(withAttributes: nil)
        return CGSize(width: textSize.width + (2 * Constants.device(iphone: isPhone).collectionViewSpacingLeft), height: textSize.height + (2 * Constants.device(iphone: isPhone).collectionViewSpacingTop))
    }
}
