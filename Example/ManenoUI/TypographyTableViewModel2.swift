//
//  TypographyTableViewModel2.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 24.05.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class TypographyTableViewModel2 {
    fileprivate let name: String
    fileprivate let cellViewModels: [[TypographyTableCellVM]]
    var presentVC: ((UIViewController) -> ())?

    init(title: String) {
        self.name = title
        
        var balooSection = [TypographyTableCellVM]()
        balooSection.append(TypographyTableCellVM(title: "Heading 1", style: .heading1))
        balooSection.append(TypographyTableCellVM(title: "Heading 2", style: .heading2))
        balooSection.append(TypographyTableCellVM(title: "Heading 3", style: .heading3))
        balooSection.append(TypographyTableCellVM(title: "Heading 4", style: .heading4))
        balooSection.append(TypographyTableCellVM(title: "Heading 5", style: .heading5))
        balooSection.append(TypographyTableCellVM(title: "Heading 6", style: .heading6))
        balooSection.append(TypographyTableCellVM(title: "Subhead 1", style: .subheading1))
        balooSection.append(TypographyTableCellVM(title: "Subhead 2", style: .subheading2))
        balooSection.append(TypographyTableCellVM(title: "Subhead 3", style: .subheading3))
        balooSection.append(TypographyTableCellVM(title: "Subhead 4", style: .subheading4))
        balooSection.append(TypographyTableCellVM(title: "Subhead 5", style: .subheading5))
        balooSection.append(TypographyTableCellVM(title: "Subhead 6", style: .subheading6))
        balooSection.append(TypographyTableCellVM(title: "Paragraph bold 1", style: .paragraphBold1))
        balooSection.append(TypographyTableCellVM(title: "Paragraph bold 2", style: .paragraphBold2))
        balooSection.append(TypographyTableCellVM(title: "Paragraph bold 3", style: .paragraphBold3))
        balooSection.append(TypographyTableCellVM(title: "Paragraph bold 4", style: .paragraphBold4))
        balooSection.append(TypographyTableCellVM(title: "Paragraph bold 5", style: .paragraphBold5))
        balooSection.append(TypographyTableCellVM(title: "Paragraph bold 6", style: .paragraphBold6))
        balooSection.append(TypographyTableCellVM(title: "Paragraph bold 7", style: .paragraphBold7))
        balooSection.append(TypographyTableCellVM(title: "Paragraph bold 8", style: .paragraphBold8))
        balooSection.append(TypographyTableCellVM(title: "Paragraph 1", style: .paragraph1))
        balooSection.append(TypographyTableCellVM(title: "Paragraph 2", style: .paragraph2))
        balooSection.append(TypographyTableCellVM(title: "Paragraph 3", style: .paragraph3))
        balooSection.append(TypographyTableCellVM(title: "Paragraph 4", style: .paragraph4))
        balooSection.append(TypographyTableCellVM(title: "Paragraph 5", style: .paragraph5))
        balooSection.append(TypographyTableCellVM(title: "Paragraph 6", style: .paragraph6))
        
        balooSection.append(TypographyTableCellVM(title: "Button1", style: .button1))
        balooSection.append(TypographyTableCellVM(title: "Button2", style: .button2))
        balooSection.append(TypographyTableCellVM(title: "Link1", style: .link1))
        balooSection.append(TypographyTableCellVM(title: "Link2", style: .link2))
        balooSection.append(TypographyTableCellVM(title: "Caption bold 1", style: .captionBold1))
        balooSection.append(TypographyTableCellVM(title: "Caption bold 2", style: .captionBold2))
        balooSection.append(TypographyTableCellVM(title: "Caption", style: .caption))
        self.cellViewModels = [balooSection]
    }
}

extension TypographyTableViewModel2: TableViewModelProtocol {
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
        let font = cellViewModels[indexPath.section][indexPath.row].titleStyle.font
        return font.lineHeight + 30.0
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
            return "Baloo / Montserrat"
        default:
            return nil
        }
    }
    func didSelectItem(at indexPath: IndexPath) { }
}
