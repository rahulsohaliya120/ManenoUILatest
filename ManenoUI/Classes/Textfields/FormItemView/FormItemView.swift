//
//  FormItemView.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 26.07.2021.
//

import Foundation
import ManenoAccessibility
import UIKit

public protocol FormItemViewDelegate: UITextFieldDelegate {
    //Not requried for now but maybe in future
}

public class FormItemView: UIView {
    enum Constants {
        static let textviewStackSpacing: CGFloat  = 10.0
        static let topTitleOffset: CGFloat        = 8.0
        static let leadingTitleOffset: CGFloat    = 7.0
        
        static func labelFont() -> UIFont {
            return ManenoTextStyle.paragraph5.font.scaled()
        }
        static func textFieldHeight() -> CGFloat {
            let minHeight = 60.0
            let calculatedHeight = labelFont().lineHeight + 18.0 * 2
            return max(minHeight, calculatedHeight)
        }
    }
    private let accessibilityHandler = AccessibilityHandler()
    private var textFieldWidthConstraint: NSLayoutConstraint?
    private var textFieldHeightConstraint: NSLayoutConstraint?
    let stackView: UIStackView
    let textFieldContainer: UIView
    let textField: UITextField
    let titleLabel: UILabel
    let errorView: ValidationErrorView
    var autoSuggestionStack: UIStackView?

    public var maxNumberOfSuggested = 1
    public var textFieldWidth: CGFloat? {
        didSet {
            guard let customTextFieldWidth = textFieldWidth else { return }
            textFieldWidthConstraint?.constant = customTextFieldWidth
        }
    }
    
    public var textFieldHeight: CGFloat? {
        didSet {
            guard let customTextFieldHeight = textFieldHeight else { return }
            textFieldHeightConstraint?.constant = customTextFieldHeight
        }
    }
   
    public var titleFont: UIFont? {
        didSet {
            titleLabel.font = titleFont
        }
    }
    
    public var errorIconHeight: CGFloat? {
        didSet {
            errorView.errorIconHeight = errorIconHeight
        }
    }
    
    public var errorHeight: CGFloat? {
        didSet {
            updatErrorLayouts()
        }
    }
    
    public var validator: ValidatorConvertible? {
        didSet {
            configure()
        }
    }
    
    public var formatter: TextFieldFormatable? {
        didSet {
            configure()
        }
    }
    
    public var configuration: FormItemConfiguration? {
        didSet {
            configure()
        }
    }
    
    public var customPlaceholderFont: UIFont? {
        didSet {
            textField.font = customPlaceholderFont
            configure()
        }
    }
        
    public var notFormattedText: String? {
        formatter?.sourceTextOrNil(text)
    }
    
    public var text: String? {
        didSet {
            textField.text = text
            //validate only if it became valid
            if isValid() {
                validate()
            }
        }
    }
    
    public func isValid() -> Bool {
        guard let validator = validator else {
            return true
        }
        do {
            _ = try validator.validated(self.textField.text)
            return true
        } catch _ {
            return false
        }
    }
    
    public func validate() {
        guard let validator = validator else {
            errorMessage = nil
            return
        }
        do {
            _ = try validator.validated(self.textField.text)
            errorMessage = nil
        } catch let error {
            errorMessage = (error as! ValidationError).message
        }
    }

    public var onTextDidChangeByUser: ((String?) -> Void)?
    public var onValidDidChange: ((Bool) -> Void)?
    
    public weak var delegate: FormItemViewDelegate? {
        didSet {
            if let phoneTF = textField as? PhoneItemProtocol {
                phoneTF.phoneItemDelegate = delegate
            }
        }
    }
   
    public var errorMessage: String? {
        didSet {
            updateTextFieldWithCurrentValidationState()
            guard let message = errorMessage else {
                errorView.isHidden = true
                onValidDidChange?(isValid())
                return
            }
            errorView.isHidden = false
            errorView.errorFont = titleFont
            errorView.errorMessage = message
            onValidDidChange?(isValid())
        }
    }
    
    public init(textField: UITextField, frame: CGRect, title: String) {
        stackView = UIStackView(frame: .zero)
        textFieldContainer = UIView(frame: .zero)
        titleLabel = UILabel(frame: .zero)
        titleLabel.text = title
        errorView = ValidationErrorView(frame: .zero)
        self.textField = textField
        super.init(frame: frame)
        textField.delegate = self
        setup()
    }
    
    public override init(frame: CGRect) {
        stackView = UIStackView(frame: .zero)
        textFieldContainer = UIView(frame: .zero)
        titleLabel = UILabel(frame: .zero)
        errorView = ValidationErrorView(frame: .zero)
        textField = BaseTextField(frame: .zero)
        super.init(frame: frame)
        textField.delegate = self
        setup()
    }
    
    public required init?(coder: NSCoder) {
        stackView = UIStackView(frame: .zero)
        textFieldContainer = UIView(frame: .zero)
        titleLabel = UILabel(frame: .zero)
        errorView = ValidationErrorView(frame: .zero)
        textField = BaseTextField(frame: .zero)
        super.init(coder: coder)
        textField.delegate = self
        setup()
    }
    
    public init(validator: ValidatorConvertible?, config: FormItemConfiguration?) {
        self.validator = validator
        self.configuration = config
        stackView = UIStackView(frame: .zero)
        textFieldContainer = UIView(frame: .zero)
        titleLabel = UILabel(frame: .zero)
        errorView = ValidationErrorView(frame: .zero)
        textField = BaseTextField(frame: .zero)
        super.init(frame: .zero)
        textField.delegate = self
        setup()
        configure()
    }
    
    public func validatedText(validationType: ValidatorTypeProtocol) throws -> String {
        guard let validator = validator else {
            return self.textField.text ?? ""
        }
        return try validator.validated(self.textField.text)
    }
    
    private func setup() {
        setContentHuggingPriority(.required, for: .vertical)
        setContentCompressionResistancePriority(.required, for: .vertical)
        
        addSubview(stackView)
        addSubview(titleLabel)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.leadingTitleOffset).isActive = true
        titleLabel.setContentHuggingPriority(.required, for: .vertical)
        titleLabel.setContentCompressionResistancePriority(.required, for: .vertical)
        titleLabel.topAnchor.constraint(equalTo: topAnchor).isActive = true
        titleLabel.bottomAnchor.constraint(equalTo: stackView.topAnchor).isActive = true
        titleLabel.font      = ManenoTextStyle.paragraphBold3.font
        titleLabel.textColor = UIColor.v2_manenoTextPrimary

        stackView.leftAnchor.constraint(equalTo: leftAnchor).isActive = true
        stackView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        stackView.axis = .vertical
        stackView.spacing = Constants.textviewStackSpacing
        stackView.alignment = .leading
        stackView.distribution = .fill
        stackView.addArrangedSubview(textFieldContainer)
        textFieldContainer.addSubview(textField)
        textFieldContainer.setContentHuggingPriority(.required, for: .vertical)
        textFieldContainer.setContentCompressionResistancePriority(.required, for: .vertical)
        textFieldWidthConstraint = textFieldContainer.widthAnchor.constraint(equalToConstant: bounds.width)
        textFieldWidthConstraint?.isActive = true
        textField.pinToSuperview()
        textField.setContentHuggingPriority(.required, for: .vertical)
        textField.setContentCompressionResistancePriority(.required, for: .vertical)
        textFieldHeightConstraint = textField.heightAnchor.constraint(equalToConstant: textFieldHeight ?? Constants.textFieldHeight())
        textFieldHeightConstraint!.isActive = true
        textField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        errorView.setContentHuggingPriority(.required, for: .vertical)
        errorView.setContentCompressionResistancePriority(.required, for: .vertical)
        
        stackView.addArrangedSubview(errorView)
        stackView.setContentHuggingPriority(.required, for: .vertical)
        stackView.setContentCompressionResistancePriority(.required, for: .vertical)
        errorView.isHidden = true
    }

    private func updateTextFieldWithCurrentValidationState() {
        guard let baseTextfield = textField as? BaseTextField else {
            return
        }
        baseTextfield.isValid = errorMessage == nil
    }

    private func setupAccessibilityManager() {
        accessibilityHandler.contentSizeDidChange = { [weak self] in
            self?.updatScaleLayouts()
        }
    }
    
    private func updatErrorLayouts() {
        errorView.widthAnchor.constraint(lessThanOrEqualTo: textField.widthAnchor, multiplier: 1).isActive = true
    }
    
    private func updatScaleLayouts() {
        let normalWidth = textFieldWidth ?? bounds.width
        textFieldWidthConstraint?.constant = normalWidth * FontMetrics.scaler
        let normalHeight = textFieldHeight ?? bounds.height
        textFieldHeightConstraint?.constant = normalHeight * FontMetrics.scaler
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        updatScaleLayouts()
        
    }
    
    private func configure() {
        guard let config = configuration else { return }
        textField.placeholder = config.placeholder
        titleLabel.text = config.title
        textField.keyboardType = config.keyboardType
        textField.returnKeyType = config.returnKeyType
        textField.textContentType = config.textContentType
        textField.isSecureTextEntry = config.secureTextEntry
        textField.autocorrectionType = config.autocorrectionType
        textField.spellCheckingType = config.spellCheckingType
        textField.autocapitalizationType = config.autocapitalizationType
        guard let placeholder = config.placeholder, let font = customPlaceholderFont else { return }
        textField.attributedPlaceholder = NSAttributedString(string: placeholder,
                                                             attributes: [NSAttributedString.Key.foregroundColor: UIColor.v2_manenoGreyMuted, NSAttributedString.Key.font : font])
        
        if formatter != nil {
            formatTextIfNeeded()
        }
    }
    
    public override func becomeFirstResponder() -> Bool {
        self.textField.becomeFirstResponder()
    }
    
    public func showSuggestions(_ suggestions: [String]?, isEmailSuffix: Bool) {
        guard let suggestions = suggestions else {
            UIView.animate(withDuration: 0.3) { [weak self] in
                self?.autoSuggestionStack?.arrangedSubviews.forEach{$0.removeFromSuperview()}
                self?.autoSuggestionStack?.isHidden = true
                self?.layoutIfNeeded()
            }
            return
        }
        
        if autoSuggestionStack == nil {
            autoSuggestionStack = UIStackView(frame: .zero)
            autoSuggestionStack?.translatesAutoresizingMaskIntoConstraints = false
            autoSuggestionStack?.spacing = 8.0
            autoSuggestionStack?.distribution = .fillProportionally
            autoSuggestionStack?.setContentHuggingPriority(.required, for: .vertical)
            autoSuggestionStack?.setContentCompressionResistancePriority(.required, for: .vertical)
            stackView.addArrangedSubview(autoSuggestionStack!)
            stackView.sendSubviewToBack(autoSuggestionStack!)
        }
        
        var suggestionButtons = [AutocompleteFormButton]()
        var maxWidth = frame.size.width
        var frame: CGRect = .zero
        for suggestion in suggestions {
            let button = AutocompleteFormButton(frame: .zero)
            button.addTarget(self, action: #selector(onTapSuggestion(_:)), for: .touchUpInside)
            button.setTitle(suggestion, for: .normal)
            button.sizeToFit()
            button.titleLabel?.sizeToFit()
            button.isEmailSuffix = isEmailSuffix
            button.setContentHuggingPriority(.required, for: .vertical)
            button.setContentCompressionResistancePriority(.required, for: .vertical)
            if suggestionButtons.count >= maxNumberOfSuggested && maxWidth < button.frame.width {
                //No more suggestions
                break
            }
            maxWidth = maxWidth - button.frame.width
            let newWidth = frame.width + button.frame.size.width + (autoSuggestionStack?.spacing ?? 0)
            guard textFieldContainer.bounds.width >= newWidth else {
                break
            }
            button.setCornerRadius()
            suggestionButtons.append(button)
            frame = CGRect(origin: .zero, size: CGSize(width: newWidth, height: button.frame.size.height))
        }
        if frame == .zero {
            autoSuggestionStack?.frame = frame
            autoSuggestionStack?.frame.origin.x = 0
        }
        
        UIView.animate(withDuration: 0.3,
                  delay: 0,
                  usingSpringWithDamping: 1,
                  initialSpringVelocity: 1,
                  options: .curveEaseOut,
                  animations: { [weak self] in
                    self?.autoSuggestionStack?.arrangedSubviews.forEach{ $0.removeFromSuperview() }
                    suggestionButtons.forEach{self?.autoSuggestionStack?.addArrangedSubview($0)}
                    self?.autoSuggestionStack?.isHidden = false
                    self?.stackView.layoutIfNeeded()
                  }, completion: nil)
    }
    
    @objc func onTapSuggestion(_ sender: AutocompleteFormButton) {
        if sender.isEmailSuffix {
            guard let prefix = (text ?? "").split(separator: "@").first else {
                return
            }
            let suffix = sender.titleLabel?.text ?? ""
            text = prefix + suffix
            showSuggestions(nil, isEmailSuffix: true)
            onTextDidChangeByUser?(text)
            return
        }
        text = sender.titleLabel?.text
        showSuggestions(nil, isEmailSuffix: true)
        onTextDidChangeByUser?(text)
    }
    
    @objc func textFieldDidChange(_ sender: UITextField) {
        text = sender.text
        formatTextIfNeeded()
        onTextDidChangeByUser?(sender.text)
    }
    
    private func formatTextIfNeeded() {
        guard let formatter = self.formatter, let tempString = text else { return }
        let formattedText = formatter.formattedText(tempString)
        text = formattedText
    }
}

extension FormItemView: UITextFieldDelegate {
    public func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        return delegate?.textFieldShouldBeginEditing?(textField) ?? true
    }

    public func textFieldDidBeginEditing(_ textField: UITextField) {
        delegate?.textFieldDidBeginEditing?(textField)
    }

    public func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        return delegate?.textFieldShouldEndEditing?(textField) ?? true
    }

    public func textFieldDidEndEditing(_ textField: UITextField) {
        if !(textField.text?.isEmpty ?? true) {
            validate()
        }
        delegate?.textFieldDidEndEditing?(textField)
        onTextDidChangeByUser?(textField.text)
    }

    public func textFieldDidEndEditing(_ textField: UITextField, reason: UITextField.DidEndEditingReason) {
        if !(textField.text?.isEmpty ?? true) {
            validate()
        }
        delegate?.textFieldDidEndEditing?(textField)
        onTextDidChangeByUser?(textField.text)
    }
    
    public func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        return delegate?.textField?(textField, shouldChangeCharactersIn: range, replacementString: string) ?? true
    }
    
    public func textFieldDidChangeSelection(_ textField: UITextField) {
        if #available(iOS 13.0, *) {
            delegate?.textFieldDidChangeSelection?(textField)
        }
    }
    
    public func textFieldShouldClear(_ textField: UITextField) -> Bool {
        return delegate?.textFieldShouldClear?(textField) ?? true
    }

    public func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        guard let delegate = delegate, delegate.textFieldShouldReturn != nil  else {
            textField.resignFirstResponder()
            return true
        }
        return delegate.textFieldShouldReturn?(textField) ?? true
    }
}

extension FormItemView {
    public static let defaultSize = CGSize(width: 264.0, height: 60.0)//to easy multiple on scaler for dynamic fonts support in future
}
