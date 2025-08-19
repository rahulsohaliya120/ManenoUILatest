//
//  DragonSelectionView.swift
//  ManenoUI
//
//  Created by Denis Ryzhkov on 16.08.2022.
//

import Foundation
import UIKit

public class DragonSelectionModel {
    
    let levelText: String?
    let levelProgress: Double?
    let imageURL: String
    
    public init(levelText: String?, levelProgress: Double?, imageURL: String) {
        self.levelText = levelText
        self.levelProgress = levelProgress
        self.imageURL = imageURL
    }
}

public protocol DragonSelectionViewDelegate: AnyObject {
    func selectedDragon(at index: Int)
}

public class DragonSelectionView: UIView {
    public var onDidSelectCreatDragon: (() -> Void)?
    enum Constants: Equatable {
        case device(iphone: Bool)
        
        static let minElementScale: CGFloat = 0.75
        static let cellsDisplayedOnScreen: CGFloat = 3
        
        var itemSpacings: CGFloat {
            return self == .device(iphone: true) ? 10 : 25
        }
    }
    
    // MARK: - Properties
    private let collectionView: UICollectionView
    
    private var dragons: [DragonSelectionModel] = []
    private var selectedIndex: Int = 0
    private var isIPhone: Bool = false
    
    public weak var delegate: DragonSelectionViewDelegate?
    
    // MARK: - Lifecycle
    public init(dragons: [DragonSelectionModel], selectedIndex: Int, isIPhone: Bool) {
        self.dragons = dragons
        self.selectedIndex = selectedIndex
        self.isIPhone = isIPhone
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        
        super.init(frame: .zero)
        
        setupViews()
    }
    
    override init(frame: CGRect) {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        
        super.init(frame: frame)
        
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        
        super.init(coder: coder)
        
        setupViews()
    }
    
    public override func draw(_ rect: CGRect) {
        super.draw(rect)
        
        let cellWidth = getCellWidth()
        let horizontalInset = getHorizontalInset()
        collectionView.contentInset = .init(top: 0, left: horizontalInset, bottom: 0, right: horizontalInset)
        
        let oneCellSpace = Constants.device(iphone: isIPhone).itemSpacings + cellWidth
        let xOffset = oneCellSpace * CGFloat(selectedIndex) - horizontalInset
        collectionView.setContentOffset(.init(x: xOffset, y: 0), animated: false)
    }
    
    // MARK: - Public functions
    public func update(dragons: [DragonSelectionModel]) {
        self.dragons = dragons
        collectionView.reloadData()
    }
    
    // MARK: - Configuration
    private func setupViews() {
        backgroundColor = .clear
        
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(collectionView)
        collectionView.pinToSuperview()
        
        collectionView.delegate = self
        collectionView.dataSource = self
        
        let collectionViewLayout = DragonSelectionCollectionLayout(minimumScale: Constants.minElementScale)
        collectionViewLayout.scrollDirection = .horizontal
        collectionView.collectionViewLayout = collectionViewLayout
        
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        collectionView.showsHorizontalScrollIndicator = false
        
        let identifier = String(describing: DragonSelectionCell.self)
        let bundle = Bundle(for: ManenoUI.self)
        bundle.loadNibNamed(identifier, owner: self, options: nil)
        collectionView.register(UINib(nibName: identifier, bundle: bundle), forCellWithReuseIdentifier: identifier)
    }
    
    private func getCellWidth() -> CGFloat {
        let widthWithoutSpacings = collectionView.frame.width - Constants.device(iphone: isIPhone).itemSpacings * 2
        let cellWidth = widthWithoutSpacings / Constants.cellsDisplayedOnScreen
        return cellWidth
    }
    
    private func getHorizontalInset() -> CGFloat {
        return collectionView.frame.width / 2 - getCellWidth() / 2
    }
    
    private func getCurrentClosestIndex() -> Int {
        let cellWidth = getCellWidth()
        let itemSpacing = Constants.device(iphone: isIPhone).itemSpacings
        
        let offset = collectionView.contentOffset.x + collectionView.frame.width / 2
        
        let edgeCellSpace = cellWidth + itemSpacing / 2
        let widthWithoutLastCellSpace = collectionView.contentSize.width - edgeCellSpace
        
        if offset <= edgeCellSpace {
            return 0
        } else if offset >= widthWithoutLastCellSpace {
            return dragons.count
        } else {
            let middleCellSpace = cellWidth + itemSpacing
            let middleOffset = offset - edgeCellSpace + itemSpacing
            let middleCellsCount = Int(middleOffset / middleCellSpace)
            return middleCellsCount + 1
        }
    }
    
    private func finishScrolling() {
        let cellIndex = getCurrentClosestIndex()
        let indexPath = IndexPath(row: cellIndex, section: 0)
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
    }
}

// MARK: - UICollectionViewDataSource
extension DragonSelectionView: UICollectionViewDataSource {
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dragons.count + 1
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.row >= dragons.count {
            return collectionViewNewDragon(collectionView, cellForItemAt: indexPath)
        }
        let identifier = String(describing: DragonSelectionCell.self)
        let collectionCell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier, for: indexPath) as! DragonSelectionCell
        
        let dragon = dragons[indexPath.row]
        collectionCell.setup(levelText: dragon.levelText, levelProgress: dragon.levelProgress, imageURL: dragon.imageURL, isIphone: isIPhone)
        return collectionCell
    }

    public func collectionViewNewDragon(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let identifier = String(describing: DragonSelectionCell.self)
        let collectionCell = collectionView.dequeueReusableCell(withReuseIdentifier: identifier, for: indexPath) as! DragonSelectionCell

        let title = "dragon_selector_new_item".localized
        let iconName = "ic_add_dragon"
        collectionCell.setup(levelText: title, levelProgress: nil, imageURL: nil, imageName: iconName, isIphone: isIPhone)
        return collectionCell
    }
}

// MARK: - UICollectionViewDelegate
extension DragonSelectionView: UICollectionViewDelegate {
    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.row >= dragons.count {
            onDidSelectCreatDragon?()
            return
        }
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension DragonSelectionView: UICollectionViewDelegateFlowLayout {
    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = getCellWidth()
        return .init(width: cellWidth, height: collectionView.frame.height)
    }
    
    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return Constants.device(iphone: isIPhone).itemSpacings
    }
}

// MARK: - UIScrollViewDelegate
extension DragonSelectionView: UIScrollViewDelegate {
    public func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let cellIndex = getCurrentClosestIndex()
        if cellIndex >= dragons.count {
            onDidSelectCreatDragon?()
            return
        }
        delegate?.selectedDragon(at: cellIndex)
    }
    
    public func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        guard !decelerate else { return }
        finishScrolling()
    }

    public func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        finishScrolling()
    }
}
