//
//  ColorsTableViewModel2.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 24.05.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation

import Foundation
import UIKit
import ManenoUI

class ColorsTableViewModel2 {
    fileprivate let name: String
    fileprivate let cellViewModels: [[ColorTableCellVM]]
    var presentVC: ((UIViewController) -> ())?

    
    init(title: String) {
        self.name = title
        
        var whiteSection = [ColorTableCellVM]()
        whiteSection.append(ColorTableCellVM(leftColorData: ("White", [UIColor.v2_manenoWhite]),
                                                 rightColorData: nil))
        
        whiteSection.append(ColorTableCellVM(leftColorData: ("Red", [UIColor.v2_manenoRed]),
                                                 rightColorData: nil))

        whiteSection.append(ColorTableCellVM(leftColorData: ("Yellow", [UIColor.v2_manenoYellow]),
                                                 rightColorData: nil))
        
        var blueSection = [ColorTableCellVM]()
        
        blueSection.append(ColorTableCellVM(leftColorData: ("Dark", [UIColor.v2_manenoBlueDark]),
                                            rightColorData: ("Light", [UIColor.v2_manenoBlueLight])))
        
        blueSection.append(ColorTableCellVM(leftColorData: ("Light blue", [UIColor.v2_manenoBlue]),
                                            rightColorData: ("Light blue 2", [UIColor.v2_manenoBlue2])))

        
        var violetSection = [ColorTableCellVM]()
        violetSection.append(ColorTableCellVM(leftColorData: ("Dark", [UIColor.v2_manenoVioletDark]),
                                              rightColorData: ("Light", [UIColor.v2_manenoVioletLight])))
        
        var backgroundSection = [ColorTableCellVM]()
        backgroundSection.append(ColorTableCellVM(leftColorData: ("Dark", [UIColor.v2_manenoBackgroundDark]),
                                              rightColorData: ("Light", [UIColor.v2_manenoBackgroundLight])))

        var greySection = [ColorTableCellVM]()
        greySection.append(ColorTableCellVM(leftColorData: ("Muted", [UIColor.v2_manenoGreyMuted]),
                                            rightColorData: ("Dark", [UIColor.v2_manenoGreyDark])))
        
        greySection.append(ColorTableCellVM(leftColorData: ("Dark 2", [UIColor.v2_manenoGreyDark2]),
                                            rightColorData: nil))

        var textSection = [ColorTableCellVM]()
        textSection.append(ColorTableCellVM(leftColorData: ("Primary", [UIColor.v2_manenoTextPrimary]),
                                            rightColorData: ("Secondary", [UIColor.v2_manenoTextSecondary])))

        var greenSection = [ColorTableCellVM]()
        greenSection.append(ColorTableCellVM(leftColorData: ("Contrast", [UIColor.v2_manenoGreenContrast]),
                                            rightColorData: ("Light", [UIColor.v2_manenoGreenLight])))
        greenSection.append(ColorTableCellVM(leftColorData: ("Light 2", [UIColor.v2_manenoGreenLight2]),
                                            rightColorData: nil))
        
        var gradientsSection = [ColorTableCellVM]()
        gradientsSection.append(ColorTableCellVM(leftColorData: ("Orange", UIColor.v2_manenoOrangeColors),
                                            rightColorData: ("Button", UIColor.v2_manenoButtonsColors)))
        
        gradientsSection.append(ColorTableCellVM(leftColorData: ("Blue", UIColor.v2_manenoBlueColors),
                                            rightColorData: ("Yellow", UIColor.v2_manenoYellowColors)))

        gradientsSection.append(ColorTableCellVM(leftColorData: ("Dark blue", UIColor.v2_manenoDarkBlueColors),
                                            rightColorData: nil))

        self.cellViewModels = [whiteSection, blueSection, violetSection, backgroundSection, greySection, textSection, greenSection, gradientsSection]
    }
}

extension ColorsTableViewModel2: TableViewModelProtocol {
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
            return "White"
            
        case 1:
            return "Blue"
            
        case 2:
            return "Violet"
            
        case 3:
            return "Background"
            
        case 4:
            return "Grey"
            
        case 5:
            return "Text"
            
        case 6:
            return "Green"
            
        case 7:
            return "Gradients"
            
        default:
            return nil
        }
    }
    func didSelectItem(at indexPath: IndexPath) { }
}
