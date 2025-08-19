//
//  ColorsTableViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 02.07.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class ColorsTableViewModel {
    fileprivate let name: String
    fileprivate let cellViewModels: [[ColorTableCellVM]]
    var presentVC: ((UIViewController) -> ())?

    
    init(title: String) {
        self.name = title
        
        var gradientsSection = [ColorTableCellVM]()
        gradientsSection.append(ColorTableCellVM(leftColorData: ("Blue Sky", UIColor.manenoBlueSkyColors),
                                                 rightColorData: ("Purple Sky", UIColor.manenoPurpleSkyColors)))
        
        gradientsSection.append(ColorTableCellVM(leftColorData: ("Blue Sea", UIColor.manenoBlueSeaColors),
                                                 rightColorData: ("Light Blue Sky", UIColor.manenoLightBlueSkyColors)))

        gradientsSection.append(ColorTableCellVM(leftColorData: ("Blue Night", UIColor.manenoBlueNightColors),
                                                 rightColorData: ("Blue Disco", UIColor.manenoBlueDiscoColors)))
        
        var textSection = [ColorTableCellVM]()
        
        textSection.append(ColorTableCellVM(leftColorData: ("Firefly", [UIColor.manenoFireflyColor]),
                                            rightColorData: ("White", [UIColor.white])))
        
        var btnAndTextsSection = [ColorTableCellVM]()
        btnAndTextsSection.append(ColorTableCellVM(leftColorData: ("Pink Gradient", UIColor.manenoPinkGradientColors),
                                                 rightColorData: ("Yellow Gradient", UIColor.manenoYellowGradientColors)))
        
        btnAndTextsSection.append(ColorTableCellVM(leftColorData: ("Eastern Blue", [UIColor.manenoBgEasternBlue]),
                                                 rightColorData: ("Dodger Blue", [UIColor.manenoBgDodgerBlue])))

        btnAndTextsSection.append(ColorTableCellVM(leftColorData: ("Arapawa", [UIColor.manenoArapawaColor]),
                                                 rightColorData: ("Blizzard Blue", [UIColor.manenoBgBlizzardBlue])))
        
        btnAndTextsSection.append(ColorTableCellVM(leftColorData: ("Saffron", [UIColor.manenoBgSaffron]),
                                                 rightColorData: ("Gray Chateau", [UIColor.manenoBgGrayChateau])))

        self.cellViewModels = [gradientsSection, textSection, btnAndTextsSection]
    }
}

extension ColorsTableViewModel: TableViewModelProtocol {
    var isTexture: Bool { false }
    var title: String { return name }
    
    var cellTypes: [UITableViewCell.Type] {
        return cellViewModels.first!.map { $0.cellType }
    }
    
    func numberOfSections() -> Int {
        return cellViewModels.count
    }
    
    func numberOfRows(in section: Int) -> Int {
        return cellViewModels[section].count
    }
    
    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        return 200.0
    }
    
    func shouldHighlightRow(at indexPath: IndexPath) -> Bool {
        false
    }
    
    func viewModel(at indexPath: IndexPath) -> TableViewModelProtocol? {
        return nil
    }
    
    func cellViewModel(at indexPath: IndexPath) -> BaseTableCellViewModel {
        return cellViewModels[indexPath.section][indexPath.row]
    }
    
    func titleForHeader(in section: Int) -> String? {
        switch section {
        case 0:
            return "Background Colors  (Gradients)"
            
        case 1:
            return "Text Colors"
            
        case 2:
            return "Button and Text Colors"
            
        default:
            return nil
        }
    }
    func didSelectItem(at indexPath: IndexPath) { }
}
