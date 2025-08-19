//
//  ChaptersListVC.swift
//  ManenoUI
//
//  Created by Evgeniya on 02.12.2021.
//

import Foundation
import UIKit

class ChapterModel {
    let name: String
    let substring: String
    let chaptersModels: [ChapterModel]
    var isExpand = false
    var canExpand: Bool {
        return chaptersModels.count > 0
    }
    
    init(name: String, substring: String, chaptersModels: [ChapterModel]) {
        self.name           = name
        self.substring      = substring
        self.chaptersModels = chaptersModels
        for vm in chaptersModels {
            vm.isExpand = true
        }
    }
}

public class ChaptersListVC: UIViewController {
    private let tableView = UITableView(frame: .zero)
    private let titleLabel = UILabel()
    
    var allChaptersVMs: [ChapterModel] {
        let chapterVM1 = ChapterModel(name: "Topic 1",
                                      substring: "1",
                                      chaptersModels: [ChapterModel(name:"Adventure time",
                                                                    substring: "2",
                                                                    chaptersModels: [])])
        
        let chapterVM2 = ChapterModel(name: "Topic 2",
                                      substring: "4",
                                      chaptersModels: [ChapterModel(name:"Adventure time",
                                                                    substring: "6",
                                                                    chaptersModels: []),
                                                       ChapterModel(name:"Chapter about magic 1",
                                                                                     substring: "9",
                                                                                     chaptersModels: []),
                                                       ChapterModel(name:"Chapter about magic 2",
                                                                                     substring: "10",
                                                                                     chaptersModels: []),
                                                       ChapterModel(name:"Chapter about magic 3",
                                                                                     substring: "11",
                                                                                     chaptersModels: [])])
        let chapterVM3 = ChapterModel(name: "Topic 3",
                                      substring: "12",
                                      chaptersModels: [ChapterModel(name:"Adventure time 1",
                                                                    substring: "15",
                                                                    chaptersModels: []),
                                                       ChapterModel(name:"Chapter about magic 2",
                                                                                     substring: "21",
                                                                                     chaptersModels: [])])
        let chapterVM4 = ChapterModel(name: "Topic 4",
                                      substring: "12",
                                      chaptersModels: [])
        
        return [chapterVM1, chapterVM2, chapterVM3, chapterVM4]
    }
    
    var shownChaptersVMs: [ChapterModel] = []
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .v2_manenoBackgroundLight
        tableView.backgroundColor = .clear
                
        titleLabel.font = ManenoTextStyle.subheading1.font.scaled()
        titleLabel.text = "Chapters"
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
        
        let identifier = String(describing: ChapterCell.self)
        let bundle = Bundle(for: ManenoUI.self)
        bundle.loadNibNamed(identifier, owner: self, options: nil)
        self.tableView.register(ChapterCell.self, forCellReuseIdentifier: identifier)
        self.tableView.register(UINib(nibName: identifier, bundle: bundle), forCellReuseIdentifier: identifier)
        
        self.tableView.alwaysBounceVertical = false
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.contentInsetAdjustmentBehavior = .never
        self.tableView.tableFooterView = UIView(frame: CGRect.zero)
        self.tableView.separatorStyle = .none
        
        self.shownChaptersVMs = self.allChaptersVMs
    }
}

extension ChaptersListVC: UITableViewDataSource {
    public func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    public func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return shownChaptersVMs.count
    }
    
    public func tableView(_ tableView:UITableView, cellForRowAt indexPath:IndexPath) -> UITableViewCell {
        let cellViewModel = shownChaptersVMs[indexPath.row]
        let identifier = String(describing: ChapterCell.self)
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier) as! ChapterCell
        cell.subtitle = cellViewModel.substring
        cell.text = cellViewModel.name
                
        let isOnly = cellViewModel.canExpand == false && cellViewModel.isExpand == false

        if cellViewModel.canExpand {
            cell.position = .top
        } else if isOnly {
            cell.position = .only
        } else {
            let nextIndexPath = indexPath.row + 1
            if nextIndexPath < shownChaptersVMs.count {
                let nextVM = shownChaptersVMs[nextIndexPath]
                let isLast = nextVM.canExpand || nextVM.isExpand == false
                
                cell.position =  isLast ? .bottom : .middle
            } else {
                cell.position = .middle
            }
        }
        cell.isAlwaysHighlighted = cellViewModel.isExpand
        return cell
    }
}

extension ChaptersListVC: UITableViewDelegate {
    public func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vm = shownChaptersVMs[indexPath.row]
        guard vm.canExpand else {
            tableView.reloadRows(at: [indexPath], with: .automatic)
            return
        }
                
        let chaptersCount = vm.chaptersModels.count
        let updatedIndexPaths = ((indexPath.row + 1)..<(indexPath.row + 1 + chaptersCount)).map({ IndexPath(row: $0, section: 0) })

        if vm.isExpand {
            vm.isExpand = false
            
            updatedIndexPaths.reversed().forEach({ shownChaptersVMs.remove(at: $0.row) })
            tableView.deleteRows(at: updatedIndexPaths, with: .automatic)
            tableView.reloadRows(at: [indexPath], with: .automatic)
        } else {
            vm.isExpand = true
            shownChaptersVMs.insert(contentsOf: vm.chaptersModels, at: (indexPath.row + 1))
            tableView.insertRows(at: updatedIndexPaths, with: .automatic)
            tableView.reloadRows(at: [indexPath], with: .automatic)
        }
    }
    
    public func tableView(_ tableView:UITableView, heightForRowAt indexPath:IndexPath) -> CGFloat {
        return 53.0
    }
}
