//
//  File.swift
//  ManenoUI
//
//  Created by Evgeniya on 12.12.2021.
//

import Foundation
import UIKit

public class ChallengeModel {
    public var userURL: URL?
    public var userName: String
    public var isChallenged = false
    public var buttonTitles: (String, String)
    public var parameters = [String : String]() //set here any parameters you need to identifier the user.
    
    public init(userName: String, userURL: URL?, isChallenged: Bool) {
        self.userURL  = userURL
        self.userName = userName
        self.isChallenged = isChallenged
        self.buttonTitles = ("Challege", "Unchallege")
    }
}

public protocol ChallengeListVCDelegate: AnyObject {
    func didSelect(_ listVC: ChallengeListVC, model: ChallengeModel)
}

public class ChallengeListVC: UIViewController {
    private let headerView    = UIView()
    private let imageView     = UIImageView()
    
    private let titleLabel    = UILabel()
    private let subtitleLabel = UILabel()
    
    private let stackView     = UIStackView()
    
    fileprivate let backgroundView = UIVisualEffectView(effect: UIBlurEffect(style: .dark))
    fileprivate let popupContainer = UIView()
    fileprivate var containerHeightConstraint: NSLayoutConstraint?
    fileprivate var containerWidthConstraint: NSLayoutConstraint?

    private let tableView = UITableView(frame: .zero)
    fileprivate let closeButton = RoundedButton(frame: CGRect(origin: .zero,
                                                              size: CGSize(width: 40, height: 40)))

    public weak var delegate: ChallengeListVCDelegate?
    public var friendsVMs = [ChallengeModel]() {
        didSet {
            self.tableView.reloadData()
        }
    }
    
    public var headerTitle: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    public var headerSubtitle: String? {
        set { subtitleLabel.text = newValue }
        get { subtitleLabel.text }
    }
    public var headerImage: UIImage? {
        set { imageView.image = newValue }
        get { imageView.image }
    }
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        
        setupBackgroundView()
        setupContainerView()
        setupTableView()
        setupCloseButton()
        setupHeader()
    }
    
    private func setupBackgroundView() {
        view.backgroundColor = .clear
        view.addSubview(backgroundView)
        
        backgroundView.layer.opacity = 0.3
        backgroundView.translatesAutoresizingMaskIntoConstraints = false
        backgroundView.leftAnchor.constraint(equalTo: view.leftAnchor).isActive = true
        backgroundView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true

        backgroundView.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        backgroundView.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
    }
    
    private func setupCloseButton() {
        let closeImage = UIImage.Colored.manenoClose?.withRenderingMode(.alwaysTemplate)
        closeButton.showShadow = true
        closeButton.backgroundColor = .v2_manenoWhite
        closeButton.setImage(closeImage, for: .normal)
        closeButton.tintColor = .v2_manenoBlueDark

        popupContainer.addSubview(closeButton)
        closeButton.translatesAutoresizingMaskIntoConstraints = false

        closeButton.heightAnchor.constraint(equalToConstant: 42.0).isActive = true
        closeButton.widthAnchor.constraint(equalToConstant: 42.0).isActive = true
        closeButton.trailingAnchor.constraint(equalTo: popupContainer.trailingAnchor, constant: -24).isActive = true
        closeButton.topAnchor.constraint(equalTo: popupContainer.topAnchor, constant: 24).isActive = true
        closeButton.addTarget(self, action:  #selector(hidePopup), for: .touchUpInside)
    }
    
    private func setupHeader() {
        stackView.axis      = .vertical
        stackView.alignment = .leading
        stackView.spacing   = 8.0
        
        headerView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.centerYAnchor.constraint(equalTo: headerView.centerYAnchor).isActive = true
        stackView.leadingAnchor.constraint(equalTo: headerView.leadingAnchor,
                                           constant: 30.0).isActive = true
        
        titleLabel.font = ManenoTextStyle.heading3.font.scaled()
        titleLabel.textColor = UIColor.dynamicColor(lightColor: .v2_manenoTextPrimary,
                                                    darkColor: .v2_manenoWhite)
        stackView.addArrangedSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        subtitleLabel.font = ManenoTextStyle.paragraph4.font.scaled()
        subtitleLabel.textColor = UIColor.dynamicColor(lightColor: .v2_manenoTextPrimary,
                                                    darkColor: .v2_manenoWhite)
        stackView.addArrangedSubview(subtitleLabel)
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let imageWidth: CGFloat = 120.0
        imageView.layer.cornerRadius = imageWidth / 2
        imageView.layer.borderWidth = 5.0
        imageView.layer.borderColor = UIColor.v2_manenoWhite.cgColor
        imageView.clipsToBounds = true
        imageView.addShadow()
        
        headerView.addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        imageView.heightAnchor.constraint(equalToConstant: imageWidth).isActive = true
        imageView.widthAnchor.constraint(equalToConstant: imageWidth).isActive = true
        imageView.centerYAnchor.constraint(equalTo: headerView.centerYAnchor).isActive = true
        imageView.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -120.0).isActive = true
        stackView.trailingAnchor.constraint(greaterThanOrEqualTo: imageView.leadingAnchor,
                                            constant: -10.0).isActive = true

        
        headerView.frame = CGRect(origin: .zero,
                                  size: CGSize(width: tableView.frame.width, height: 176.0))
        tableView.tableHeaderView = headerView
    }
    
    private func setupTableView() {
        tableView.backgroundColor = .clear
                
        popupContainer.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        tableView.leadingAnchor.constraint(equalTo: popupContainer.leadingAnchor).isActive   = true
        tableView.trailingAnchor.constraint(equalTo: popupContainer.trailingAnchor).isActive = true
        tableView.bottomAnchor.constraint(equalTo: popupContainer.bottomAnchor).isActive     = true
        tableView.topAnchor.constraint(equalTo: popupContainer.topAnchor).isActive = true
        
        let identifier = String(describing: ChallengeCell.self)
        let bundle = Bundle(for: ManenoUI.self)
        bundle.loadNibNamed(identifier, owner: self, options: nil)
        tableView.register(ChallengeCell.self, forCellReuseIdentifier: identifier)
        tableView.register(UINib(nibName: identifier, bundle: bundle), forCellReuseIdentifier: identifier)
        
        tableView.alwaysBounceVertical = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.contentInsetAdjustmentBehavior = .never
        tableView.separatorStyle = .none
    }
    
    private func setupContainerView() {
        popupContainer.backgroundColor = UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight,
                                                              darkColor: .v2_manenoGreyDark2)
        popupContainer.layer.cornerRadius = 16.0
        view.addSubview(popupContainer)
        popupContainer.translatesAutoresizingMaskIntoConstraints = false
        let popupSize = self.preferredContentSize
        containerWidthConstraint = popupContainer.widthAnchor.constraint(equalToConstant: popupSize.width)
        containerWidthConstraint!.isActive = true
        
        containerHeightConstraint = popupContainer.heightAnchor.constraint(equalToConstant: popupSize.height)
        containerHeightConstraint!.isActive = true

        popupContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        popupContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
    }
    
    @objc public func hidePopup() {
        dismiss(animated: true, completion: nil)
    }
}

extension ChallengeListVC: UITableViewDataSource {
    public func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    public func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return friendsVMs.count
    }
    
    public func tableView(_ tableView:UITableView, cellForRowAt indexPath:IndexPath) -> UITableViewCell {
        let cellViewModel = friendsVMs[indexPath.row]
        let identifier = String(describing: ChallengeCell.self)
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier) as! ChallengeCell
        cell.text         = cellViewModel.userName
        cell.isChallenged = cellViewModel.isChallenged
        cell.userURL      = cellViewModel.userURL
        cell.buttonTitles = cellViewModel.buttonTitles
        
        cell.onChallengeTapped = { [weak self, weak cellViewModel] in
            guard let s = self else { return }
            cellViewModel?.isChallenged = true
            s.tableView.reloadRows(at: [indexPath], with: .none)
            
        }
        
        cell.onUnchallengeTapped = { [weak self, weak cellViewModel] in
            guard let s = self else { return }
            cellViewModel?.isChallenged = false
            s.tableView.reloadRows(at: [indexPath], with: .none)
        }

        return cell
    }
}

extension ChallengeListVC: UITableViewDelegate {
    public func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cellVM = friendsVMs[indexPath.row]
        delegate?.didSelect(self, model: cellVM)
    }
    
    public func tableView(_ tableView:UITableView, heightForRowAt indexPath:IndexPath) -> CGFloat {
        return 106.0
    }
}
