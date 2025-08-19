//
//  QuizOptionsView.swift
//  ManenoUI
//
//  Created by Evgeniya on 18.02.2022.
//

import Foundation
import UIKit

public protocol QuizOptionsViewDelegate: AnyObject {
    func numberOfItems(for optionsView: QuizOptionsView) -> Int
    func didSelect(for optionsView: QuizOptionsView, itemIndex: Int)
    func isSelected(for optionsView: QuizOptionsView, itemIndex: Int) -> Bool
    func title(for optionsView: QuizOptionsView, itemIndex: Int) -> String
    func canSelect(for optionsView: QuizOptionsView, itemIndex: Int) -> Bool
    func isCorrect(for optionsView: QuizOptionsView, itemIndex: Int) -> Bool
}

public class QuizOptionsView: UIView {
    private let headerLabel = UILabel()
    private let subheaderLabel = UILabel()
    
    private let verticalStackView = UIStackView()
    private let contentStackView = UIStackView()
    private let textStackView = UIStackView()
    var isPhone: Bool = false
    
    var is4Inches = UIDevice.IS_4_INCHES()
    
    enum Constants: Equatable {
        case device(iphone: Bool)
        
        var horizontalSpacing: CGFloat {
            return self == .device(iphone: true) ? 8.0 : 16.0
        }
        
        var verticalSpacing: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 24.0
        }
        
        var textToOptionsSpacing: CGFloat {
            return self == .device(iphone: true) ? 20.0 : 56.0
        }
        
        var optionViewHeight: CGFloat {
            return self == .device(iphone: true) ? 65.0 : 110.0
        }
        
        static var optionViewHeightSE: CGFloat = 45.0
        static var headerLabelHeight: CGFloat = 35.0
        static var subheaderLabelHeight: CGFloat = 20.0
    }
    
    public weak var delegate: QuizOptionsViewDelegate? {
        didSet {
            reload()
        }
    }
    
    public var title: String? {
        set { headerLabel.text = newValue }
        get { headerLabel.text }
    }
    
    public var subtitle: String? {
        set { subheaderLabel.text = newValue }
        get { subheaderLabel.text }
    }
    
    public var numberOfOptionsInRow = 2 {
        didSet {
            reload()
        }
    }
    public var numberOfRows: Int {
        guard let delegate = delegate else {
            return 0
        }
        
        let totalNumberOfSteps = delegate.numberOfItems(for: self)
        let numberOfRows = (Double(totalNumberOfSteps) / Double(numberOfOptionsInRow)).rounded(.up)
        return Int(numberOfRows)
    }
    public lazy var customRowHeight: CGFloat = {
        is4Inches ? Constants.optionViewHeightSE : Constants.device(iphone: isPhone).optionViewHeight
    }()

    public override var intrinsicContentSize: CGSize {
        let optionSize = QuizOptionView.Constants.device(iphone: isPhone).size
        let width = optionSize.width * CGFloat(numberOfOptionsInRow) + (CGFloat(numberOfOptionsInRow) * Constants.device(iphone: isPhone).horizontalSpacing)
        
        let textHeight = subheaderLabel.font.lineHeight + headerLabel.font.lineHeight * 2 + Constants.device(iphone: isPhone).textToOptionsSpacing
                                                                                                             
        let height = optionSize.height * CGFloat(numberOfRows) + (CGFloat(numberOfRows) * Constants.device(iphone: isPhone).verticalSpacing) + textHeight
        return CGSize(width: width, height: height)
    }

    public init(isPhone: Bool) {
        self.isPhone = isPhone
        super.init(frame: .zero)
        setup()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        backgroundColor = .clear
        setupLabels()
        contentStackView.addArrangedSubview(verticalStackView)
        setupAppearance()
        setupStackView()
    }
    
    private func setupStackView() {
        contentStackView.axis      = .vertical
        contentStackView.spacing   = Constants.device(iphone: isPhone).verticalSpacing
        contentStackView.distribution = .fillProportionally
        contentStackView.alignment = .fill
        addSubview(contentStackView)
        contentStackView.pinToSuperview()
        verticalStackView.axis      = .vertical
        verticalStackView.spacing   = Constants.device(iphone: isPhone).verticalSpacing
        verticalStackView.distribution = .equalSpacing
        verticalStackView.alignment = .trailing
     
    }
    
    private func setupAppearance() {
        headerLabel.font          = isPhone ? (is4Inches ? ManenoTextStyle.paragraphBold2.font : ManenoTextStyle.subheading3.font) : ManenoTextStyle.heading4.font
        headerLabel.textColor     = .v2_manenoTextPrimary
        
        subheaderLabel.font          = isPhone ? (is4Inches ? ManenoTextStyle.paragraph6.font : ManenoTextStyle.paragraph6.font) : ManenoTextStyle.paragraph4.font
        subheaderLabel.textColor     = .v2_manenoTextPrimary
    }
    
    public func setupLabels() {
        textStackView.axis         = .vertical
        textStackView.spacing      = Constants.device(iphone: isPhone).verticalSpacing
        textStackView.distribution = .fillProportionally
        textStackView.alignment = .fill
        headerLabel.numberOfLines = 0
        textStackView.addArrangedSubview(headerLabel)
        headerLabel.translatesAutoresizingMaskIntoConstraints = false
        headerLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: Constants.headerLabelHeight).isActive = true
        headerLabel.setContentHuggingPriority(.required, for: .vertical)
       

        subheaderLabel.numberOfLines = 0
        textStackView.addArrangedSubview(subheaderLabel)
        
        subheaderLabel.translatesAutoresizingMaskIntoConstraints = false
        subheaderLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: Constants.subheaderLabelHeight).isActive = true
        subheaderLabel.setContentHuggingPriority(.required, for: .vertical)

        contentStackView.addArrangedSubview(textStackView)
    }
    
    public func reload() {
        verticalStackView.arrangedSubviews.forEach({ $0.removeFromSuperview() })
        verticalStackView.alignment = .fill
        guard let delegate = delegate else {
            return
        }
        var index = 0
        let totalNumberOfSteps = delegate.numberOfItems(for: self)
        for _ in 0..<Int(numberOfRows) {
            let horizontalStackView = UIStackView()
            horizontalStackView.axis      = .horizontal
            horizontalStackView.alignment = .fill
            horizontalStackView.spacing   = is4Inches ? 4.0 : Constants.device(iphone: isPhone).horizontalSpacing
            horizontalStackView.distribution = .fillEqually
            
            for _ in 0..<numberOfOptionsInRow {
                guard index < totalNumberOfSteps else {
                    let blankView = UIView(frame: .zero)
                    blankView.translatesAutoresizingMaskIntoConstraints = false
                    horizontalStackView.addArrangedSubview(blankView)
                    break
                }
                let quizView = QuizOptionView(isPhone: isPhone, customCellHeight: customRowHeight)
                let title = delegate.title(for: self, itemIndex: index)
                quizView.text = title
                quizView.index = index
                quizView.didTapped = { [weak quizView, weak self] in
                    guard let s = self, let quizView = quizView, s.delegate?.canSelect(for: s, itemIndex: quizView.index) == true else { return }
                    s.delegate?.didSelect(for: s, itemIndex: quizView.index)
                    if let isSelected = s.delegate?.isSelected(for: s, itemIndex: quizView.index) {
                        quizView.isSelected = isSelected
                    }
                    if let isCorrect = s.delegate?.isCorrect(for: s, itemIndex: quizView.index) {
                        quizView.isCorrect = isCorrect
                    }
                }
                
                let isSelected = delegate.isSelected(for: self, itemIndex: quizView.index)
                let isCorrect = delegate.isCorrect(for: self, itemIndex: quizView.index)
                quizView.isSelected = isSelected
                quizView.isCorrect = isCorrect


                horizontalStackView.addArrangedSubview(quizView)
                quizView.translatesAutoresizingMaskIntoConstraints = false
                quizView.heightAnchor.constraint(greaterThanOrEqualToConstant: customRowHeight).isActive = true
                quizView.setContentHuggingPriority(.required, for: .vertical)
                index += 1
            }
            
            verticalStackView.addArrangedSubview(horizontalStackView)
        }
        setupAppearance()
    }
}
