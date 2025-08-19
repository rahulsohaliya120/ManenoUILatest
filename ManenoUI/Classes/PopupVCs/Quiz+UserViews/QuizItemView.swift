//
//  QuizItemView.swift
//  ManenoUI
//
//  Created by Evgeniya on 19.12.2021.
//

import UIKit

public class QuizItemView: UIView {
    private let textStackView = UIStackView()
    private let titleStackView = UIStackView()
    
    private let contentView   = UIView()
    private let arrowView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 86, height: 60)))
    private let imageView     = UIImageView()
    private let titleLabel    = UILabel()
    private let subtitleLabel = UILabel()
    
    enum Constants {
        static let contentInsets = UIEdgeInsets(top: 12, left: 18, bottom: 18, right: 28)
        static let cornerRadius: CGFloat = 18.0
        static let titleStyle = ManenoTextStyle.subheading1
        static let subtitleStyle = ManenoTextStyle.paragraphBold1
    }
    public enum ArrowDirection {
        case left
        case right
    }
    
    public var arrowDirection: ArrowDirection = .left
    
    public var image: UIImage? {
        set { imageView.image = newValue }
        get { imageView.image }
    }
    
    public var title: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public var subtitle: String? {
        set { subtitleLabel.text = newValue }
        get { subtitleLabel.text }
    }
    
    public var bgColor: UIColor? {
        didSet {
            contentView.backgroundColor = bgColor
            arrowView.backgroundColor   = bgColor
        }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        bgColor = .v2_manenoWhite
        
        setupContentView()
        setupArrowView()
        
        setupMask()
        setupLabels()
        setupStackView()
    }
    
    private func setupStackView() {
        titleStackView.axis         = .horizontal
        titleStackView.distribution = .fillProportionally
        titleStackView.spacing      = 28.0
        
        textStackView.axis         = .vertical
        textStackView.distribution = .fillProportionally
        textStackView.spacing      = 10.0
        
        contentView.addSubview(textStackView)
        textStackView.translatesAutoresizingMaskIntoConstraints = false
        textStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.contentInsets.top).isActive = true
        textStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Constants.contentInsets.bottom).isActive = true
        textStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.contentInsets.left).isActive = true
        textStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: Constants.contentInsets.right).isActive = true
    }
    
    private func setupLabels() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = Constants.titleStyle.font
        
        titleStackView.addArrangedSubview(imageView)
        titleStackView.addArrangedSubview(titleLabel)
        textStackView.addArrangedSubview(titleStackView)

        subtitleLabel.numberOfLines = 0
        subtitleLabel.textColor     = .v2_manenoTextPrimary
        subtitleLabel.font          = Constants.subtitleStyle.font
        textStackView.addArrangedSubview(subtitleLabel)
    }
    
    private func setupContentView() {
        contentView.layer.cornerRadius = Constants.cornerRadius
        contentView.backgroundColor = bgColor
        addSubview(contentView)
        
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        contentView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        contentView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }
    
    private func setupArrowView() {
        arrowView.addShadow()
        arrowView.backgroundColor = bgColor
        addSubview(arrowView)
        
        arrowView.translatesAutoresizingMaskIntoConstraints = false
        arrowView.heightAnchor.constraint(equalToConstant: 27.0).isActive = true
        arrowView.widthAnchor.constraint(equalToConstant: 63.0).isActive = true
        arrowView.topAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -1).isActive = true
        arrowView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        
        //if left
        arrowView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.cornerRadius).isActive = true
    }
    
    private func setupMask() {
        let arrowPath = UIBezierPath.popupsPath(for: arrowView.bounds.size, type: UIBezierPath.PopupType.quizArrow)
        
        let shapeMask  = CAShapeLayer()
        shapeMask.path = arrowPath.cgPath
        shapeMask.frame = arrowView.bounds
        arrowView.layer.mask = shapeMask
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        setupMask()
    }
}
