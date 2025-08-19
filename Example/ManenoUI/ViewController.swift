//
//  ViewController.swift
//  ManenoUI
//
//  Created by Antalinka on 06/25/2020.
//  Copyright (c) 2020 Antalinka. All rights reserved.
//

import UIKit
import ManenoUI

extension ViewController: ManenoViewTransitionAnimatorProtocol {
    var animatedView: UIView {
        return bookView
    }
}

class ViewController: UIViewController {
    private var transitionHandler: BookTransitionHandler!
    private var bookView: BookAnimationView!
        
    var firstTimeShown = true
    override func viewDidLoad() {
        super.viewDidLoad()
        let bookWidth: CGFloat = view.bounds.width * 0.56
        bookView = BookAnimationViewFactory.launchOpenBookAnimationView(bookWidth: bookWidth,
                                                                        coverImage: UIImage(named: "bookCover"),
                                                                        leftImage : UIImage(named: "leftBookImg"),
                                                                        rightImage: UIImage(named: "rightBookImg"))
        
        view.addSubview(bookView)
        transitionHandler = BookTransitionHandler(bookView: bookView)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if firstTimeShown {
            transitionHandler.appearBookAnimation {
                self.showDetailsVC()
                self.firstTimeShown = false
            }
        }
    }
    
    func showDetailsVC() {
        let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        let vc = storyboard.instantiateViewController(withIdentifier: "DetailsViewController")
        vc.transitioningDelegate = transitionHandler
        show(vc, sender: self)
    }
    
    @IBAction func onButton(_ sender: UIButton) {
        transitionHandler.appearBookAnimation {
            self.showDetailsVC()
        }
    }
    
    func delay(_ delay:Double, closure:@escaping ()->()) {
        let when = DispatchTime.now() + delay
        DispatchQueue.main.asyncAfter(deadline: when, execute: closure)
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}


extension DetailsViewController: ManenoViewTransitionAnimatorProtocol {
    var animatedView: UIView {
        return bookAnimatedView
    }
}

class DetailsViewController: UIViewController {
    lazy var bookAnimatedView: BookAnimationView = {
        let bookView = BookAnimationViewFactory.launchOpenBookAnimationView(bookWidth : UIScreen.main.bounds.width * 0.26,
                                                                            coverImage: UIImage(named: "bookCover"),
                                                                            leftImage : UIImage(named: "leftBookImg"),
                                                                            rightImage: UIImage(named: "rightBookImg"))
        bookView.forceOpen()
        return bookView
    }()
    
    var bookView: UIView {
        return bookAnimatedView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(bookAnimatedView)
        bookAnimatedView.center = CGPoint(x: 100, y: 200)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
    }
    
    @IBAction func onButton(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
}
