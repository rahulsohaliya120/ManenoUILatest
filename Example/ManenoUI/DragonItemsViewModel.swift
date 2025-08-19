//
//  DragonItemsViewModel.swift
//  ManenoUI_Example
//
//  Created by Yura Zabolotin on 17.08.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import AsyncDisplayKit

class DragonItemsViewModel: BaseTableCellViewModel {
    var cellType: UITableViewCell.Type
    var nodeType: ASCellNode.Type?
    
    init() {
        self.cellType = UITableViewCell.self
        self.nodeType = ASCellNode.self
    }
}
