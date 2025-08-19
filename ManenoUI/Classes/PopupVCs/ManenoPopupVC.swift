//
//  ManenoPopupVC.swift
//  lottie-ios
//
//  Created by Evgeniya on 25.08.2021.
//

import UIKit
import ManenoAccessibility


open class ManenoPopupVC: UIViewController {
    private let keyboardHandler = KeyboardHandler()
    fileprivate var containerHeightConstraint: NSLayoutConstraint?
    fileprivate var containerWidthConstraint: NSLayoutConstraint?
    fileprivate var imageAspectRatioConstraint: NSLayoutConstraint?

    private var scrollViewConstraints: PinConstraints?
    //top image
    fileprivate let imageContainerView = UIView()
    fileprivate let imageContainerShadowView = UIView()
    fileprivate let imageView = NetworkImageView()

    //labels
    fileprivate let titleLabel       = UILabel()
    fileprivate let separatorView    = UIView()
    fileprivate let descriptionLabel = UILabel()

    //stack views
    fileprivate let stackView            = UIStackView()
    fileprivate let titleStackView       = UIStackView()
    fileprivate let textFieldsStackView  = UIStackView()
    fileprivate let buttonStackView      = UIStackView()
    fileprivate let customViewsStackView = UIStackView()
    fileprivate let leftOffsetStackView  = UIStackView()

    
    //backgrounds and containers
    fileprivate let backgroundView = UIVisualEffectView(effect: UIBlurEffect(style: .dark))
    fileprivate let popupContainer = UIView()
    
    //buttons
    fileprivate let closeButton = RoundedButton(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
    fileprivate let scrollView = UIScrollView()
    
    fileprivate var titleStyle: ManenoTextStyle {
        return ManenoPopupVC.titleStyle(for: style, isPhone: isPhone)
    }
    
    fileprivate var descriptionStyle: ManenoTextStyle {
        return ManenoPopupVC.descriptionStyle(for: style, isPhone: isPhone)
    }

    fileprivate let actions: [ManenoPopupAction]
    fileprivate let textFields: [FormItemView]
    fileprivate let customViews: [UIView]
    fileprivate let topCustomViews: [UIView]

    fileprivate let style: PopupStyle
    public var isPhone = false
    var hapticType: HapticFeedback?
    public var onClose: (() -> Void)?

    //MARK - public
    public let buttonDirection: NSLayoutConstraint.Axis
    public enum PopupStyle {
        case `default`//show top image in circle on the top
        case userPic // show user pic
        case simpleImage //show image on the top
        case imageOnLeft
        case transcriptionTips
        case popup // size will be handled outside
        case popupTips
        case noImage
        case customView
        case customView1
        case associatedUser //show image outside on top left corner
    }
    
    public enum ColorScheme {
        case dark
        case light
        case dynamic
    }
    
    public var canBeDismissed: Bool = true
   @objc public var image: UIImage? {
        didSet {
            imageView.placeholderImage = image
        }
    }
    
    public var url: URL? {
        didSet {
            imageView.url = url
        }
    }
    
    public var colorScheme: ColorScheme = .light {
        didSet {
            switch colorScheme {
            case .dark:
                color = .v2_manenoBackgroundDark
                textColor = .v2_manenoWhite

            case .light:
                color = .v2_manenoBackgroundLight
                textColor = .v2_manenoTextPrimary

            case .dynamic:
                imageContainerView.layer.borderWidth = 4.0
                if let color = color {
                    let darkBorder = UIColor.v2_manenoBlueLight.withAlphaComponent(0.3)
                    imageContainerView.layer.borderColor = UIColor.dynamicColor(lightColor: color, darkColor: darkBorder).cgColor
                }

                color = UIColor.dynamicColor(lightColor: .v2_manenoBackgroundLight, darkColor: .v2_manenoBackgroundDark)
                textColor = UIColor.dynamicColor(lightColor: .v2_manenoTextPrimary, darkColor: .v2_manenoWhite)
            }
        }
    }
    
    public var color: UIColor? = .v2_manenoBackgroundLight {
        didSet {
            switch style {
            case .popup, .popupTips:
                view.backgroundColor = color
                
            default:
                break
            }
            
            imageContainerView.backgroundColor = color
            popupContainer.backgroundColor = color
            imageContainerShadowView.backgroundColor = color
        }
    }
    
    public var textColor: UIColor? = .v2_manenoTextPrimary {
        didSet {
            titleLabel.textColor = textColor
            descriptionLabel.textColor = textColor
        }
    }
    
    public init(title: String?,
                description: String?,
                style: PopupStyle,
                actions: [ManenoPopupAction],
                textFields: [FormItemView]? = nil,
                topCustomViews: [UIView]? = nil,
                customViews: [UIView]? = nil,
                buttonDirection: NSLayoutConstraint.Axis = .vertical,
                isPhone: Bool = false,
                hapticType: HapticFeedback? = nil){
        self.isPhone = isPhone
        self.titleLabel.text = title
        self.descriptionLabel.text = description
        self.actions = actions
        self.style = style
        self.buttonDirection = buttonDirection
        self.hapticType = hapticType
        if let fields = textFields {
            self.textFields = fields
        } else {
            self.textFields = [FormItemView]()
        }
        if let customViews = customViews {
            self.customViews = customViews
        } else {
            self.customViews = [UIView]()
        }
        if let topCustomViews = topCustomViews {
            self.topCustomViews = topCustomViews
        } else {
            self.topCustomViews = [UIView]()
        }
        super.init(nibName: nil, bundle: nil)
        setupUI()
        setupKbIfNeeded()
    }
    
    @objc public init(title: String?,
                      description: String?,
                      actionTitle: String, 
                      isPhone: Bool = false,
                      completion: (() -> ())?
    ){
        self.isPhone = isPhone
        self.titleLabel.text = title
        self.descriptionLabel.text = description
        let action = ManenoPopupAction(title: actionTitle, style: .pink_cancel, action: completion)
        self.actions = [action]
        self.style = .noImage
        self.buttonDirection = .vertical
        self.textFields = [FormItemView]()
        self.customViews = [UIView]()
        self.topCustomViews = [UIView]()
        super.init(nibName: nil, bundle: nil)
        setupUI()
        setupKbIfNeeded()
    }

    @objc public init(title: String?,
                      description: String?,
                      showImage: Bool = false,
                      actionTitle: String,
                      isPhone: Bool = false,
                      completion: (() -> ())?
    ){
        self.isPhone = isPhone
        self.titleLabel.text = title
        self.descriptionLabel.text = description
        let action = ManenoPopupAction(title: actionTitle, style: .pink_cancel, action: completion)
        self.actions = [action]
        self.style = showImage ? .default : .noImage
        self.buttonDirection = .vertical
        self.textFields = [FormItemView]()
        self.customViews = [UIView]()
        self.topCustomViews = [UIView]()
        super.init(nibName: nil, bundle: nil)
        setupUI()
        setupKbIfNeeded()
    }

    @objc public init(title: String?,
                      description: String?,
                      showImage: Bool = false,
                      leftActionTitle: String, rightActionTitle: String, isPhone: Bool = false, buttonDirection: NSLayoutConstraint.Axis = .vertical, rightAction: (() -> ())?, leftAction: (() -> ())?){
        self.isPhone = isPhone
        self.titleLabel.text = title
        self.descriptionLabel.text = description
        let leftAction = ManenoPopupAction(title: leftActionTitle, style: .blue_cancel, action: leftAction)
        let rightAction = ManenoPopupAction(title: rightActionTitle, style: .pink_cancel, action: rightAction)
        self.actions = [leftAction, rightAction]
        self.style = showImage ? .default : .noImage
        self.buttonDirection = buttonDirection
        self.textFields = [FormItemView]()
        self.customViews = [UIView]()
        self.topCustomViews = [UIView]()
        super.init(nibName: nil, bundle: nil)
        setupUI()
        setupKbIfNeeded()
    }
    
    
    public init(attributedDescription: NSAttributedString?,
                style: PopupStyle,
                actions: [ManenoPopupAction],
                textFields: [FormItemView]? = nil,
                customViews: [UIView]? = nil,
                topCustomViews: [UIView]? = nil,
                buttonDirection: NSLayoutConstraint.Axis = .vertical){
        self.descriptionLabel.attributedText = attributedDescription
        self.actions = actions
        self.style = style
        self.buttonDirection = buttonDirection
        if let fields = textFields {
            self.textFields = fields
        } else {
            self.textFields = [FormItemView]()
        }
        if let customViews = customViews {
            self.customViews = customViews
        } else {
            self.customViews = [UIView]()
        }
        if let topCustomViews = topCustomViews {
            self.topCustomViews = topCustomViews
        } else {
            self.topCustomViews = [UIView]()
        }
        super.init(nibName: nil, bundle: nil)
        setupUI()
        setupKbIfNeeded()
    }
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        guard let hapticType = hapticType else { return }
        HapticManager.generateHapticFeedback(for: hapticType)
    }

    public override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
//        if let arrowDirection = self.popoverPresentationController?.arrowDirection {
//            switch arrowDirection {
//            case .right:
//                scrollViewConstraints?.leading.constant = -leading() - Constants.arrowHeight / 2
//            case .down:
//                scrollViewConstraints?.bottom.constant = -bottomSpacing() - Constants.arrowHeight / 2
//            case .left:
//                scrollViewConstraints?.trailing.constant = leading() + Constants.arrowHeight / 2
//            case .up:
//                scrollViewConstraints?.top.constant = topSpacing() / 2 + Constants.arrowHeight / 2
//
//            default:
//                break
//            }
//        }
    }
    
    public override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        coordinator.animate(alongsideTransition: {[weak self] (context) in
            self?.updateDynamicFontIfNeeded()
        }) { (context) in
        }
    }
    
    public override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        updateDynamicFontIfNeeded()
    }
    
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        switch style {
        case .popupTips:
            setupRightTopImage()
            
        case .associatedUser:
            setupOutsideTopLeftImage()
            
        case .imageOnLeft, .transcriptionTips:
            break
            
        default:
            imageView.layer.cornerRadius = imageView.frame.height / 2
        }
    }
    
    private func setupKbIfNeeded() {
        guard self.textFields.count > 0 else { return }
        self.keyboardHandler.keyboardWillAppear = { [weak self] height, animationDuration in
            guard let self = self else {return}
            self.popupContainer.deactivateContstraint(.centerY)
            self.popupContainer.centerYAnchor.constraint(equalTo: self.view.centerYAnchor, constant: -(height / 2)).isActive = true
            UIView.animate(withDuration: animationDuration) {
                self.popupContainer.layoutIfNeeded()
            }
        }
        
        self.keyboardHandler.keyboardWillDisappear = { [weak self] animationDuration in
            guard let self = self else { return }
            self.popupContainer.deactivateContstraint(.centerY)
            self.popupContainer.centerYAnchor.constraint(equalTo: self.view.centerYAnchor).isActive = true
            UIView.animate(withDuration: animationDuration) {
                self.popupContainer.layoutIfNeeded()
            }
        }
    }
    
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    deinit {
        switch style {
        case .popupTips:
            imageView.removeFromSuperview()

        default:
            break
        }
    }
    
    open override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        switch style {
        case .popupTips:
            UIView.animate(withDuration: 0.2) {
                self.imageView.alpha = 0
            }
        default:
            break
        }
    }

    public func updateTranslationField(_ translationString: String?, imageUrl: URL?, transcription: String?) {
        customViewsStackView.arrangedSubviews.forEach { customView in
            if let exercitationView = customView as? ExercitationView {
                exercitationView.translation = translationString
                exercitationView.flagImageUrl = imageUrl
                exercitationView.transcription = transcription
            }
        }
    }
    
    @objc private func onButtonTapped(_ sender: UIButton) {
        guard let index = buttonStackView.arrangedSubviews.firstIndex(of: sender) else { return }
        let actionModel = self.actions[index]
        
        if actionModel.style == .cancel || actionModel.style == .pink_cancel || actionModel.style == .blue_cancel {
            if let action = actionModel.action {
                hidePopup()
                action()
            } else {
                hidePopup()
            }
        } else if let action = actionModel.action {
            action()
        }
    }
    
    //MARK: - public
    @objc public func dismissPopup(_ gestureRecognizer: UITapGestureRecognizer) {
        guard canBeDismissed else { return }
        hidePopup()
    }
    
    @objc public func hidePopup() {
        if let onClose = onClose {
            onClose()
        } else {
            dismiss(animated: true, completion: nil)
        }
    }
}


//MARK: - Setup UI & Gestures
extension ManenoPopupVC {
    fileprivate func setupUI() {
        setupBackgroundView()
        setupContainerView()
        setupStackView()
        
        setupLeftOffsetStackView()
        setupTextLabels()
        setupTextStackView()
        
        setupTextFields()
        setupTextFieldsStackView()
        
        setupCustomViews()
        setupCustomStackViews()
        
        setupButtonStackView()
        setupButtonsStacks()
        
        addGestureRecognizers()
        setupCloseButton()
            
        updateDynamicFontIfNeeded()
        setupTopImageViewStyle()
        colorScheme = .light
        
        switch style {
        case .popup, .imageOnLeft:
            setupSeparatorView()
        default:
            break
        }
    }
    
    private func setupCustomViews() {
        for customView in customViews {
            customViewsStackView.addArrangedSubview(customView)
        }
    }
    private func setupCustomStackViews() {
        guard customViews.count > 0 else { return }
        customViewsStackView.axis         = .vertical
        customViewsStackView.distribution = .fillProportionally
        customViewsStackView.alignment    = .fill
        customViewsStackView.spacing      = 24.0
        
        stackView.addArrangedSubview(customViewsStackView)
        customViewsStackView.translatesAutoresizingMaskIntoConstraints = false
        customViewsStackView.trailingAnchor.constraint(equalTo: stackView.trailingAnchor).isActive = true
        customViewsStackView.leadingAnchor.constraint(equalTo: stackView.leadingAnchor).isActive = true
    }
    
    private func setupTopImageViewStyle() {
        switch style {
        case .default:
            setupTopImageView()
            setupDefaultTopImage(offset: isPhone ? 14 : 28)
            imageView.contentMode = .scaleAspectFit
        case .userPic:
            setupTopImageView()
            setupDefaultTopImage(offset: 4)
            imageView.contentMode = .scaleToFill
            
        case .simpleImage:
            setupSimpleTopImage()
            
        case .imageOnLeft:
            setupLeftImage()
            imageView.contentMode = .scaleAspectFit
            
        case .transcriptionTips:
           break

        case .popupTips:
            setupRightTopImage()
            
        case .associatedUser:
            setupOutsideTopLeftImage()
            
        case .popup, .customView, .customView1:
            break
            
        case .noImage:
            imageContainerShadowView.isHidden = true
            imageContainerView.isHidden = true
        }
    }
    
    fileprivate func addGestureRecognizers() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissPopup(_:)))
        backgroundView.addGestureRecognizer(tapGesture)
    }
        
    private func updateDynamicFontIfNeeded() {
        let (popupContainerSize, maxSize) = calculateOptimalTextSize()
        if style == .transcriptionTips {
            containerHeightConstraint!.constant = (popupContainerSize ?? maxSize).height
            containerWidthConstraint!.constant = (popupContainerSize ?? maxSize).width
            scrollView.isScrollEnabled = false
            scrollView.clipsToBounds = false
            stackView.centerYAnchor.constraint(equalTo: scrollView.centerYAnchor).isActive = true
            stackView.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor).isActive = true
        } else {
            if let containerSize = popupContainerSize {
                containerHeightConstraint!.constant = containerSize.height
                containerWidthConstraint!.constant = containerSize.width
                scrollView.isScrollEnabled = false
                scrollView.clipsToBounds = false
                stackView.centerYAnchor.constraint(equalTo: scrollView.centerYAnchor).isActive = true
                stackView.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor).isActive = true
            } else {
                containerHeightConstraint!.constant = maxSize.height
                containerWidthConstraint!.constant = maxSize.width
                scrollView.isScrollEnabled = true
                scrollView.clipsToBounds = true
                stackView.topAnchor.constraint(equalTo: scrollView.topAnchor).isActive = true
                stackView.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor).isActive = true
            }
        }
    }
    
    private func setupBackgroundView() {
        switch style {
        case .popup, .popupTips:
            return
            
        default:
            break
        }
        
        view.backgroundColor = .clear
        view.addSubview(backgroundView)
        
        backgroundView.translatesAutoresizingMaskIntoConstraints = false
        backgroundView.leftAnchor.constraint(equalTo: view.leftAnchor).isActive = true
        backgroundView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true

        backgroundView.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        backgroundView.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
    }
    
    private func setupContainerView() {
        if style != .transcriptionTips {
            popupContainer.layer.cornerRadius = 16.0
        }
        view.addSubview(popupContainer)
        popupContainer.translatesAutoresizingMaskIntoConstraints = false
        containerWidthConstraint = popupContainer.widthAnchor.constraint(equalToConstant: minWidth())
        containerWidthConstraint!.isActive = true
        
        containerHeightConstraint = popupContainer.heightAnchor.constraint(equalToConstant: minWidth())
        containerHeightConstraint!.isActive = true

        switch style {
        case .transcriptionTips:
            popupContainer.topAnchor.constraint(equalTo: view.topAnchor, constant: 0).isActive = true
            popupContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 0).isActive = true
            popupContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0).isActive = true
            popupContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0).isActive = true
        case .popupTips:
            popupContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: containerInsets().left).isActive = true
            popupContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
        case .noImage:
            popupContainer.widthAnchor.constraint(equalToConstant: minWidth()).isActive = true
            popupContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
            popupContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        default:
            popupContainer.widthAnchor.constraint(equalToConstant: minWidth()).isActive = true
            popupContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
            popupContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        }
    }
    
    private func setupDefaultTopImage(offset: CGFloat) {
        imageView.clipsToBounds = true
        imageContainerView.addSubview(imageView)
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.leadingAnchor.constraint(equalTo: imageContainerView.leadingAnchor, constant: offset).isActive = true
        imageView.topAnchor.constraint(equalTo: imageContainerView.topAnchor, constant: offset).isActive = true
        imageView.centerXAnchor.constraint(equalTo: imageContainerView.centerXAnchor).isActive = true
        imageView.centerYAnchor.constraint(equalTo: imageContainerView.centerYAnchor).isActive = true
    }
    
    private func setupSimpleTopImage() {
        let imgHeight: CGFloat = isPhone ? 100.0 : 200.0
        
        imageView.clipsToBounds = true
        view.addSubview(imageView)
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.centerXAnchor.constraint(equalTo: popupContainer.centerXAnchor).isActive = true
        imageView.centerYAnchor.constraint(equalTo: popupContainer.topAnchor).isActive = true
        imageView.widthAnchor.constraint(equalToConstant: imgHeight).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: imgHeight).isActive = true
    }
    
    private func setupLeftImage() {
        imageView.clipsToBounds = true
        view.addSubview(imageView)
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.topAnchor.constraint(equalTo: popupContainer.topAnchor, constant: -(topSpacing() * 0.7)).isActive = true
        if customViewsStackView.superview == nil {
            imageView.bottomAnchor.constraint(equalTo: buttonStackView.topAnchor, constant: 0).isActive = true
        } else {
            imageView.bottomAnchor.constraint(equalTo: customViewsStackView.topAnchor, constant: 0).isActive = true
        }
        imageView.leadingAnchor.constraint(equalTo: popupContainer.leadingAnchor, constant: leading()).isActive = true
    }
    
    private func setupRightTopImage() {
        //to reuse native arrow direction and show image out of popover view
        //needs to add image to superview
        let window = UIApplication.shared.windows.last
        guard style == .popupTips,
              let imageParentView = window?.rootViewController?.view else { return }
        imageView.removeFromSuperview()
        imageParentView.addSubview(imageView)
        if let imgSize = image?.size {
            let aspectRatio = imgSize.width / imgSize.height
            
            let imgHeight = popupContainer.bounds.height
            let imgWidth = imgHeight * aspectRatio
            let imageOriginPoint = CGPoint(x: popupContainer.frame.maxX - leadingImageOffset(),
                                           y: popupContainer.frame.minY - 27.0)
            let newOrigin = view.convert(imageOriginPoint, to: imageParentView)
            
            imageView.frame = CGRect(origin: newOrigin, size: CGSize(width: imgWidth, height: imgHeight))
            imageView.image = image
            imageParentView.bringSubviewToFront(imageView)
        }
    }
    
    private func setupOutsideTopLeftImage() {
        //to reuse native arrow direction and show image out of popover view
        //needs to add image to superview
        scrollView.isScrollEnabled = false
        guard style == .associatedUser else { return }
        imageView.removeFromSuperview()
        view.addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.topAnchor.constraint(greaterThanOrEqualTo: view.topAnchor, constant: Constants.associatedAccountImageTop).isActive = true
        imageView.leadingAnchor.constraint(equalTo: popupContainer.leadingAnchor, constant: Constants.associatedAccountImageLeading).isActive = true
        imageView.bottomAnchor.constraint(greaterThanOrEqualTo: popupContainer.topAnchor, constant: Constants.device(iphone: isPhone).associatedAccountImageBottom).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).associatedAccountImageHeigh).isActive = true
        imageView.widthAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).associatedAccountImageWidth).isActive = true
        imageView.image = image
        view.bringSubviewToFront(popupContainer)
}
    
    private func setupTopImageView() {
        let imgHeight: CGFloat = topSpacing()
        imageContainerView.clipsToBounds = true
        imageContainerView.layer.cornerRadius = imgHeight / 2
        
        imageContainerShadowView.layer.cornerRadius = imgHeight / 2
        imageContainerShadowView.addShadow()
        
        popupContainer.addSubview(imageContainerShadowView)

        popupContainer.addSubview(imageContainerView)
        imageContainerView.translatesAutoresizingMaskIntoConstraints = false
        imageContainerView.widthAnchor.constraint(equalToConstant: imgHeight).isActive = true
        imageContainerView.heightAnchor.constraint(equalToConstant: imgHeight).isActive = true
        imageContainerView.centerXAnchor.constraint(equalTo: popupContainer.centerXAnchor).isActive = true
        imageContainerView.centerYAnchor.constraint(equalTo: popupContainer.topAnchor).isActive = true
        
        imageContainerShadowView.translatesAutoresizingMaskIntoConstraints = false
        imageContainerShadowView.widthAnchor.constraint(equalTo: imageContainerView.widthAnchor).isActive = true
        imageContainerShadowView.heightAnchor.constraint(equalTo: imageContainerView.heightAnchor).isActive = true
        imageContainerShadowView.leadingAnchor.constraint(equalTo: imageContainerView.leadingAnchor).isActive = true
        imageContainerShadowView.topAnchor.constraint(equalTo: imageContainerView.topAnchor).isActive = true
    }
    
    private func setupCloseButton() {
        switch style {
        case .popup, .popupTips, .transcriptionTips:
            return
        case .noImage: break
        default:
            break
        }
        let closeImage = UIImage.Colored.manenoClose?.withRenderingMode(.alwaysTemplate)
        closeButton.showShadow = true
        closeButton.backgroundColor = .v2_manenoWhite
        closeButton.setImage(closeImage, for: .normal)
        closeButton.tintColor = .v2_manenoBlueDark

        popupContainer.addSubview(closeButton)
        closeButton.translatesAutoresizingMaskIntoConstraints = false

        closeButton.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).closeButtonSize).isActive = true
        closeButton.widthAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).closeButtonSize).isActive = true
        closeButton.trailingAnchor.constraint(equalTo: popupContainer.trailingAnchor, constant: -24).isActive = true
        closeButton.topAnchor.constraint(equalTo: popupContainer.topAnchor, constant: 24).isActive = true
        
        closeButton.addTarget(self, action: #selector(hidePopup), for: .touchUpInside)
    }
    
    private func setupTextLabels() {
        titleLabel.font = titleStyle.font
        titleLabel.isHidden = titleLabel.text == nil
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center
        titleLabel.setContentCompressionResistancePriority(.required, for: .vertical)
        titleLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        titleStackView.addArrangedSubview(titleLabel)

        descriptionLabel.font = descriptionStyle.font
        descriptionLabel.textColor = .v2_manenoWhite
        descriptionLabel.setContentCompressionResistancePriority(.required, for: .vertical)
        descriptionLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        descriptionLabel.isHidden = descriptionLabel.text == nil
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textAlignment = .center
        titleStackView.addArrangedSubview(descriptionLabel)
        titleStackView.setContentCompressionResistancePriority(.required, for: .vertical)
        titleStackView.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        for customView in topCustomViews {
            titleStackView.addArrangedSubview(customView)
        }
    }
    
    private func setupStackView() {
        popupContainer.addSubview(scrollView)
        stackView.clipsToBounds = false

        let rightOffset: CGFloat
        switch style {
        case .popupTips:
            rightOffset = leadingImageOffset()
        case .noImage:
            rightOffset = leading()
        default:
            rightOffset = leading()
        }
        scrollViewConstraints = scrollView.pinToSuperview(with: UIEdgeInsets(top: topSpacing() * 0.7, left: leading(), bottom: -bottomSpacing(), right: -rightOffset))
        stackView.axis         = .vertical
        stackView.alignment = .center

        let hasTextFields = self.textFields.count > 0
        
        if hasTextFields {
            stackView.spacing = isPhone ? 16.0 : 36.0
        } else {
            switch style {
            case .popup:
                stackView.spacing = 8.0
                
            case .noImage:
                stackView.spacing = 24.0
                
            default:
                stackView.spacing = 54.0
            }
        }
        scrollView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor).isActive = true
        stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor).isActive = true
        stackView.topAnchor.constraint(equalTo: scrollView.topAnchor).isActive = true
        stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor).isActive = true
    }
    
    private func setupSeparatorView() {
        let isTitleEnabled = (titleLabel.text?.count ?? 0) > 0
        let isSubtitleEnabled = (descriptionLabel.text?.count ?? 0) > 0
        
        let isCustomViewEnabled = customViews.count > 0
        let isPopup = self.style == .popup
        let isProgressBarAlert = isCustomViewEnabled && isTitleEnabled && isPopup
        let showTitle = (isTitleEnabled && isSubtitleEnabled) || isProgressBarAlert
        let showImageOnLeft = topCustomViews.count > 0

        guard showTitle || showImageOnLeft else { return }
        
        separatorView.backgroundColor = .v2_manenoBlueLight
        separatorView.translatesAutoresizingMaskIntoConstraints = false
        popupContainer.addSubview(separatorView)
        
        let separatorHeight = 1 / UIScreen.main.scale
        separatorView.heightAnchor.constraint(equalToConstant: separatorHeight).isActive = true
        separatorView.trailingAnchor.constraint(equalTo: popupContainer.trailingAnchor).isActive = true
        separatorView.centerXAnchor.constraint(equalTo: popupContainer.centerXAnchor).isActive = true
        
        if isSubtitleEnabled {
            separatorView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: titleStackView.spacing / 4).isActive = true
        } else {
            separatorView.topAnchor.constraint(equalTo: titleStackView.bottomAnchor, constant: titleStackView.spacing / 4).isActive = true
        }
    }
    
    private func setupLeftOffsetStackView() {
        leftOffsetStackView.axis = .horizontal
        leftOffsetStackView.spacing = 0
//        guard style != .noImage else { return }
        switch style {
        case .transcriptionTips, .customView, .associatedUser, .customView1:
            return
        case .noImage:
            break
        default:
            break
        }
        stackView.addArrangedSubview(leftOffsetStackView)

        guard style == .imageOnLeft else { return }
        let spacingView = UIView(frame: CGRect(origin: .zero,
                                               size: CGSize(width: leadingImageOffset(),
                                                            height: 1)))
        spacingView.widthAnchor.constraint(equalToConstant: leadingImageOffset()).isActive = true
        var arrViews = leftOffsetStackView.arrangedSubviews
        arrViews.append(spacingView)
        arrViews.reversed().forEach { subview in
            leftOffsetStackView.addArrangedSubview(subview)
        }
    }
    
    private func setupButtonStackView() {
        guard self.actions.count > 0 else { return }
        buttonStackView.axis          = buttonDirection
        buttonStackView.distribution  = buttonDirection == .horizontal ? .fillEqually : .equalSpacing
        buttonStackView.alignment     = .fill
        buttonStackView.spacing       = Constants.device(iphone: isPhone).buttonSpace
        buttonStackView.clipsToBounds = false
        
        stackView.addArrangedSubview(buttonStackView)
    }
    
    private func setupTextFields() {
        for textField in textFields {
            textField.onValidDidChange = { [weak self] isValid in
                self?.updateDynamicFontIfNeeded()
            }
            textFieldsStackView.addArrangedSubview(textField)
        }
    }
    
    private func setupTextFieldsStackView() {
        guard textFields.count > 0 else { return }
        textFieldsStackView.axis         = .vertical
        textFieldsStackView.distribution = .fillProportionally
        textFieldsStackView.alignment    = .fill
        textFieldsStackView.spacing      = 24.0
        
        stackView.addArrangedSubview(textFieldsStackView)
        textFieldsStackView.widthAnchor.constraint(equalTo: descriptionLabel.widthAnchor, constant: 5).isActive = true
    }
    
    private func setupTextStackView() {
        let isTitleEnabled = (titleLabel.text?.count ?? 0) > 0
        let isSubtitleEnabled = (descriptionLabel.text?.count ?? 0) > 0
        guard isTitleEnabled || isSubtitleEnabled else { return }
        titleStackView.axis         = .vertical
        titleStackView.distribution = .fillProportionally
        titleStackView.alignment    = .fill
        titleStackView.spacing      = 16.0
        
        leftOffsetStackView.addArrangedSubview(titleStackView)
    }
    
    private func setupButtonsStacks() {
        for action in actions {
            var config = action.config()
            config.preferredFont = isPhone ? ManenoTextStyle.button2.font: ManenoTextStyle.button1.font
            let button = PrimaryButtonSmall(frame: CGRect(origin: .zero, size: .zero), configuration: config)
            action.onEnabledChanged = { isEnabled in
                button.isEnabled = isEnabled
            }
           
            let buttonWidth = biggestButtonWidth()
            button.widthAnchor.constraint(equalToConstant: buttonWidth).isActive = true
            button.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).buttonHeight).isActive = true

            button.addTarget(self, action: #selector(onButtonTapped(_:)), for: .touchUpInside)
            button.setTitle(action.title, for: .normal)
            button.isEnabled = action.isEnabled
            buttonStackView.addArrangedSubview(button)
        }
    }
}

//MARK: - Size calculation
extension ManenoPopupVC {
    
    fileprivate enum Constants: Equatable {
        case device(iphone: Bool)
        var associatedAccountImageBottom: CGFloat {
            return self == .device(iphone: true) ? 50.0 : 100.0
        }
        
        var associatedAccountImageHeigh: CGFloat {
            return self == .device(iphone: true) ? 188.0 : 326.0
        }
        
        var associatedAccountImageWidth: CGFloat {
            return self == .device(iphone: true) ? 122.0 : 223.0
        }
        var closeButtonSize: CGFloat {
            return self == .device(iphone: true) ? 32.0 : 42.0
        }
        
        var buttonHeight: CGFloat {
            return self == .device(iphone: true) ? (54.0 * FontMetrics.scaler) : (74.0 * FontMetrics.scaler)
        }
        
        var buttonSpace: CGFloat {
            return self == .device(iphone: true) ? 5.0 : 20.0
        }
        
        static var associatedAccountImageTop: CGFloat = 30.0
        static var associatedAccountImageLeading: CGFloat = 0.0
    
        static let arrowHeight: CGFloat = 12.0
        static let leadingSpace   : CGFloat = 60.0
        static var buttonWidth    : CGFloat { 333.0 * FontMetrics.scaler }
        static var textFieldHeight: CGFloat { FormItemView.Constants.textFieldHeight() }
        static let bottomSpacing  : CGFloat = 50.0
        static let topTipsSpacing : CGFloat = 20.0

        var leadingSpace: CGFloat {
            return self == .device(iphone: true) ? 15.0 : 60.0
        }

        var topImageHeight: CGFloat {
            return self == .device(iphone: true) ? 73.0 : 156.0
        }
        var bottomSpacingImageOnRight: CGFloat {
            return self == .device(iphone: true) ? 5.0 : 10.0
        }
        var topSpacingImageOnRight: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 20.0
        }
        var minWidthTranslation: CGFloat {
            return self == .device(iphone: true) ? 150.0 : 220.0
        }
        // Don`t change this value it used for default value if popup have not specific value for Width
        var minWidth: CGFloat {
            return self == .device(iphone: true) ? 340.0 : 680.0
        }
     
        
    }
    
    public class func titleStyle(for style: PopupStyle, isPhone: Bool) -> ManenoTextStyle {
        switch style {
        default:
            return isPhone ? ManenoTextStyle.heading6 : ManenoTextStyle.heading3
        }
    }
    
    public class func descriptionStyle(for style: PopupStyle, isPhone: Bool) -> ManenoTextStyle {
        switch style {
        case .popup:
            return isPhone ? ManenoTextStyle.paragraph4 : ManenoTextStyle.paragraph1

        default:
            return isPhone ? ManenoTextStyle.paragraph4 : ManenoTextStyle.paragraph1
        }
    }
    
    fileprivate func topSpacing() -> CGFloat {
        switch style {
        case .popup:
            let hasTitleDescription = ((titleLabel.text?.count ?? 0) > 0) == true
            let hasDescriptionDescription = ((descriptionLabel.text?.count ?? 0) > 0) == true

            if hasTitleDescription && hasDescriptionDescription {
                return 13.0
            } else {
                return bottomSpacing() * 2
            }
            
        case .popupTips:
            return bottomSpacing()
            
        case .noImage:
            return Constants.device(iphone: isPhone).topImageHeight
            
        case .associatedUser:
            return 0.0
            
        case .customView, .customView1:
            return 64.0
        case .transcriptionTips:
            return Constants.device(iphone: isPhone).topSpacingImageOnRight
            
        default:
            return Constants.device(iphone: isPhone).topImageHeight
        }
    }
    
    fileprivate func minWidth() -> CGFloat {
        switch style {
        case .popup:
            return 360.0
            
        case .popupTips:
            return 442.0
            
        case .imageOnLeft:
            return 573.0
            
        case .associatedUser:
            let maxWidth = getMaxWidth()
            return min(782.0, maxWidth)
            
        case .noImage:
            let maxWidth = getMaxWidth()
            return min(Constants.device(iphone: isPhone).minWidth, maxWidth)
            
        case .customView, .customView1:
            let customWidth = 922.0 + leading() + traling()
            let maxWidth = getMaxWidth()
            return min(customWidth, maxWidth)
            
        case .transcriptionTips:
            let maxWidth = getMaxWidth()
            return min(Constants.device(iphone: isPhone).minWidthTranslation, maxWidth)
            
        default:
            let maxWidth = getMaxWidth()
            return min(Constants.device(iphone: isPhone).minWidth, maxWidth)
        }
    }
    
    public func leading() -> CGFloat {
        switch style {
        case .popup:
            return 40.0
            
        case .popupTips:
            return 31.0
            
        case .imageOnLeft:
            return 31.0
            
        case .transcriptionTips:
            return isPhone ? 0.0 : 15.0
            
        case .associatedUser:
            return 30.0
            
        case .noImage:
            return Constants.leadingSpace
            
        case .customView, .customView1:
            return 32.0
            
        default:
            return Constants.device(iphone: isPhone).leadingSpace
        }
    }
        
    public func traling() -> CGFloat {
        return leading()
    }
    
    public func leadingImageOffset() -> CGFloat {
        switch style {
        case .popupTips:
            return 207.0 - traling()
            
        case .imageOnLeft:
            return 382.0 - leading()
            
        case .associatedUser:
            return 0.0
            
        default:
            return 0.0
        }
    }
    
    fileprivate func containerInsets() -> UIEdgeInsets {
        switch style {
        case .popupTips:
            return UIEdgeInsets(top: 0, left: 0, bottom: Constants.arrowHeight, right: 0)
        default:
            return .zero
        }
    }
    
    fileprivate func bottomSpacing() -> CGFloat {
        switch style {
        case .popup:
            if self.actions.count > 0 {
                return 30.0
            } else {
                return 13.0
            }
            
        case .popupTips:
            return 20.0
            
        case .customView, .customView1:
            return 32.0
        case .transcriptionTips:
            return Constants.device(iphone: isPhone).bottomSpacingImageOnRight
            
        default:
            return Constants.bottomSpacing
        }
    }
}

extension ManenoPopupVC {
    fileprivate func parentBounds() -> CGRect {
        guard let bounds = parent?.view.bounds else {
            return UIScreen.main.bounds
        }
        return bounds
    }
    
    fileprivate func getMaxWidth() -> CGFloat {
        let result = parentBounds().width - 10.0 * 2
        return result
    }
    
    public func calculatePrefferebleContentSize() -> (CGSize?, CGSize) {
        let (popupContainerSize, maxSize) = calculateOptimalTextSize()

        var newVCSize = popupContainerSize
        if let popupSize = popupContainerSize {
            newVCSize = CGSize(width: popupSize.width, height: popupSize.height - Constants.arrowHeight)
        }

        return (newVCSize, maxSize)
    }
    
    fileprivate func calculateOptimalTextSize() -> (CGSize?, CGSize) {
        let widthSpaces = leading() + traling()
        var minButtonWidth: CGFloat = biggestButtonWidth() + leading() + traling()
        if buttonDirection == .horizontal {
            let spacing = CGFloat(max(0, actions.count - 1))
            minButtonWidth = biggestButtonWidth() * CGFloat(actions.count) + spacing * buttonStackView.spacing
        }
        if style == .imageOnLeft {
            titleStackView.arrangedSubviews.forEach { customView in
                if customView is UILabel {
                } else {
                    let width = customView.intrinsicContentSize.width + leadingImageOffset()
                    if minButtonWidth < width {
                        minButtonWidth = width
                    }
                }
            }
        }

        let minWidth = minWidth() - widthSpaces
        let maxWidth = getMaxWidth() - widthSpaces
        
        let (aspectRatio, heightSpacing) = calculateAspectRatio(with: minWidth)
        
        let textHeight = minWidth * aspectRatio
        
        let minHeight: CGFloat
        let maxHeight: CGFloat

        if textHeight == heightSpacing {
            minHeight = heightSpacing
            maxHeight = heightSpacing
        } else if self.imageContainerView.superview == nil {
            minHeight = textHeight - heightSpacing
            maxHeight = parentBounds().height - bottomSpacing() - heightSpacing
        } else {
            minHeight = textHeight - heightSpacing
            maxHeight = parentBounds().height - topSpacing() - heightSpacing
        }
        
        let allPopupSizes: [CGSize]
        
        if maxHeight == minHeight {
            allPopupSizes = []
        } else {
            allPopupSizes = allPossiblePopupSizes(width: (minWidth, maxWidth), height: (minHeight, maxHeight))
        }
        
        var bestSize: CGSize?
        
        for textContainerSize in allPopupSizes {
            let correctSize: CGSize
            switch style {
            case .imageOnLeft:
                correctSize = CGSize(width: textContainerSize.width - leadingImageOffset(),
                                     height: textContainerSize.height)
            default:
                correctSize = textContainerSize
            }
            if self.calculateOptimalTextSize(for: correctSize) {
                bestSize = textContainerSize
                break
            }
        }

        if let textSize = bestSize {
            bestSize = CGSize(width: textSize.width + widthSpaces, height: textSize.height + heightSpacing)
        }
//        print("Best size \(bestSize)")
        var maxSize = CGSize(width: minWidth + widthSpaces, height: minWidth * aspectRatio)// + heightSpacing)
        
        if let biggestTextSize = allPopupSizes.last {
            maxSize = CGSize(width: biggestTextSize.width + widthSpaces, height: biggestTextSize.height + heightSpacing)
        }
        return (bestSize, maxSize)
    }
        
    private func calculateAspectRatio(with minWidth: CGFloat) -> (aspectRatio: CGFloat, spacingHeight: CGFloat) {
        let buttonSpaces = CGFloat(max(actions.count - 1, 0))
        let btnHeights: CGFloat
        if buttonStackView.arrangedSubviews.count == 0 {
            btnHeights = 0
        } else if buttonDirection == .vertical {
            btnHeights = CGFloat(actions.count) * Constants.device(iphone: isPhone).buttonHeight + buttonSpaces * Constants.device(iphone: isPhone).buttonSpace
        } else {
            btnHeights = Constants.device(iphone: isPhone).buttonHeight
        }
        
        let bottomAndTopSpacing: CGFloat = bottomSpacing()
        
        let hasTextDescription = ((descriptionLabel.text?.count ?? 0) > 0) == true
        let hasTitleDescription = ((titleLabel.text?.count ?? 0) > 0) == true
        let textSpacing: CGFloat = (hasTextDescription && hasTitleDescription) ? titleStackView.spacing : 0
        
        let textFieldHeights = textFieldsHeight()
        let customViewHeights = customViewHeight()
        let topCustomHeights = topCustomViewHeight()
        
        let numberOfElements = CGFloat(max(0, stackView.arrangedSubviews.count - 1))
        let heightSpacing = topSpacing() * 0.7 + bottomAndTopSpacing + stackView.spacing * numberOfElements + btnHeights + textSpacing + textFieldHeights + customViewHeights + topCustomHeights
        
        let defaultHeight = self.defaultTextHeight(with: minWidth) + heightSpacing
        let maxHeight = min(defaultHeight, parentBounds().height)
        let aspectRatio = maxHeight / minWidth
        return (aspectRatio, heightSpacing)
    }
    
    private func customViewHeight() -> CGFloat {
        var customViewHeights: CGFloat = 0
        customViewsStackView.arrangedSubviews.forEach { customView in
            let numberOfElements = CGFloat(max(0, customViewsStackView.arrangedSubviews.count - 1))
            customViewHeights += customView.intrinsicContentSize.height + customViewsStackView.spacing * numberOfElements
        }
        return customViewHeights
    }
    
    private func topCustomViewHeight() -> CGFloat {
        var customViewHeights: CGFloat = 0
        var numberOfCustomViews: Int = 0
        topCustomViews.forEach { customView in
            if customView is UILabel {
                customViewHeights += 0
            } else {
                numberOfCustomViews += 1
                customViewHeights += customView.intrinsicContentSize.height + customViewsStackView.spacing
            }
        }
        customViewHeights += titleStackView.spacing * CGFloat(numberOfCustomViews)
        return customViewHeights
    }

    private func biggestButtonWidth() -> CGFloat {
        var btnWidth: CGFloat = 0.0
        for action in actions {
            let newWidth = buttonWidth(for: action)
            if newWidth > btnWidth {
                btnWidth = newWidth
            }
        }
        return btnWidth
    }
    
    fileprivate func buttonWidth(for action: ManenoPopupAction) -> CGFloat {
        let config = action.config()
        let buttonWidth = action.title?.width(with: config.preferredFont.lineHeight, font: config.preferredFont) ?? 0
        let spacing: CGFloat = 26.0
        return buttonWidth + spacing * 2
    }
    
    private func textFieldsHeight() -> CGFloat {
        let textFieldsSpaces = CGFloat(max(textFields.count - 1, 0))
        let fieldsHeights = CGFloat(textFields.count) * Constants.textFieldHeight + textFieldsSpaces * textFieldsStackView.spacing
        let textFieldSpacing: CGFloat = textFields.count > 1 ? stackView.spacing : 0
        let validatorsViewHeight = CGFloat(textFields.map({ $0.validator != nil && !$0.isValid() }).count) * (ValidationErrorView.Constants.iconHeight + ValidationErrorView.Constants.topOffset * 2 + FormItemView.Constants.textviewStackSpacing)
        return textFieldSpacing + fieldsHeights + validatorsViewHeight
    }
    
    private func allPossiblePopupSizes(width: (min: CGFloat, max: CGFloat),
                                       height: (min: CGFloat, max: CGFloat)) -> [CGSize] {
        let step: CGFloat = 10.0
        var allPopupSizes = [CGSize]()

        var initialWidth = width.min - step
        var initialHeight = height.min - step
        
        repeat {
            let newWidth  = initialWidth + step
            let newHeight = initialHeight + step
            
            if newWidth < width.max {
                initialWidth = newWidth
            }
            initialHeight = newHeight
            let newSize = CGSize(width: initialWidth, height: initialHeight)
            allPopupSizes.append(newSize)
        } while initialHeight < height.max

        return allPopupSizes
    }
    
    private func defaultTextHeight(with minTextWidth: CGFloat) -> CGFloat {
        guard style != .customView && style != .customView1 else { return 0 }
        let titleFont  = titleStyle.font
        let titleHeight = titleLabel.text?.height(with: minTextWidth, font: titleFont) ?? 0
        var descriptionHeight: CGFloat = 0
        
        if let descriptionText = descriptionLabel.text {
            let descriptionFont  = descriptionStyle.font
            descriptionHeight = descriptionText.height(with: minTextWidth, font: descriptionFont)
            descriptionHeight += titleStackView.spacing
        }
        return descriptionHeight + titleHeight
    }
    
    private func calculateOptimalTextSize(for size: CGSize) -> Bool {
        var titleWidth: CGFloat  = 0
        var titleHeight: CGFloat = 0
        
        if let titleText = self.titleLabel.text,
           let titleFont = self.titleLabel.font {
            let constraintTitleRect = CGSize(width: size.width, height: .greatestFiniteMagnitude)
            let boundingTitleBox = titleText.boundingRect(with: constraintTitleRect,
                                                     options: .usesLineFragmentOrigin,
                                                     attributes: [NSAttributedString.Key.font: titleFont], context: nil)
            titleWidth = ceil(boundingTitleBox.width)
            titleHeight = ceil(boundingTitleBox.height)
        }
        
        var descriptionWidth: CGFloat  = 0
        var descriptionHeight: CGFloat = 0

        if let descriptionText = self.descriptionLabel.text,
           let descriptionFont = self.descriptionLabel.font {
            let constraintDescriptionRect = CGSize(width: size.width, height: .greatestFiniteMagnitude)
            let boundingDescriptionBox = descriptionText.boundingRect(with: constraintDescriptionRect,
                                                     options: .usesLineFragmentOrigin,
                                                     attributes: [NSAttributedString.Key.font: descriptionFont], context: nil)
            descriptionWidth = ceil(boundingDescriptionBox.width)
            descriptionHeight = ceil(boundingDescriptionBox.height)
        }
        if let descriptionText = self.descriptionLabel.attributedText {
            let constraintDescriptionRect = CGSize(width: size.width, height: .greatestFiniteMagnitude)
            let boundingDescriptionBox = descriptionText.boundingRect(with: constraintDescriptionRect,
                                                                  options: .usesLineFragmentOrigin,
                                                                  context: nil)
            let attDescriptionWidth = ceil(boundingDescriptionBox.width)
            let attDescriptionHeight = ceil(boundingDescriptionBox.height)
            descriptionWidth  = max(attDescriptionWidth, descriptionWidth)
            descriptionHeight = max(attDescriptionHeight, descriptionHeight)
        }

        let textWidth = max(descriptionWidth, titleWidth)
        let textHeight = descriptionHeight + titleHeight
        switch style {
        case .customView:
            return true
            
        case .customView1:
            return false
        default:
            return textWidth <= size.width && textHeight <= size.height
        }
    }
}
