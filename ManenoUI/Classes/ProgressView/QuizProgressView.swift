//
//  QuizProgressView.swift
//  lottie-ios
//
//  Created by Evgeniya on 16.02.2022.
//

import UIKit

public class QuizProgressView: UIView {
    private let backgroundView = UIView()
    private let statusImageView = UIImageView()
    
    public enum Status {
        case inProgress
        case success
        case failure
        case none
    }
    
    public var status: Status = .inProgress {
        didSet {
            updateState()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        updateState()
        
        backgroundView.backgroundColor = .v2_manenoBlueLight
        addSubview(backgroundView)
        backgroundView.translatesAutoresizingMaskIntoConstraints = false
        backgroundView.heightAnchor.constraint(equalToConstant: 8.0).isActive = true
        backgroundView.leftAnchor.constraint(equalTo: leftAnchor).isActive = true
        backgroundView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        backgroundView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        
        addSubview(statusImageView)
        statusImageView.translatesAutoresizingMaskIntoConstraints = false
        
        statusImageView.heightAnchor.constraint(equalTo: statusImageView.widthAnchor).isActive = true
        statusImageView.heightAnchor.constraint(equalTo: heightAnchor).isActive = true
        
        statusImageView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        statusImageView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        backgroundView.layer.cornerRadius = backgroundView.bounds.height / 2
    }
    
    private func updateState() {
        switch status {
        case .inProgress:
            statusImageView.image = .ProgressBar.question
            backgroundView.backgroundColor = .v2_manenoBlueLight

        case .success:
            statusImageView.image = .Colored.manenoCheckOn
            backgroundView.backgroundColor = .v2_manenoBlueLight
            
        case .failure:
            statusImageView.image = .Colored.manenoCloseRed
            backgroundView.backgroundColor = .v2_manenoBlueLight

        case .none:
            statusImageView.image = nil
            backgroundView.backgroundColor = .v2_manenoBlue2
        }
    }
}
