//
//  TopCloudTransitionViewsConstructor.swift
//  ManenoUI
//
//  Created by Denis Ryzhkov on 22.11.2022.
//

import UIKit

public protocol TopCloudTransitionViewsConstructor {
    var cloudsContainer: UIView? { get }
    var cloudsContainerHeight: CGFloat? { get }
    
    func addClouds(to containerView: UIView)
    func fade()
    func removeClouds()
}

public class TopCloudTransitionViewsConstructorImpl: TopCloudTransitionViewsConstructor {
    
    enum Constants {
        case iPhone
        case iPad
        
        var cloudsImage: UIImage? {
            switch self {
            case .iPhone: return UIImage.Clouds.manenoTransitionCloudTopIphone
            case .iPad: return UIImage.Clouds.manenoTransitionCloudTopIpad
            }
        }
        
        var cloudsAspectRatio: CGFloat {
            switch self {
            case .iPhone: return 375/176
            case .iPad: return 813/206
            }
        }
        
        static let gradientColors: [UIColor] = [
            UIColor.v2_manenoBackgroundCloudsTransitionGradientStart,
            UIColor.v2_manenoBackgroundCloudsTransitionGradientStart,
            UIColor.v2_manenoBackgroundCloudsTransitionGradientEnd
        ]
        static let gradientLocations: [Double] = [0, 0.2, 1]
    }
    
    public private(set) var cloudsContainer: UIView?
    public private(set) var cloudsContainerHeight: CGFloat?
    
    private var deviceType: Constants {
        let isIphone = (UIDevice.current.userInterfaceIdiom == .phone)
        return isIphone ? .iPhone : .iPad
    }
    
    public init() {}
    
    public func addClouds(to containerView: UIView) {
        cloudsContainer?.removeFromSuperview()
        
        let cloudsHeight = containerView.frame.width / deviceType.cloudsAspectRatio
        let cloudsViewConstant = cloudsHeight / 2
        self.cloudsContainerHeight = cloudsHeight - cloudsViewConstant + containerView.frame.height
        
        let cloudsContainer = UIView()
        cloudsContainer.translatesAutoresizingMaskIntoConstraints = false
        cloudsContainer.backgroundColor = .clear
        containerView.addSubview(cloudsContainer)
        self.cloudsContainer = cloudsContainer
        
        NSLayoutConstraint.activate([
            cloudsContainer.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            cloudsContainer.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            cloudsContainer.bottomAnchor.constraint(equalTo: containerView.topAnchor)
        ])
        
        let cloudsView = createClouds()
        let cloudsBackgroundView = createCloudsBackgroundView()
        cloudsContainer.addSubview(cloudsBackgroundView)
        cloudsContainer.addSubview(cloudsView)
        
        NSLayoutConstraint.activate([
            cloudsView.leadingAnchor.constraint(equalTo: cloudsContainer.leadingAnchor),
            cloudsView.trailingAnchor.constraint(equalTo: cloudsContainer.trailingAnchor),
            cloudsView.bottomAnchor.constraint(equalTo: cloudsContainer.bottomAnchor),
            
            cloudsBackgroundView.leadingAnchor.constraint(equalTo: cloudsContainer.leadingAnchor),
            cloudsBackgroundView.trailingAnchor.constraint(equalTo: cloudsContainer.trailingAnchor),
            cloudsBackgroundView.topAnchor.constraint(equalTo: cloudsContainer.topAnchor),
            cloudsBackgroundView.bottomAnchor.constraint(equalTo: cloudsView.topAnchor, constant: cloudsViewConstant),
            cloudsBackgroundView.heightAnchor.constraint(equalTo: containerView.heightAnchor)
        ])
    }
    
    public func fade() {
        cloudsContainer?.alpha = 0
    }
    
    public func removeClouds() {
        cloudsContainer?.removeFromSuperview()
        cloudsContainer = nil
        cloudsContainerHeight = nil
    }
    
    private func createClouds() -> UIView {
        let cloudsImage = deviceType.cloudsImage
        let aspectRatio = deviceType.cloudsAspectRatio
        
        let cloudImageView = UIImageView()
        cloudImageView.image = cloudsImage
        cloudImageView.translatesAutoresizingMaskIntoConstraints = false
        
        cloudImageView.widthAnchor.constraint(equalTo: cloudImageView.heightAnchor, multiplier: aspectRatio).isActive = true
        
        return cloudImageView
    }
    
    private func createCloudsBackgroundView() -> UIView {
        let view = ManenoGradientView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.setupGradient(Constants.gradientColors, direction: .bottomToTop, locations: Constants.gradientLocations)
        return view
    }
}
