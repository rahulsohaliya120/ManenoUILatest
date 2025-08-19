//
//  DragonSelectionVC.swift
//  ManenoUI_Example
//
//  Created by Denis Ryzhkov on 16.08.2022.
//  Copyright © 2022 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class DragonSelectionVC: UIViewController, DragonSelectionViewDelegate {
    
    var selectionView: DragonSelectionView!
    var dragonLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .v2_manenoBackgroundDark
        
        let dragon1 = DragonSelectionModel(levelText: "10 Level", levelProgress: 0, imageURL: "https://img.freepik.com/free-vector/fantasy-dragon-cartoon-character-sticker_1308-64882.jpg?w=2000")
        let dragon2 = DragonSelectionModel(levelText: "25 Level", levelProgress: 0.3, imageURL: "https://images.twinkl.co.uk/tw1n/image/private/t_630/u/ux/dragon-img_ver_1.jpg")
        let dragon3 = DragonSelectionModel(levelText: "5 Level", levelProgress: 0.9, imageURL: "https://image.shutterstock.com/image-illustration/cute-green-dragon-color-illustration-600w-14313829.jpg")
        let dragons = [dragon1, dragon2, dragon3]
        
        let isIPhone = UIDevice.current.userInterfaceIdiom == .phone
        let selectedIndex = 1
        selectionView = DragonSelectionView(dragons: dragons, selectedIndex: 1, isIPhone: isIPhone)
        selectionView.delegate = self
        selectionView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(selectionView)
        selectionView.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 0).isActive = true
        selectionView.topAnchor.constraint(equalTo: view.topAnchor, constant: 100.0).isActive = true
        selectionView.widthAnchor.constraint(equalToConstant: 191).isActive = true
        selectionView.heightAnchor.constraint(equalToConstant: 58).isActive = true
        
        let dragonLabel = UILabel()
        self.dragonLabel = dragonLabel
        dragonLabel.text = "\(selectedIndex)"
        dragonLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(dragonLabel)
        dragonLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: 0).isActive = true
        dragonLabel.topAnchor.constraint(equalTo: selectionView.bottomAnchor, constant: 20).isActive = true
    }
    
    // MARK: - DragonSelectionViewDelegate
    func selectedDragon(at index: Int) {
        dragonLabel.text = "\(index)"
    }
}
