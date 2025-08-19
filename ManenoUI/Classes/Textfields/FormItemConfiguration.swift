//
//  FormItemConfiguration.swift
//  ManenoUI
//
//  Created by Yura Zabolotin on 27.07.2021.
//

import Foundation
import UIKit

public class FormItemConfiguration: NSObject {
    @objc let placeholder: String?
    @objc let title: String
    @objc let keyboardType: UIKeyboardType
    @objc let returnKeyType: UIReturnKeyType
    @objc let textContentType: UITextContentType?
    @objc let secureTextEntry: Bool
    @objc let autocorrectionType: UITextAutocorrectionType
    @objc let spellCheckingType: UITextSpellCheckingType
    @objc let autocapitalizationType: UITextAutocapitalizationType
    
    public init(placeholder: String?, title: String, keyboardType: UIKeyboardType, returnKeyType: UIReturnKeyType, textContentType: UITextContentType?, secureTextEntry: Bool, autocorrectionType: UITextAutocorrectionType, spellCheckingType: UITextSpellCheckingType, autocapitalizationType: UITextAutocapitalizationType) {
        self.placeholder = placeholder
        self.title = title
        self.keyboardType = keyboardType
        self.returnKeyType = returnKeyType
        self.textContentType = textContentType
        self.secureTextEntry = secureTextEntry
        self.autocorrectionType = autocorrectionType
        self.spellCheckingType = spellCheckingType
        self.autocapitalizationType = autocapitalizationType
        super.init()
    }
}

extension FormItemConfiguration {
    static let nameConfig = FormItemConfiguration(placeholder: "Name",
                                                  title: "Name",
                                                  keyboardType: .alphabet,
                                                  returnKeyType: .done,
                                                  textContentType: .familyName,
                                                  secureTextEntry: false,
                                                  autocorrectionType: .no,
                                                  spellCheckingType: .no,
                                                  autocapitalizationType: .none)
    
    static let emailConfig = FormItemConfiguration(placeholder: "Email@exampple.com",
                                                   title: "Email",
                                                   keyboardType: .emailAddress,
                                                   returnKeyType: .done,
                                                   textContentType: .emailAddress,
                                                   secureTextEntry: false,
                                                   autocorrectionType: .no,
                                                   spellCheckingType: .no,
                                                   autocapitalizationType: .none)
    
    static let passwordConfig = FormItemConfiguration(placeholder: "Password",
                                                      title: "Password",
                                                      keyboardType: .default,
                                                      returnKeyType: .done,
                                                      textContentType: .password,
                                                      secureTextEntry: true,
                                                      autocorrectionType: .no,
                                                      spellCheckingType: .no,
                                                      autocapitalizationType: .none)
}
