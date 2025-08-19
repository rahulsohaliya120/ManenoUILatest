//
//  PlainBorderedView.swift
//  ManenoUI
//
//  Created by Evgeniya on 28.04.2022.
//

import UIKit

public class PlainBorderedView: UIView {
    private let textLabel = UILabel()
    
    private let button = UIButton()
    
    public var textFont: UIFont {
        set { textLabel.font = newValue }
        get { textLabel.font }
    }
    
    private enum Constants {
        static let contentInset = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
    }
    
    public var text: String? {
        set { textLabel.text = newValue }
        get { textLabel.text }
    }
    
    public override var intrinsicContentSize: CGSize {
        get {
            let textWidth = textLabel.calculateSize().width + Constants.contentInset.left + Constants.contentInset.right
            return CGSize(width: textWidth, height: textFont.lineHeight + Constants.contentInset.top + Constants.contentInset.bottom)
        }
    }
    public init() {
        super.init(frame: CGRect(origin: .zero, size: CGSize(width: 150, height: 40)))
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        setupText()
        setupButton()
        
        layer.borderWidth = 2.0
        layer.borderColor = UIColor.white.cgColor
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = frame.height / 2
    }
    
    private func setupText() {
        textLabel.font = ManenoTextStyle.subheading3.font
        textLabel.textColor = .white
        textLabel.textAlignment = .center
        addSubview(textLabel)
        textLabel.pinToSuperview()
    }
    
    private func setupButton() {
        button.setTitle(nil, for: .normal)
        addSubview(button)
        button.pinToSuperview()
    }
    
    public func addTarget(_ target: AnyObject?, action: Selector) {
        button.addTarget(target, action: action, for: .touchUpInside)
    }
}
