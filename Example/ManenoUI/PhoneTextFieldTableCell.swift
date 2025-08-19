//
//  PhoneTextField.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 12.03.2022.
//  Copyright © 2022 CocoaPods. All rights reserved.
//

import Foundation
//import FlagPhoneNumber
import AsyncDisplayKit
import ManenoUI

//class PhoneTextField: FPNTextField, TextFieldShapeProtocol {
//    public var relativeSize: CGSize?
//    //calculate path relative to this size, not actuall
//
//    public var bezierPath: UIBezierPath {
//        let newFrame: CGRect
//        if let tempSize = relativeSize {
//            newFrame = CGRect(origin: .zero, size: tempSize)
//        } else {
//            newFrame = self.bounds
//        }
//        let newTfSize = newFrame.insetBy(dx: Constants.borderWidth, dy: Constants.borderWidth).size
//        return UIBezierPath.buttonPath(for: newTfSize, type: .textfield)
//    }
//
//    public var borderBezierPath: UIBezierPath {
//        let newFrame: CGRect
//        if let tempSize = relativeSize {
//            newFrame = CGRect(origin: .zero, size: tempSize)
//        } else {
//            newFrame = self.bounds
//        }
//
//        let newTfSize = newFrame.insetBy(dx: Constants.borderWidth/2, dy: Constants.borderWidth/2).size
//        return UIBezierPath.buttonPath(for: newTfSize, type: .textfield)
//    }
//    public var disabledLayer: CALayer?
//    public var borderLayer: CAShapeLayer?
//    public var disabledBorderLayer: CAShapeLayer?
//    lazy public var gradientLayer: CALayer = {
//        return CALayer()
//    }()
//    lazy public var disabledGradientLayer: CALayer = {
//        return CALayer()
//    }()
//    public var borderColor: UIColor = UIColor.v2_manenoBlueLight
//
//    public var customState: TextFieldState = .customPhone {
//        didSet {
//            setup(with: customState)
//            isEnabled = customState != .disabled
//        }
//    }
//
//    public override init(frame: CGRect) {
//        super.init(frame: frame)
//        setup(with: .customPhone)
//        updateFrames()
//        setup()
//    }
//
//    public required init?(coder: NSCoder) {
//        super.init(coder: coder)
//        super.backgroundColor = .clear
//        setup(with: .customPhone)
//        updateFrames()
//        setup()
//    }
//
//    public override func layoutSubviews() {
//        super.layoutSubviews()
//        updateFrames()
//        setup()
//    }
//
//    private func setup() {
//        self.font = ManenoTextStyle.button.font
//        self.textColor = ManenoTextStyle.button.color
//    }
//    public override func draw(_ rect: CGRect) {
//        super.draw(rect)
//        setupLayers()
//    }
//}

class PhoneTextFieldTableCellVM: BaseTableCellViewModel {
    var nodeType: ASCellNode.Type?
    var cellType: UITableViewCell.Type { PhoneTextFieldTableCell.self }
    let size: CGSize
    init(size: CGSize) {
        self.size = size
    }
}

class PhoneTextFieldTableCell: UITableViewCell, BaseCellProtocol {
    @IBOutlet private weak var leftView: UIView!
    @IBOutlet private weak var titleLabel: UILabel!

    var viewModel: BaseTableCellViewModel? {
        didSet {
            setup()
        }
    }
    
    private func setup() {
        guard let vm = viewModel as? PhoneTextFieldTableCellVM else { return }
//        contentView.backgroundColor = .yellow
//        let phoneTF = PhoneTextField(frame: CGRect(origin: .zero, size: vm.size))
//        let formItem = FormItemView(textField: phoneTF,
//                                    frame: CGRect(origin: .zero, size: vm.size))
//        leftView.addSubview(formItem)
//        formItem.pinToSuperview(with: 0, topInset: 0)
//        formItem.widthAnchor.constraint(equalToConstant: vm.size.width).isActive = true
//        contentView.backgroundColor = .v2_manenoBackgroundLight
    }
}
