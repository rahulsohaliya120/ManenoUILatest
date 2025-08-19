//
//  PopupResultQuizView.swift
//  ManenoUI
//
//  Created by Evgeniya on 08.09.2021.
//

import UIKit

public class PopupResultQuizViewModel: NSObject {
    let quizTitle: String
    let correctAnswers: Int
    let incorrectAnswers: Int
    let correctAnswersTitle: String
    let incorrectAnswersTitle: String
    
    @objc public init(quizTitle: String,
                      correctAnswers: Int,
                      incorrectAnswers: Int,
                      correctAnswersTitle: String,
                      incorrectAnswersTitle: String) {
        self.quizTitle = quizTitle
        self.correctAnswers = correctAnswers
        self.incorrectAnswers = incorrectAnswers
        self.correctAnswersTitle = correctAnswersTitle
        self.incorrectAnswersTitle = incorrectAnswersTitle
        super.init()
    }
}

public class PopupResultQuizView: UIView {

    private let titleLabel = UILabel()
    
    var model: PopupResultQuizViewModel?
    var isPhone = false
    
    var is4Inches = UIDevice.IS_4_INCHES()
    
    private lazy var flowLayouts: UICollectionViewFlowLayout = {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 0.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: is4Inches ? Constants.collectionViewSpacingSE : Constants.device(iphone: isPhone).collectionViewSpacing, bottom: 0, right: 0)
        layout.itemSize = is4Inches ? Constants.itemSizeSE : Constants.device(iphone: isPhone).itemSize
        return layout
    }()
    
    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var itemSize: CGSize {
            return self == .device(iphone: true) ? CGSize(width: 100, height: 64) : CGSize(width: 190, height: 99)
        }
        
        var titleFont: UIFont {
            return self == .device(iphone: true) ? ManenoTextStyle.heading6.font : ManenoTextStyle.heading4.font
        }
        
        var collectionViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 9.0 : 16.0
        }
        
        static var collectionViewSpacingSE: CGFloat = 5.0
        
        static var itemSizeSE: CGSize {
            return CGSize(width: 75, height: 64)
        }
        
    }
    
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: CGRect(origin: .zero,
                                                            size: CGSize(width: flowLayouts.itemSize.width * 2 + 2 * Constants.device(iphone: isPhone).collectionViewSpacing,
                                                                         height: flowLayouts.itemSize.height + 10.0)),
                                              collectionViewLayout: flowLayouts)
        return collectionView
    }()
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public init(isPhone: Bool, model: PopupResultQuizViewModel?) {
        self.model = model
        self.isPhone = isPhone
        super.init(frame: .zero)
        setupUI()
    }
    
    public override var intrinsicContentSize: CGSize {
        let height = titleLabel.font.lineHeight + flowLayouts.itemSize.height + 10.0
        let width = flowLayouts.itemSize.width * 2 +  2 * Constants.device(iphone: isPhone).collectionViewSpacing
        return CGSize(width: width, height: height)
    }
    
    private func setupUI() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font =  is4Inches ? ManenoTextStyle.subheading2.font : Constants.device(iphone: isPhone).titleFont
        titleLabel.text = model?.quizTitle
        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.topAnchor.constraint(equalTo: topAnchor).isActive = true
        titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        
        addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        collectionView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 1).isActive = true
        collectionView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        collectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Constants.device(iphone: isPhone).collectionViewSpacing).isActive = true
        collectionView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true

        setupCollectionView()
    }
    
    private func setupCollectionView() {
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.isUserInteractionEnabled = false
        collectionView.register(ResultQuizViewCell.self, forCellWithReuseIdentifier: "cell")
    }
}

extension PopupResultQuizView: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 2
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let collectionCell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! ResultQuizViewCell

        switch indexPath.row {
        case 0:
            collectionCell.text = model?.correctAnswersTitle
            collectionCell.count = "\(model?.correctAnswers ?? 0)"
            collectionCell.style = .accepted
            
        default:
            collectionCell.text = model?.incorrectAnswersTitle
            collectionCell.count = "\(model?.incorrectAnswers ?? 0)"
            collectionCell.style = .disabled
        }
        return collectionCell
    }
}
