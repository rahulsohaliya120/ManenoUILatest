//
//  ProgressCollectionView.swift
//  ManenoUI
//
//  Created by Evgeniya on 18.11.2021.
//

import Foundation
import UIKit

class ProgressCollectionView: UIView {
    private let style = ManenoTextStyle.button1
    private let titleLabel = UILabel()
    
    var items = (1...10).map({ "\($0)h" })
    
    private var flowLayouts: UICollectionViewFlowLayout = {
        let layout                     = UICollectionViewFlowLayout()
        layout.scrollDirection         = .horizontal
        layout.minimumInteritemSpacing = 0.0
        layout.sectionInset            = UIEdgeInsets(top: 0, left: 0.0, bottom: 0, right: 0)
        let cellHeight                 = ResultQuizViewCell.Constants.cellHeight
        layout.itemSize = CGSize(width: ResultQuizViewCell.Constants.cellWidth, height: cellHeight)
        return layout
    }()
    
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: CGRect(origin: .zero,
                                                            size: CGSize(width: 100,
                                                                         height: 100)),
                                              collectionViewLayout: flowLayouts)
        return collectionView
    }()
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    public override var intrinsicContentSize: CGSize {
        let height = titleLabel.font.lineHeight + 5.0 + flowLayouts.itemSize.height
        let width = flowLayouts.itemSize.width * 3 + flowLayouts.minimumInteritemSpacing * 2
        return CGSize(width: width, height: height)
    }
    
    private func setupUI() {
        titleLabel.text = "Progress:"
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font = style.font
        
        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.topAnchor.constraint(equalTo: topAnchor).isActive = true
        titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        
        addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        collectionView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        collectionView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        collectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 5.0).isActive = true
        collectionView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true

        setupCollectionView()
    }
    
    private func setupCollectionView() {
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.isUserInteractionEnabled = true
        collectionView.register(ProgressViewCell.self, forCellWithReuseIdentifier: "cell")
    }
}

extension ProgressCollectionView: UICollectionViewDataSource {
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.items.count
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let collectionCell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! ProgressViewCell
        collectionCell.text = self.items[indexPath.row]
        return collectionCell
    }
}

extension ProgressCollectionView: UICollectionViewDelegate {
    
}
