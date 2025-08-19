//
//  QuizProgressBarView.swift
//  ManenoUI
//
//  Created by Evgeniya on 18.02.2022.
//

import UIKit

public protocol QuizProgressBarVieDelegate: AnyObject {
    func numberOfItems(for progressBarView: QuizProgressBarView) -> Int
    func status(for progressBarView: QuizProgressBarView, itemNumber: Int) -> QuizProgressView.Status
}

public class QuizProgressBarView: UIView {
    private let stackView = UIStackView()
    private let titleLabel = UILabel()
    private let countLabel = UILabel()
    
    enum Constants: Equatable {
        case device(iphone: Bool)
        static let leadingSpace: CGFloat = 5
        var progressHeight: CGFloat {
            return self == .device(iphone: true) ? 16.0 : 32.0
        }
        var stackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 8.0 : 16.0
        }
        
    }
    
    public var isPhone = UIDevice.current.userInterfaceIdiom == .phone

    public weak var delegate: QuizProgressBarVieDelegate? {
        didSet {
            reload()
        }
    }
    
    public var title: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        backgroundColor = .clear
        setupLabels()
        setupProgressBar()
    }
    
    private func setupLabelsAppearance() {
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font = isPhone ? ManenoTextStyle.paragraph5.font : ManenoTextStyle.paragraph4.font
        countLabel.textColor = .v2_manenoTextPrimary
        countLabel.font = isPhone ? ManenoTextStyle.subheading2.font : ManenoTextStyle.subheading1.font
    }
    
    private func setupLabels() {
        setupLabelsAppearance()
        
        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.topAnchor.constraint(equalTo: topAnchor).isActive = true
        titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.leadingSpace).isActive = true
        
        addSubview(countLabel)

        countLabel.translatesAutoresizingMaskIntoConstraints = false
        countLabel.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor).isActive = true
        countLabel.leadingAnchor.constraint(equalTo: titleLabel.trailingAnchor, constant: Constants.leadingSpace).isActive = true
    }
    
    private func setupProgressBar() {
        stackView.axis      = .horizontal
        stackView.spacing   = Constants.device(iphone: isPhone).stackViewSpacing
        stackView.distribution = .fillEqually
        
        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.leadingSpace).isActive = true
        stackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        stackView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).progressHeight).isActive = true
        stackView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor).isActive = true
    }
    
    public func reload() {
        stackView.arrangedSubviews.forEach({ $0.removeFromSuperview() })
        guard let delegate = delegate else {
            return
        }
        let totalNumberOfSteps = delegate.numberOfItems(for: self)
        var currentStep = 0
        for i in 1...totalNumberOfSteps {
            let progressView = QuizProgressView()
            let status = delegate.status(for: self, itemNumber: i)
            progressView.status = status
            if status == .inProgress {
                currentStep = i
            }
            stackView.addArrangedSubview(progressView)
        }
        countLabel.text = "\(currentStep)/\(totalNumberOfSteps)"
        setupLabelsAppearance()
    }
}
