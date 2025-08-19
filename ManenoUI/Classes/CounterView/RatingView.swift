//
//  RatingView.swift
//  ManenoUI
//
//  Created by Evgeniya on 08.09.2021.
//

import UIKit


extension PopupResultQuizView: UICollectionViewDelegate {
}

public class RatingView: UIView {
    private let style = ManenoTextStyle.paragraph2
    private let verticalStackView = UIStackView()
    private let titleLabel = UILabel()
    private let stackView = UIStackView()
    
    public var rating: Int {
        return stackView.arrangedSubviews.filter({ ($0 as! UIButton).isSelected }).count
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    public var text: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public override var intrinsicContentSize: CGSize {
        let lineHeght = style.font.lineHeight
        let height = lineHeght + verticalStackView.spacing + rateButton().frame.size.height
        return CGSize(width: stackView.bounds.width, height: height)
    }
    
    private func setupUI() {
        for _ in 0..<5 {
            let rateBtn = rateButton()
            rateBtn.isSelected = true
            rateBtn.addTarget(self, action: #selector(btnDidTapped(_:)), for: .touchUpInside)
            stackView.addArrangedSubview(rateBtn)
        }
        
        stackView.distribution = .fillEqually
        stackView.axis         = .horizontal
        stackView.spacing      = 24.0
        
        titleLabel.text      = "Please rate this book:"
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = style.font
        
        verticalStackView.spacing   = 18.0
        verticalStackView.axis      = .vertical
        verticalStackView.alignment = .center
        
        verticalStackView.addArrangedSubview(titleLabel)
        verticalStackView.addArrangedSubview(stackView)
        
        addSubview(verticalStackView)
        verticalStackView.translatesAutoresizingMaskIntoConstraints = false
        
        verticalStackView.pinToSuperview()
    }
    
    @objc private func btnDidTapped(_ sender: UIButton) {
        let isSelected = !sender.isSelected
        guard let index = stackView.arrangedSubviews.firstIndex(of: sender) else { return }
        for i in 0..<stackView.arrangedSubviews.count {
            guard let btn = stackView.arrangedSubviews[i] as? UIButton else { continue }
            if i <= index {
                btn.isSelected = true
            } else {
                btn.isSelected = false
            }
        }
        sender.isSelected = isSelected
    }
    
    private func rateButton() -> UIButton {
        let rateButton = UIButton(frame: CGRect(origin: .zero, size: CGSize(width: 30, height: 30)))
        rateButton.setImage(UIImage.TipsPopup.starSelected, for: .selected)
        rateButton.setImage(UIImage.TipsPopup.starDeselected, for: .normal)
        return rateButton
    }
}
