//
//  DragonSelectionCollectionLayout.swift
//  ManenoUI
//
//  Created by Denis Ryzhkov on 17.08.2022.
//

import UIKit

class DragonSelectionCollectionLayout: UICollectionViewFlowLayout {
    
    // MARK: - Properties
    private let minimumScale: CGFloat
    
    // MARK: - Init
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    init(minimumScale: CGFloat) {
        self.minimumScale = minimumScale
        
        super.init()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    //MARK: - Overrided functions
    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        let layoutAttributes = super.layoutAttributesForElements(in: rect) ?? []
        
        for layoutAttribute in layoutAttributes {
            scaleCell(layoutAttribute)
        }
        
        return layoutAttributes
    }

    override func shouldInvalidateLayout(forBoundsChange newBounds: CGRect) -> Bool {
        return true
    }

    //MARK: - Private func
    private func scaleCell(_ attributes: UICollectionViewLayoutAttributes) {
        let index = attributes.indexPath.row
        let startOffset = -((collectionView?.frame.width ?? 0) / 2 - attributes.frame.width / 2)
        
        let spacingWidth = minimumLineSpacing
        let minimumSizeSpaceFromCenter = spacingWidth + attributes.frame.width
        
        let centerOffset = startOffset + minimumSizeSpaceFromCenter * CGFloat(index)
        
        let difference = abs((collectionView?.contentOffset.x ?? 0) - centerOffset)
        var cellScaleIndex = minimumScale + (1 - difference / minimumSizeSpaceFromCenter) * (1 - minimumScale)
        cellScaleIndex = max(minimumScale, cellScaleIndex)
        
        attributes.transform = CGAffineTransform(scaleX: cellScaleIndex, y: cellScaleIndex)
    }
}
