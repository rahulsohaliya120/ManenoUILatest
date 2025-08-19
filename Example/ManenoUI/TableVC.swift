//
//  TableVC.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 26.06.2020.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI

class TableVC: UIViewController {
    @IBOutlet private weak var tableView: UITableView!
    
    var viewModel: TableViewModelProtocol!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)
        if viewModel == nil {
            //show home vc
            viewModel = HomeTableVM()
        }
        viewModel.presentVC = { [weak self] vc in
            if vc.modalPresentationStyle == .popover {
                let popoverVC = vc.popoverPresentationController
                //                popoverVC?.sourceView = self?.tableView.visibleCells.last

                popoverVC?.sourceView = self?.tableView.visibleCells.first
                self?.present(vc, animated: true, completion: nil)
            } else if vc.modalPresentationStyle == .overCurrentContext {
                self?.present(vc, animated: true, completion: nil)
            } else {
                self?.navigationController?.pushViewController(vc, animated: true)
            }
        }
        setupTableView()
        setupUI()
    }
    
    class func tableVC() -> TableVC {
        let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        return storyboard.instantiateViewController(withIdentifier: "TableVC") as! TableVC
    }
    
    private func setupUI() {
        title = viewModel.title
        self.navigationController?.navigationBar.titleTextAttributes =
            [NSAttributedString.Key.foregroundColor: UIColor.black,
             NSAttributedString.Key.font: UIFont.manenoBaloonRegularFont(of: 16.0)!]
    }
    
    private func setupTableView() {
        for type in self.viewModel.cellTypes {
            let identifier = String(describing: type)
            self.tableView.register(type, forCellReuseIdentifier: identifier)
            self.tableView.register(UINib(nibName: identifier, bundle: Bundle.main), forCellReuseIdentifier: identifier)
        }
        self.tableView.delegate = self
        self.tableView.dataSource = self
    }
}

extension TableVC: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return viewModel.titleForHeader(in: section)
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.numberOfSections()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfRows(in: section)
    }
    

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return viewModel.heightForRow(at: indexPath)
    }
    
    public func tableView(_ tableView:UITableView, cellForRowAt indexPath:IndexPath) -> UITableViewCell {
        let cellViewModel = self.viewModel.cellViewModel(at: indexPath)
        let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: cellViewModel.cellType))!
        
        if let cellWithVM = cell as? BaseCellProtocol {
            cellWithVM.viewModel = cellViewModel
        }
        return cell
    }
}

extension TableVC: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if let nextViewModel = self.viewModel.viewModel(at: indexPath) {
            if nextViewModel.isTexture {
                let vc = TableNodeVC()
                vc.viewModel = nextViewModel
                navigationController?.pushViewController(vc, animated: true)
            } else {
                let vc = TableVC.tableVC()
                vc.viewModel = nextViewModel
                navigationController?.pushViewController(vc, animated: true)
            }
        } else {
            self.viewModel.didSelectItem(at: indexPath)
        }
    }
    
    func tableView(_ tableView: UITableView, shouldHighlightRowAt indexPath: IndexPath) -> Bool {
        return self.viewModel.shouldHighlightRow(at: indexPath)
    }
}
