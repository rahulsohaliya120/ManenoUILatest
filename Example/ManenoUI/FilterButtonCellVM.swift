//
//  FilterButtonCellVM.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 13.06.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import ManenoUI
import UIKit
import AsyncDisplayKit

class FilterButtonCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type? { FilterButtonTableCell.self }
    var cellType: UITableViewCell.Type { UITableViewCell.self }

    init() {
    }
}

class FilterButtonTableCell: ASCellNode, BaseCellProtocol {
    var subnodes1: [ASDisplayNode] = []
    var subnodes2: [ASDisplayNode] = []
    var subnodes3: [ASDisplayNode] = []
    var subnodes4: [ASDisplayNode] = []

    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    private func setup() {
//        guard let vm = viewModel as? CategoryTableCellVM else { return }
        let allBooksBtn   = ManenoTabNode(style: .leftIcon)
        allBooksBtn.title = "All Books"
        allBooksBtn.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)
        allBooksBtn.showComponents(false)
        subnodes1.append(allBooksBtn)
        addSubnode(allBooksBtn)
        
        let audioBtn   = ManenoTabNode(style: .leftIcon)
        audioBtn.title = "Audio"
        audioBtn.addImage(UIImage.Dashboard.manenoEarphones)
        audioBtn.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)
        audioBtn.showComponents(false)
        subnodes1.append(audioBtn)
        addSubnode(audioBtn)
        
        let booksBtn   = ManenoTabNode(style: .leftIcon)
        booksBtn.title = "Books"
        booksBtn.addImage(UIImage.Dashboard.manenoBook)
        booksBtn.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)
        booksBtn.showComponents(false)
        subnodes1.append(booksBtn)
        addSubnode(booksBtn)
        
        let booksAudioBtn   = ManenoTabNode(style: .leftIcon)
        booksAudioBtn.title = "Books + Audio"
        booksAudioBtn.addImage(UIImage.Dashboard.manenoEarphones)
        booksAudioBtn.addImage(UIImage.Dashboard.manenoBook)
        booksAudioBtn.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)
        booksAudioBtn.showComponents(false)
        subnodes1.append(booksAudioBtn)
        addSubnode(booksAudioBtn)
        
        
        let favoritesBtn   = ManenoTabNode(style: .leftIcon)
        favoritesBtn.title = "Favorites"
        favoritesBtn.addImage(UIImage.Dashboard.manenoHeart)
        favoritesBtn.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)
        favoritesBtn.showComponents(false)
        subnodes2.append(favoritesBtn)
        addSubnode(favoritesBtn)
        
        let downloadBtn   = ManenoTabNode(style: .leftIcon)
        downloadBtn.title = "Downloaded"
        downloadBtn.addImage(UIImage.Dashboard.manenoDownload)
        downloadBtn.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)
        downloadBtn.showComponents(false)
        subnodes2.append(downloadBtn)
        addSubnode(downloadBtn)
        
        
        let slowlyBtn   = ManenoTabNode(style: .tab)
        slowlyBtn.title = "Turtles"
        slowlyBtn.isClosedEnable = true
        slowlyBtn.addImage(UIImage.Dashboard.manenoTurtle)
        slowlyBtn.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)
        slowlyBtn.addCloseTarget(self, action: #selector(didTapOnCloseButton(_:)), for: .touchUpInside)

        slowlyBtn.showComponents(false)
        subnodes3.append(slowlyBtn)
        addSubnode(slowlyBtn)
        
        
        let slowlyBtn2   = ManenoTabNode(style: .tab)
        slowlyBtn2.title = "Turtles"
        slowlyBtn2.isClosedEnable = true
        slowlyBtn2.addImage(UIImage.Dashboard.manenoRabbit)
        slowlyBtn2.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)
        slowlyBtn2.addCloseTarget(self, action: #selector(didTapOnCloseButton(_:)), for: .touchUpInside)

        slowlyBtn2.showComponents(false)
        subnodes3.append(slowlyBtn2)
        addSubnode(slowlyBtn2)

        let bestBtn = ManenoTabNode(style: .outline)
        bestBtn.title = "Best For"
        bestBtn.addImage(UIImage.Dashboard.manenoFace)
        bestBtn.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)

        bestBtn.showComponents(false)
        subnodes4.append(bestBtn)
        addSubnode(bestBtn)
        
        let bestBtn2 = ManenoTabNode(style: .outline)
        bestBtn2.title = "Other"
        bestBtn2.addImage(UIImage.Dashboard.manenoWrench)
        bestBtn2.addTarget(self, action: #selector(didTapOnButton(_:)), for: .touchUpInside)

        bestBtn2.showComponents(false)
        subnodes4.append(bestBtn2)
        addSubnode(bestBtn2)

        
        backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)
    }
    
    public override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        let verticalStack1 = ASStackLayoutSpec.horizontal()
        verticalStack1.spacing = 4.0
        verticalStack1.horizontalAlignment = .middle
        verticalStack1.verticalAlignment = .center
        verticalStack1.children = subnodes1
        
        let verticalStack2 = ASStackLayoutSpec.horizontal()
        verticalStack2.spacing = 4.0
        verticalStack2.horizontalAlignment = .middle
        verticalStack2.verticalAlignment = .center
        verticalStack2.children = subnodes2
        
        let verticalStack3 = ASStackLayoutSpec.horizontal()
        verticalStack3.spacing = 4.0
        verticalStack3.horizontalAlignment = .middle
        verticalStack3.verticalAlignment = .center
        verticalStack3.children = subnodes3

        let verticalStack4 = ASStackLayoutSpec.horizontal()
        verticalStack4.spacing = 4.0
        verticalStack4.horizontalAlignment = .middle
        verticalStack4.verticalAlignment = .center
        verticalStack4.children = subnodes4

        let commonStack = ASStackLayoutSpec.vertical()
        commonStack.spacing = 10.0
        commonStack.horizontalAlignment = .middle
        commonStack.verticalAlignment = .center
        commonStack.children = [verticalStack1, verticalStack2, verticalStack3, verticalStack4]

        return commonStack
    }
    
    @objc func didTapOnButton(_ sender: ASButtonNode) {
        if let tabNode = sender.supernode as? ManenoTabNode {
            tabNode.isSelected = !tabNode.isSelected
        }
    }
    
    @objc func didTapOnCloseButton(_ sender: ASButtonNode) {
        print("Did tap on close")
    }
}


