//
//  ProgressVc.swift
//  ManenoUI_Example
//
//  Created by Yura Zabolotin on 19.10.2021.
//  Copyright © 2021 CocoaPods. All rights reserved.
//

import Foundation
import UIKit
import ManenoUI

class ProgressVc: UIViewController {
    var progressView: LevelProgressView?
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.dynamicColor(lightColor: .white, darkColor: .v2_manenoBackgroundDark)
        progressView = LevelProgressView(frame: .zero)
        progressView?.minValue = 0
        progressView?.maxValue = 1500
        progressView?.headerString = "3 Level"
        progressView?.unitString = "xp"
        progressView?.currentValue = 1103

        view.addSubview(progressView!)
        progressView?.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 50.0).isActive = true
        progressView?.topAnchor.constraint(equalTo: view.topAnchor, constant: 100.0).isActive = true
        progressView?.widthAnchor.constraint(equalToConstant: 343.0).isActive = true;
    }
}
