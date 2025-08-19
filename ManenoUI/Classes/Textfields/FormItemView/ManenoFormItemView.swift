//
//  ManenoFormItemView.swift
//  ManenoUI
//
//  Created by Evgeniya on 12.03.2022.
//

import Foundation
import ManenoAccessibility
import UIKit

public class ManenoFormItemView: FormItemView {
    var baseTF: BaseTextField {
        return textField as! BaseTextField
    }
    
    public var relativeSize: CGSize? {
        set { baseTF.relativeSize = newValue }
        get { return baseTF.relativeSize }
    }
    
    public var toolbarView: UIView? {
        didSet {
            baseTF.inputAccessoryView = toolbarView
        }
    }
    
    public var customRoundedRect: Int? {
        set { baseTF.customRoundedRect = newValue }
        get { return baseTF.customRoundedRect }
    }
    
    public var borderColor: UIColor {
        set { baseTF.borderColor = newValue }
        get { return baseTF.borderColor }
    }
    
    public override var customPlaceholderFont: UIFont? {
        set { baseTF.customPlaceholderFont = newValue }
        get { return baseTF.customPlaceholderFont ?? ManenoTextStyle.button1.font}
    }
    
    public var customState: TextFieldState = .normal {
        didSet {
            baseTF.customState = customState
        }
    }
    
    public override func isValid() -> Bool {
        guard customState != .disabled else {
            return true
        }
        return super.isValid()
    }
    
    override public func validate() {
        guard customState != .disabled else {
            errorMessage = nil
            return
        }
        super.validate()
    }
}
