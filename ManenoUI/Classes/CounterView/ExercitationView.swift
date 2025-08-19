//
//  ExercitationView.swift
//  ManenoUI
//
//  Created by Evgeniya on 09.12.2021.
//

import UIKit

public class ExercitationView: UIView {
    private enum Constants: Equatable {
        case device(iphone: Bool)
        
        var titleStyle: ManenoTextStyle {
            return self == .device(iphone: true) ? ManenoTextStyle.subheading2: ManenoTextStyle.subheading1
        }
        var transcriptionStyle: ManenoTextStyle {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraph5: ManenoTextStyle.paragraph2
        }
        var translationStyle: ManenoTextStyle {
            return self == .device(iphone: true) ? ManenoTextStyle.paragraph5: ManenoTextStyle.paragraph2
        }
        var topTranscriptionSpacing: CGFloat {
            return self == .device(iphone: true) ? 3.0 : 3.0
        }
        var buttonHeight: CGFloat {
            return self == .device(iphone: true) ? 24.0 : 36.0
        }
        var bottomTranscriptionSpacing: CGFloat {
            return self == .device(iphone: true) ? 12.0 : 17.0
        }
        var transcriptionStackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 16.0
        }
        static var translationStackViewSpacing: CGFloat = 5.0
        
        var contentStackViewSpacing: CGFloat {
            return self == .device(iphone: true) ? 10.0 : 10.0
        }
        var intrinsicWidth: CGFloat {
            return self == .device(iphone: true) ? 150.0 : 200.0
        }
        static var flagImageHeight: CGFloat = 25.0
    }

    var isPhone = false
    private let titleLabel         = UILabel()
    private let transcriptionLabel = UILabel()
    private let translationLabel = UILabel()
    private let posLabel = UILabel()
    private let flagImageView   = UIImageView()
    private let soundButton = UIButton()
    
    private let transcriptionStackView = UIStackView()
    private let mainStackView = UIStackView()
    private let contentStackView = UIStackView()
    private let translationStackView = UIStackView()
    
    private var imageURLTask: URLSessionDataTask?
    
    public var title: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public var pos: String? {
        set { posLabel.text = newValue }
        get { posLabel.text }
    }
    
    public var flagImageUrl: URL? {
        didSet {
            imageURLTask?.cancel()
            if let url = flagImageUrl {
                imageURLTask = ImageService.image(from: url) { [weak self] img in
                    DispatchQueue.executeInMainThread {
                        self?.flagImageView.image = img
                    }
                }
            } else {
                flagImageView.image = nil
            }
        }
    }
    
    public var translation: String? {
        set { translationLabel.text = newValue
            setVissabilityTranslation()
        }
        get { translationLabel.text }
    }
    public var transcription: String? {
        set { transcriptionLabel.text = newValue }
        get { transcriptionLabel.text }
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    public init(frame: CGRect, isPhone: Bool) {
        self.isPhone = isPhone
        super.init(frame: frame)
        setupUI()
    }
    
    public var text: String? {
        set { titleLabel.text = newValue }
        get { titleLabel.text }
    }
    
    public override var intrinsicContentSize: CGSize {
        let titleLineHeght  = Constants.device(iphone: isPhone).titleStyle.font.lineHeight
        let subtitleLineHeght    = max(Constants.device(iphone: isPhone).transcriptionStyle.font.lineHeight, Constants.device(iphone: isPhone).buttonHeight)
        let translationLineHeght    = max(Constants.device(iphone: isPhone).translationStyle.font.lineHeight, Constants.device(iphone: isPhone).buttonHeight)
        let intrinsicWidth: CGFloat = Constants.device(iphone: isPhone).intrinsicWidth
        let height = titleLineHeght + subtitleLineHeght + translationLineHeght + Constants.device(iphone: isPhone).topTranscriptionSpacing + Constants.device(iphone: isPhone).bottomTranscriptionSpacing
        
        return CGSize(width: intrinsicWidth, height: height)
    }
    
    func setVissabilityTranslation() {
        translationStackView.isHidden = translation == nil
    }
    
    private func setupUI() {
        translationStackView.isHidden = true
        posLabel.isHidden = pos == nil
        
        mainStackView.alignment    = .center
        mainStackView.distribution = .equalSpacing
        mainStackView.axis         = .vertical
        mainStackView.spacing      = Constants.device(iphone: isPhone).contentStackViewSpacing
        contentStackView.alignment    = .leading
        contentStackView.distribution = .equalSpacing
        contentStackView.axis         = .vertical
        contentStackView.spacing      = Constants.device(iphone: isPhone).contentStackViewSpacing
        contentStackView.setContentHuggingPriority(.required, for: .horizontal)
        let volumeImage = UIImage.Dashboard.manenoVolume?.withRenderingMode(.alwaysTemplate)
        soundButton.backgroundColor = .v2_manenoWhite
        soundButton.setImage(volumeImage, for: .normal)
        soundButton.tintColor    = .v2_manenoTextPrimary

        soundButton.translatesAutoresizingMaskIntoConstraints = false
        
        soundButton.widthAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).buttonHeight).isActive = true
        soundButton.heightAnchor.constraint(equalToConstant: Constants.device(iphone: isPhone).buttonHeight).isActive = true
        soundButton.layer.cornerRadius = Constants.device(iphone: isPhone).buttonHeight / 2
        titleLabel.text      = "Exercitation"
        titleLabel.textColor = .v2_manenoTextPrimary
        titleLabel.font      = Constants.device(iphone: isPhone).titleStyle.font
        
        transcriptionLabel.text      = ""
        transcriptionLabel.textColor = .v2_manenoTextSecondary
        transcriptionLabel.adjustsFontSizeToFitWidth = true
        transcriptionLabel.minimumScaleFactor = 0.5
        transcriptionLabel.font      = Constants.device(iphone: isPhone).transcriptionStyle.font
        
        posLabel.text      = ""
        posLabel.textColor = .v2_manenoTextSecondary
        posLabel.font      = Constants.device(iphone: isPhone).transcriptionStyle.font
        
        translationLabel.text      = ""
        translationLabel.textColor = .v2_manenoTextSecondary
        translationLabel.font      = Constants.device(iphone: isPhone).transcriptionStyle.font

        transcriptionStackView.alignment    = .center
        transcriptionStackView.axis         = .horizontal
        transcriptionStackView.spacing      = Constants.device(iphone: isPhone).transcriptionStackViewSpacing
        translationStackView.alignment    = .center
        translationStackView.axis         = .horizontal
        translationStackView.spacing      = Constants.translationStackViewSpacing

        transcriptionStackView.addArrangedSubview(transcriptionLabel)
        transcriptionStackView.addArrangedSubview(soundButton)
        
        contentStackView.addArrangedSubview(titleLabel)
        flagImageView.widthAnchor.constraint(equalToConstant: Constants.flagImageHeight).isActive = true
        flagImageView.heightAnchor.constraint(equalToConstant: Constants.flagImageHeight).isActive = true
        translationStackView.addArrangedSubview(flagImageView)
        translationStackView.addArrangedSubview(translationLabel)
        
        contentStackView.addArrangedSubview(transcriptionStackView)
        contentStackView.addArrangedSubview(posLabel)
        contentStackView.addArrangedSubview(translationStackView)
        mainStackView.addArrangedSubview(contentStackView)
        addSubview(mainStackView)
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        mainStackView.widthAnchor.constraint(equalToConstant: intrinsicContentSize.width).isActive = true
        mainStackView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        mainStackView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
    }
    
    public func addSoundTarget(_ target: Any?, selector: Selector) {
        soundButton.addTarget(target, action: selector, for: .touchUpInside)
    }
}
