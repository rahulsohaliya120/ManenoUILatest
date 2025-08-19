//
//  SlotTextField.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 10.11.2023.
//

import Foundation
import UIKit

public protocol SlotTextFieldDelegate: AnyObject {
    func didUserFinishEnter(the text: String)
    func incompleteResult()
}

public class SlotTextField: UITextField {
    /// The default character placed in the text field slots
    public var slotDefaultCharacter = ""
    /// The default background color of the text field slots before entering a character
    public var slotBackgroundColor: UIColor = .white
    /// The default background color of the text field slots after entering a character
    public var slotFilledBackgroundColor: UIColor = .white
    /// The default corner raduis of the text field slots
    public var slotCornerRaduis: CGFloat = 16
    /// The default border color of the text field slots before entering a character
    public var slotDefaultBorderColor: UIColor = .v2_manenoBlueLight
    /// The border color of the text field slots after entering a character
    public var slotFilledBorderColor: UIColor = .v2_manenoBlueLight
    /// The default border width of the text field slots before entering a character
    public var slotDefaultBorderWidth: CGFloat = 2
    /// The border width of the text field slots after entering a character
    public var slotFilledBorderWidth: CGFloat = 3
    /// The default text color of the text
    public var slotTextColor: UIColor = .v2_manenoTextPrimary
    /// The default font of the text
    public var slotFont: UIFont = ManenoTextStyle.button1.font

    public weak var slotDelegate: SlotTextFieldDelegate?

    private var isConfigured = false
    private var digitLabels = [UILabel]()
    private lazy var tapRecognizer: UITapGestureRecognizer = {
        let recognizer = UITapGestureRecognizer()
        recognizer.addTarget(self, action: #selector(becomeFirstResponder))
        return recognizer
    }()

    public func configure(with slotCount: Int) {
        guard isConfigured == false else { return }
        isConfigured.toggle()
        configureTextField()

        let labelsStackView = createLabelsStackView(with: slotCount)
        addSubview(labelsStackView)
        addGestureRecognizer(tapRecognizer)
        NSLayoutConstraint.activate([
            labelsStackView.topAnchor.constraint(equalTo: topAnchor),
            labelsStackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            labelsStackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            labelsStackView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    public func showErrorHighlight() {
        slotFilledBorderColor = .v2_manenoRed2
        updateBoarder()
    }

    public func clearErrorHighlight() {
        slotFilledBorderColor = .v2_manenoBlueLight
        updateBoarder()
    }

    public func clearField() {
        text = nil
        digitLabels.forEach { currentLabel in
            currentLabel.text = slotDefaultCharacter
            currentLabel.layer.borderWidth = slotDefaultBorderWidth
            currentLabel.layer.borderColor = slotDefaultBorderColor.cgColor
            currentLabel.backgroundColor = slotBackgroundColor
        }
    }
    /// Use this func to set the text in the code
    public func setText(_ text: String) {
        let characters = Array(text)
        for i in 0 ..< characters.count {
            if digitLabels.indices.contains(i) {
                digitLabels[i].text = String(characters[i])
            }
        }
    }

    private func updateBoarder() {
        digitLabels.forEach { currentLabel in
            currentLabel.layer.borderWidth = slotFilledBorderWidth
            currentLabel.layer.borderColor = slotFilledBorderColor.cgColor
            currentLabel.backgroundColor = slotFilledBackgroundColor
        }
    }

    public override func firstRect(for range: UITextRange) -> CGRect {
        return .zero
    }
}

// MARK: - PRIVATE METHODS
//
private extension SlotTextField {
    func configureTextField() {
        tintColor = .clear
        textColor = .clear
        keyboardType = .asciiCapable
        borderStyle = .none
        addTarget(self, action: #selector(textDidChange), for: .editingChanged)
    }

    func createLabelsStackView(with count: Int) -> UIStackView {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        stackView.spacing = slotCornerRaduis / 2
        for _ in 1 ... count {
            let label = createLabel()
            stackView.addArrangedSubview(label)
            NSLayoutConstraint.activate([
                label.widthAnchor.constraint(equalTo: stackView.heightAnchor)
            ])
            digitLabels.append(label)
        }
        return stackView
    }

    func createLabel() -> UILabel {
        let label = UILabel()
        label.backgroundColor = slotBackgroundColor
        label.layer.cornerRadius = slotCornerRaduis
        label.layer.borderWidth = slotDefaultBorderWidth
        label.layer.borderColor = slotDefaultBorderColor.cgColor
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.textColor = slotTextColor
        label.font = slotFont
        label.isUserInteractionEnabled = true
        label.layer.masksToBounds = true
        label.text = slotDefaultCharacter
        return label
    }

    @objc
    func textDidChange() {
        guard let text = self.text, text.count <= digitLabels.count else { return }
        for labelIndex in 0 ..< digitLabels.count {
            let currentLabel = digitLabels[labelIndex]
            if labelIndex < text.count {
                let index = text.index(text.startIndex, offsetBy: labelIndex)
                currentLabel.text = isSecureTextEntry ? "✱" : String(text.uppercased()[index])
                currentLabel.layer.borderWidth = slotFilledBorderWidth
                currentLabel.layer.borderColor = slotFilledBorderColor.cgColor
                currentLabel.backgroundColor = slotFilledBackgroundColor
            } else {
                currentLabel.text = slotDefaultCharacter
                currentLabel.layer.borderWidth = slotDefaultBorderWidth
                currentLabel.layer.borderColor = slotDefaultBorderColor.cgColor
                currentLabel.backgroundColor = slotBackgroundColor
            }
        }

        if text.count == digitLabels.count {
            slotDelegate?.didUserFinishEnter(the: text)
        } else {
            slotDelegate?.incompleteResult()
        }
    }
}
