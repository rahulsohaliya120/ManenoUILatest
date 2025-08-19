//
//  CloudTransitionViewsConstructor.swift
//  ManenoUI
//
//  Created by Denis Ryzhkov on 16.11.2022.
//

import UIKit

public protocol CloudTransitionViewsConstructor {
    var topCloudsViews: [UIView] { get }
    var bottomCloudsViews: [UIView] { get }
    var cloudsContainerRatio: CGFloat { get }
    
    func addClouds(to containerView: UIView)
    func fade()
    func removeClouds()
}

public class CloudTransitionViewsConstructorImpl: CloudTransitionViewsConstructor {
    
    enum Constants {
        static let cloudsWhiteAspectRatio: CGFloat = 375/442
        static let cloudsBlueAspectRatio: CGFloat = 375/494
        
        static let cloudsBlueImage = UIImage.Clouds.manenoTransitionCloudBlue
        static let cloudsWhiteImage = UIImage.Clouds.manenoTransitionCloudWhite
        static let cloudsSolidColor = UIColor.v2_manenoBackgroundCloudsTransition
        
        static let whiteCloudTag = 100
        static let blueCloudTag = 101
        static let solidCloudTag = 102
    }
    
    enum CloudsType {
        case blue
        case white
    }
    
    public var cloudsContainerRatio: CGFloat { return Constants.cloudsBlueAspectRatio }
    
    public private(set) var topCloudsViews: [UIView] = []
    public private(set) var bottomCloudsViews: [UIView] = []
    
    private var cloudsContainer: UIView?
    
    public init() {}
    
    public func addClouds(to containerView: UIView) {
        cloudsContainer?.removeFromSuperview()
        
        let cloudsContainer = UIView()
        cloudsContainer.translatesAutoresizingMaskIntoConstraints = false
        cloudsContainer.backgroundColor = .clear
        containerView.addSubview(cloudsContainer)
        self.cloudsContainer = cloudsContainer
        
        NSLayoutConstraint.activate([
            cloudsContainer.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            cloudsContainer.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            cloudsContainer.topAnchor.constraint(equalTo: containerView.topAnchor),
            cloudsContainer.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])
        
        addClouds(to: cloudsContainer, position: .top)
        addClouds(to: cloudsContainer, position: .bottom)
    }
    
    public func fade() {
        cloudsContainer?.alpha = 0
    }
    
    public func removeClouds() {
        cloudsContainer?.removeFromSuperview()
        
        topCloudsViews = []
        bottomCloudsViews = []
    }
    
    private func addClouds(to containerView: UIView, position: CloudTransition.CloudsPosition) {
        let cloudsWhiteView = createClouds(of: .white, at: position)
        let cloudBlueView = createClouds(of: .blue, at: position)
        let cloudsSolidView = createCloudsSolidView()
        containerView.addSubview(cloudsWhiteView)
        containerView.addSubview(cloudBlueView)
        containerView.addSubview(cloudsSolidView)
        
        let cloudsWhiteVerticalConstraint: NSLayoutConstraint
        let cloudsBlueVerticalConstraint: NSLayoutConstraint
        let cloudsSolidVerticalConstraint: NSLayoutConstraint
        switch position {
        case .top:
            cloudsWhiteVerticalConstraint = cloudsWhiteView.bottomAnchor.constraint(equalTo: containerView.topAnchor)
            cloudsBlueVerticalConstraint = cloudBlueView.bottomAnchor.constraint(equalTo: containerView.topAnchor)
            cloudsSolidVerticalConstraint = cloudsSolidView.bottomAnchor.constraint(equalTo: cloudsWhiteView.topAnchor)
            topCloudsViews = [cloudsWhiteView, cloudBlueView, cloudsSolidView]
        case .bottom:
            cloudsWhiteVerticalConstraint = cloudsWhiteView.topAnchor.constraint(equalTo: containerView.bottomAnchor)
            cloudsBlueVerticalConstraint = cloudBlueView.topAnchor.constraint(equalTo: containerView.bottomAnchor)
            cloudsSolidVerticalConstraint = cloudsSolidView.topAnchor.constraint(equalTo: cloudsWhiteView.bottomAnchor)
            bottomCloudsViews = [cloudsWhiteView, cloudBlueView, cloudsSolidView]
        }
        
        NSLayoutConstraint.activate([
            cloudsWhiteView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            cloudsWhiteView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            cloudsWhiteVerticalConstraint,
            
            cloudBlueView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            cloudBlueView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            cloudsBlueVerticalConstraint,
            
            cloudsSolidView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            cloudsSolidView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            cloudsSolidView.heightAnchor.constraint(equalTo: containerView.heightAnchor, multiplier: 1),
            cloudsSolidVerticalConstraint
        ])
        
        configureCloudZAxis()
    }
    
    private func configureCloudZAxis() {
        bringWhiteCloudViewToFront(for: .top)
        bringWhiteCloudViewToFront(for: .bottom)
    }
    
    private func bringWhiteCloudViewToFront(for position: CloudTransition.CloudsPosition) {
        let cloudsViews: [UIView]
        
        switch position {
        case .top:
            cloudsViews = topCloudsViews
        case .bottom:
            cloudsViews = bottomCloudsViews
        }
        
        guard let cloudsContainer = cloudsContainer,
        let whiteClouds = cloudsViews.first(where: { $0.tag == Constants.whiteCloudTag }),
        let solidClouds = cloudsViews.first(where: { $0.tag == Constants.solidCloudTag }) else { return }
        
        cloudsContainer.bringSubviewToFront(whiteClouds)
        cloudsContainer.bringSubviewToFront(solidClouds)
    }
    
    private func createClouds(of type: CloudsType, at position: CloudTransition.CloudsPosition) -> UIView {

        var cloudsImage: UIImage?
        let aspectRatio: CGFloat
        let tag: Int
        
        switch type {
        case .blue:
            cloudsImage = Constants.cloudsBlueImage
            aspectRatio = Constants.cloudsBlueAspectRatio
            tag = Constants.blueCloudTag
        case .white:
            cloudsImage = Constants.cloudsWhiteImage
            aspectRatio = Constants.cloudsWhiteAspectRatio
            tag = Constants.whiteCloudTag
        }
        
        switch position {
        case .top:
            if let cgImage = cloudsImage?.cgImage {
                cloudsImage = UIImage(cgImage: cgImage, scale: 1, orientation: .down)
            }
        case .bottom:
            break
        }
        
        let cloudImageView = UIImageView()
        cloudImageView.tag = tag
        cloudImageView.image = cloudsImage
        cloudImageView.translatesAutoresizingMaskIntoConstraints = false
        
        cloudImageView.widthAnchor.constraint(equalTo: cloudImageView.heightAnchor, multiplier: aspectRatio).isActive = true
        
        return cloudImageView
    }
    
    private func createCloudsSolidView() -> UIView {
        let view = UIView()
        view.tag = Constants.solidCloudTag
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = Constants.cloudsSolidColor
        return view
    }
}
