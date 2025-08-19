//
//  NarrationUserListVC.swift
//  ManenoUI
//
//  Created by Evgeniya on 14.07.2021.
//

import UIKit
import ManenoUI

class UserModel {
    let userURL: URL?
    var isPlaying: Bool = false
    let text: String?
    
    init(userURL: URL?, name: String) {
        self.text = name
        self.userURL = userURL
    }
}

public class NarrationUserListVC: UIViewController {
    private let tableView = UITableView(frame: .zero)
    private let titleLabel = UILabel()
    
    var userListVMs: [UserModel] {
        return [UserModel(userURL: URL(string: "https://www.unicef.org/sites/default/files/styles/hero_desktop/public/UN0243366.jpg?itok=pPArYLci"), name: "Marvin McKinney"),
                UserModel(userURL: URL(string: "https://2rdnmg1qbg403gumla1v9i2h-wpengine.netdna-ssl.com/wp-content/uploads/sites/3/2014/07/childListening-142019477_770x533-745x490.jpg"), name: "Floyd Miles"),
                UserModel(userURL: URL(string: "https://i.pinimg.com/564x/3d/85/bc/3d85bc184ee4445d6f8e902b1ff79d04.jpg"), name: "Eva Edwards")]
    }
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .v2_manenoBackgroundLight
        tableView.backgroundColor = .clear
                
        titleLabel.font = ManenoTextStyle.subheading1.font.scaled()
        titleLabel.text = "Music"
        view.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: 24.0).isActive   = true
        titleLabel.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 15.0).isActive = true
        
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        tableView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor).isActive   = true
        tableView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor).isActive = true
        tableView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor).isActive     = true
        tableView.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 60.0).isActive           = true
        
        let identifier = String(describing: UserNarrationCell.self)
        let bundle = Bundle(for: ManenoUI.self)
        bundle.loadNibNamed(identifier, owner: self, options: nil)
        self.tableView.register(UserNarrationCell.self, forCellReuseIdentifier: identifier)
        self.tableView.register(UINib(nibName: identifier, bundle: bundle), forCellReuseIdentifier: identifier)
        
        self.tableView.alwaysBounceVertical = false
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.contentInsetAdjustmentBehavior = .never
        self.tableView.tableFooterView = UIView(frame: CGRect.zero)
        self.tableView.separatorStyle = .none
    }
}

extension NarrationUserListVC: UITableViewDataSource {
    public func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    public func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return userListVMs.count
    }
    
    public func tableView(_ tableView:UITableView, cellForRowAt indexPath:IndexPath) -> UITableViewCell {
        let cellViewModel = userListVMs[indexPath.row]
        let identifier = String(describing: UserNarrationCell.self)
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier) as! UserNarrationCell
        cell.userURL = cellViewModel.userURL
        cell.text = cellViewModel.text
        cell.isSeparatorHidden = indexPath.row == (userListVMs.count - 1)
        return cell
    }
}

extension NarrationUserListVC: UITableViewDelegate {
    public func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
    }
    
    public func tableView(_ tableView:UITableView,
                   heightForRowAt indexPath:IndexPath) -> CGFloat {
        return 77
    }
}
