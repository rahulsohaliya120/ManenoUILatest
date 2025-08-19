//
//  BookAnimationView.swift
//  ManenoUI
//
//  Created by Evgeniya on 16.09.2020.
//

import Foundation
import UIKit

public class BookAnimationView: UIView, NSCopying {
    private var leftSideImageViews  = [UIImageView]()
    private var rightSideImageViews = [UIImageView]()
    private var openedImageViews    = [UIImageView]()
    private var bookShift: CGFloat {
        return bounds.width * 0.3
    }
    private let middlePageScaleFactor: CGFloat = 1.05// only middle pages are images, don't want to show sheets on bg, so we scale them
    
    let sheetsData: [BookAnimationSheetData]

    public var scaleFactor: CGFloat {
        return 1 / bounds.width * 0.5
    }
    
    public enum AnimationDirection {
        case open
        case close
    }
    
    private(set) var state: AnimationDirection
    
    public var animationPoints: [Double]
    public var rotationPoints: [CGFloat]
    
    public convenience init(frame: CGRect, numberOfSheets: Int, coverImage: UIImage?, coverBgColor: UIColor,
                            leftImage: UIImage?, rightImage: UIImage?, initialState: AnimationDirection) {
        var tempSheets = [BookAnimationSheetData]()
        let cover  = BookAnimationSheetData(leftImage: nil, leftColor: coverBgColor, leftImageInsets: .zero,
                                            rightImage: coverImage, rigthColor: coverBgColor, rightImageInsets: .zero,
                                            contentInsets: .zero)
        tempSheets.append(cover)
        _ = (0..<numberOfSheets/2).map { (index) -> Void in
            let color = (index % 2) == 1 ? #colorLiteral(red: 0.9490196078, green: 0.9490196078, blue: 0.9490196078, alpha: 1) : #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1)
            tempSheets.append(BookAnimationSheetData(leftColor: color, rightColor: .white, contentInsets: .zero))
        }
        let leftMiddleSheet = BookAnimationSheetData(leftImage: nil, leftColor: .clear, leftImageAlign: .center,
                                                     rightImage: leftImage, rigthColor: .clear, righImageAlign: .fullScreen)
        
        
        let rightMiddleSheet = BookAnimationSheetData(leftImage: rightImage, leftColor: .clear, leftImageAlign: .center,
                                                      rightImage: nil, rigthColor: .clear, righImageAlign: .center)
        tempSheets.append(leftMiddleSheet)
        tempSheets.append(rightMiddleSheet)
        _ = (0..<numberOfSheets/2).map { (index) -> Void in
            let color = (index % 2) == 1 ? #colorLiteral(red: 0.8588235294, green: 0.8588235294, blue: 0.8588235294, alpha: 1) : #colorLiteral(red: 0.8431372549, green: 0.8431372549, blue: 0.8431372549, alpha: 1)
            tempSheets.append(BookAnimationSheetData(leftColor: color, rightColor: .white, contentInsets: .zero))
        }
        let lastPage = BookAnimationSheetData(leftImage: nil, leftColor: coverBgColor, leftImageInsets: .zero,
                                              rightImage: nil, rigthColor: coverBgColor, rightImageInsets: .zero,
                                              contentInsets: .zero)
        tempSheets.append(lastPage)
        self.init(frame: frame, sheetsData: tempSheets, initialState: initialState)
    }
    
    public init(frame: CGRect, sheetsData: [BookAnimationSheetData], initialState: AnimationDirection) {
        self.sheetsData = sheetsData
        self.state      = initialState
        let minStep = 0.9/Double(sheetsData.count)
        self.animationPoints = (0..<sheetsData.count).map({ (index) -> Double in
            return minStep * Double(index)
        })
        
        let leftSideRotationPoints = (0...sheetsData.count/2).map({ (index) -> CGFloat in
            return CGFloat(minStep * 2) * CGFloat(index)
        })
        self.rotationPoints = leftSideRotationPoints + leftSideRotationPoints.reversed()
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func copy(with zone: NSZone? = nil) -> Any {
        let copy = BookAnimationView(frame: frame, sheetsData: sheetsData, initialState: state)
        copy.leftSideImageViews  = leftSideImageViews
        copy.rightSideImageViews = rightSideImageViews
        copy.openedImageViews    = openedImageViews
        copy.animationPoints     = animationPoints
        copy.rotationPoints      = rotationPoints

        copy.setup()
        switch state {
        case .close:
            copy.forceClose()
        case .open:
            copy.forceOpen()
        }
        
        copy.transform = transform
        copy.clipsToBounds = clipsToBounds
        return copy
    }
    
    private func setup() {
        rightSideImageViews.removeAll()
        leftSideImageViews.removeAll()
        openedImageViews.removeAll()
        
        _ = subviews.compactMap({ $0.removeFromSuperview() })
        
        let aspectRatio: CGFloat = 0.62
        let sheetWidth = bounds.width * aspectRatio
        let bookFrame = CGRect(x: (bounds.width - sheetWidth)/2, y: 0, width: sheetWidth, height: bounds.height)
        
        for i in sheetsData.count/2..<sheetsData.count {
            let sheetData = sheetsData[i]
            let contentFrame = CGRect(x: bookFrame.minX + sheetData.contentInsets.left,
                                      y: bookFrame.minY + sheetData.contentInsets.top,
                                      width: bookFrame.width - sheetData.contentInsets.left - sheetData.contentInsets.right,
                                      height: bookFrame.height - sheetData.contentInsets.top - sheetData.contentInsets.bottom)
            let openedImageView               = UIImageView(frame: contentFrame)
            openedImageView.image             = sheetData.leftImage
            openedImageView.backgroundColor   = sheetData.leftColor
            openedImageView.layer.anchorPoint = CGPoint(x: 1, y: 0.5)
            openedImageViews.append(openedImageView)
        }
        
        for i in 0..<sheetsData.count/2 {
            let sheetData = sheetsData[i]
            let contentFrame = CGRect(x: bookFrame.minX + sheetData.contentInsets.left,
                                      y: bookFrame.minY + sheetData.contentInsets.top,
                                      width: bookFrame.width - sheetData.contentInsets.left - sheetData.contentInsets.right,
                                      height: bookFrame.height - sheetData.contentInsets.top - sheetData.contentInsets.bottom)
            let leftImageView               = UIImageView(frame: contentFrame)
            leftImageView.image             = sheetData.leftImage
            
            leftImageView.backgroundColor   = sheetData.leftColor
            leftImageView.layer.anchorPoint = CGPoint(x: 1, y: 0.5)
            leftSideImageViews.append(leftImageView)
            
            let rightImageView               = UIImageView(frame: contentFrame)
            rightImageView.image             = sheetData.rightImage
            rightImageView.backgroundColor   = sheetData.rigthColor
            rightImageView.layer.anchorPoint = CGPoint(x: 0, y: 0.5)
            rightSideImageViews.append(rightImageView)
        }
        
        setupMiddleLeftSheet()
        setupMiddleRightSheet()
        
        _ = (openedImageViews.reversed() + leftSideImageViews + rightSideImageViews.reversed()).compactMap({ self.addSubview($0) })
        
        if self.state == .open {
            forceOpen()
        } else {
            forceClose()
        }
    }
    
    private func setupMiddleLeftSheet() {
        if let middleRightSideView = leftSideImageViews.last, let middleLeftSideView = rightSideImageViews.last {
            let lastIndex = leftSideImageViews.count - 1
            let leftSideImg = UIImage.image(named: "manenoUI_leftSheet")?.flipImage()
            let rightSideImg = UIImage.image(named: "manenoUI_leftSheet")
            setupSheet(sheetsData[lastIndex],
                       leftSideView: middleLeftSideView,
                       rightSideView: middleRightSideView,
                       leftBgImage: leftSideImg,
                       rightBgImage: rightSideImg)
        }
    }
    
    private func setupMiddleRightSheet() {
        if let middleLeftSideView = openedImageViews.first {
            let viewIndex = sheetsData.count / 2
            let leftSideImg = UIImage.image(named: "manenoUI_rightSheet")
            setupSheet(sheetsData[viewIndex],
                       leftSideView: middleLeftSideView,
                       rightSideView: nil,
                       leftBgImage: leftSideImg,
                       rightBgImage: nil)
        }
    }
    
    private func setupSheet(_ sheetsData: BookAnimationSheetData,
                            leftSideView: UIImageView,
                            rightSideView: UIImageView?,
                            leftBgImage: UIImage?,
                            rightBgImage: UIImage?) {
        leftSideView.backgroundColor = sheetsData.leftColor
        let verticalInset: CGFloat = 140.0 / 500.0
        let leftInset    : CGFloat = 23.0 / 500.0
        let rightInset   : CGFloat = 23.0 / 500.0
        
        let topInset = (-1 + middlePageScaleFactor)
        let fullScreenInset = UIEdgeInsets(top:topInset, left: 0, bottom: topInset, right: 0)

        let centerInsets = UIEdgeInsets(top: verticalInset, left: leftInset, bottom: verticalInset, right: rightInset)
        
        if let customLeftImage = sheetsData.leftImage {
            if let leftInsets = sheetsData.leftImageInsets {
                leftSideView.mergeImage(bottomImage: leftBgImage, topImage: customLeftImage, topInsets: leftInsets)
            } else if sheetsData.leftImageAlign == .fullScreen {
                leftSideView.mergeImage(bottomImage: leftBgImage, topImage: customLeftImage, topInsets: fullScreenInset)
            } else {
                leftSideView.mergeImage(bottomImage: leftBgImage, topImage: customLeftImage, topInsets: centerInsets)
            }
        } else {
            leftSideView.image = leftBgImage

        }
        
        guard let rightSideView = rightSideView else { return }
        rightSideView.backgroundColor = sheetsData.rigthColor

        if let customRightImage = sheetsData.rightImage {
            
            if let rightInsets = sheetsData.rightImageInsets {
                rightSideView.mergeImage(bottomImage: rightBgImage, topImage: customRightImage, topInsets: rightInsets)
            } else if sheetsData.rightImageAlign == .fullScreen {
                rightSideView.mergeImage(bottomImage: rightBgImage, topImage: customRightImage, topInsets: fullScreenInset)
            } else {
                rightSideView.mergeImage(bottomImage: rightBgImage, topImage: customRightImage, topInsets: centerInsets)
            }
        } else {
            rightSideView.image = rightBgImage
        }
    }
    
    private func isMiddlePage(_ view: UIView) -> Bool {
        let middleRightSideView = leftSideImageViews.last
        let middleLeftSideView = rightSideImageViews.last
        let openedLeftSideView = openedImageViews.first
        return view == middleRightSideView || view == middleLeftSideView || view == openedLeftSideView
    }
    
    //MARK: - Public
    
    public func forceOpen() {
        openAnimation(duration: 0.0, animationPoints: animationPoints, rotationPoints: rotationPoints)
    }
    
    public func forceClose() {
        closeAnimation(duration: 0.0, animationPoints: animationPoints, rotationPoints: rotationPoints)
    }
    
    public func animate(duration: Double = 2.0) {
        switch self.state {
        case .open:
            forceOpen()
            closeAnimation(duration: duration, animationPoints: animationPoints, rotationPoints: rotationPoints)
            
        case .close:
            forceClose()
            openAnimation(duration: duration, animationPoints: animationPoints, rotationPoints: rotationPoints)
        }
    }
    
    //MARK: - Page View Animation
    
    private func closeAnimation(duration: Double, animationPoints: [Double], rotationPoints: [CGFloat]) {
        let sheetAnimationDuration = duration / Double(sheetsData.count)
        let halfBookIndex = sheetsData.count / 2

        if animationPoints.count < sheetsData.count {
            fatalError("Wrong number of animation points. Should be \(sheetsData.count). Now it's \(animationPoints.count)")
        }
        
        if rotationPoints.count < sheetsData.count{
            fatalError("Wrong number of rotation points. Should be \(sheetsData.count). Now it's \(rotationPoints.count)")
        }
        for i in 0..<openedImageViews.count  {
            let openedView  = openedImageViews[i]
            let delay = (1 - animationPoints[halfBookIndex + i]) * sheetAnimationDuration
            
            let rotationInfluence = rotationPoints[i]
            
            closeHalfRotationSheetAnimation(duration: sheetAnimationDuration, delay: delay, rotationFactor: rotationInfluence, view: openedView)
        }
        
        UIView.animate(withDuration: sheetAnimationDuration) {
            self.layer.transform = CATransform3DMakeTranslation(0, 0, 0)
        }
        
        for i in 0..<halfBookIndex {
            let animationRevesedPoint = animationPoints[halfBookIndex - i + 1]
            let delay = (1 - animationRevesedPoint) * sheetAnimationDuration
            
            let rotationInfluence = rotationPoints[i]
            let leftView  = leftSideImageViews.reversed()[i]
            let rightView = rightSideImageViews.reversed()[i]
                        
            closeLeafingAnimation(duration: sheetAnimationDuration, delay: delay, rotationFactor: rotationInfluence, leftView: leftView, rightView: rightView)
        }
        state = .close
    }
    
    private func openAnimation(duration: Double, animationPoints: [Double], rotationPoints: [CGFloat]) {
        let sheetAnimationDuration = duration / Double(sheetsData.count)
        let halfBookIndex = sheetsData.count / 2
        
        if animationPoints.count < sheetsData.count {
            fatalError("Wrong number of animation points. Should be \(sheetsData.count). Now it's \(animationPoints.count)")
        }
        
        if rotationPoints.count < sheetsData.count{
            fatalError("Wrong number of rotation points. Should be \(sheetsData.count). Now it's \(animationPoints.count)")
        }
        
        for i in 0..<halfBookIndex {
            let delay = animationPoints[i] * sheetAnimationDuration
            let rotationInfluence = rotationPoints[i]
            let leftView  = leftSideImageViews[i]
            let rightView = rightSideImageViews[i]
            
            openLeafingAnimation(duration: sheetAnimationDuration, delay: delay, rotationFactor: rotationInfluence, leftView: leftView, rightView: rightView)
        }
        
        UIView.animate(withDuration: sheetAnimationDuration) {
            self.layer.transform = CATransform3DMakeTranslation(self.bookShift, 0, 0)
        }
        
        for i in 0..<openedImageViews.count  {
            let openedView  = openedImageViews[i]
            let delay = animationPoints[i + halfBookIndex] * sheetAnimationDuration
            let rotationInfluence = rotationPoints[i + halfBookIndex]

            openHalfRotationSheetAnimation(duration: sheetAnimationDuration, delay: delay, rotationFactor: rotationInfluence, view: openedView)
        }
        state = .open
    }
    
    private func openLeafingAnimation(duration: Double, delay: Double, rotationFactor: CGFloat, leftView: UIView, rightView: UIView) {
        let leftViewAnimation = {
            let rotationTransform = self.rightToCenterTransformation(shift: 1)
            let scaleTransform: CATransform3D
            
            if self.isMiddlePage(leftView) {
                scaleTransform = CATransform3DScale(rotationTransform, 0.9, self.middlePageScaleFactor, 1)
            } else {
                scaleTransform = CATransform3DScale(rotationTransform, 0.9, 1, 1)
            }
            rightView.layer.transform = scaleTransform
        }
        
        let rightViewAnimation = {
            let rotationTransform = self.centerToLeftTransformation(shift: rotationFactor)
            let scaleTransform: CATransform3D
            if self.isMiddlePage(rightView) {
                scaleTransform = CATransform3DScale(rotationTransform, 0.9, self.middlePageScaleFactor, 1)
            } else {
                scaleTransform = CATransform3DScale(rotationTransform, 0.9, 1, 1)
            }
            leftView.layer.transform = scaleTransform
        }
        
        if duration > 0 {
            if self.isMiddlePage(leftView) {
                leftView.layer.transform = CATransform3DScale(leftView.layer.transform, 1, self.middlePageScaleFactor, 1)
            }
            UIView.animate(withDuration: duration/2, delay: delay, options: [.curveEaseIn], animations: {
                leftViewAnimation()
            }) { (_) in
                if self.isMiddlePage(rightView) {
                    rightView.layer.transform = CATransform3DScale(rightView.layer.transform, 1, self.middlePageScaleFactor, 1)
                }
                UIView.animate(withDuration: duration/2, delay: 0, options: [.curveEaseOut], animations: {
                    rightViewAnimation()
                }) { (_) in  }
            }
        } else {
            leftViewAnimation()
            rightViewAnimation()
        }
    }
    
    private func closeLeafingAnimation(duration: Double, delay: Double, rotationFactor: CGFloat, leftView: UIView, rightView: UIView) {
        let leftViewAnimation = {
            let rotationTransform = self.rightToCenterTransformation(shift: -1)
            leftView.layer.transform = CATransform3DScale(rotationTransform, 1, 1, 1)
        }
        
        let rightViewAnimation = {
            rightView.transform = .identity
        }
        
        if duration > 0 {
            UIView.animate(withDuration: duration/2, delay: delay, options: [.curveEaseIn], animations: {
                leftViewAnimation()
            }) { (_) in
                UIView.animate(withDuration: duration/2, delay: 0, options: [.curveEaseOut], animations: {
                    rightViewAnimation()
                }) { (_) in  }
            }
        } else {
            leftViewAnimation()
            rightViewAnimation()
        }
    }
    
    private func openHalfRotationSheetAnimation(duration: Double, delay: Double, rotationFactor: CGFloat, view: UIView) {
        if self.isMiddlePage(view) {
            view.layer.transform = CATransform3DScale(view.layer.transform, 1, 1, 1)
        }
        UIView.animate(withDuration: duration/2, delay: delay, options: [.curveEaseOut], animations: {
            let rotationTransform = self.rightToCenterTransformation(shift: -rotationFactor)
            let scaleTransform: CATransform3D
            if self.isMiddlePage(view) {
                scaleTransform = CATransform3DScale(rotationTransform, 0.8, self.middlePageScaleFactor, 1)
            } else {
                scaleTransform = CATransform3DScale(rotationTransform, 0.8, 1, 1)
            }
            view.layer.transform = scaleTransform
        }) { (_) in }
    }
    
    private func closeHalfRotationSheetAnimation(duration: Double, delay: Double, rotationFactor: CGFloat, view: UIView) {
        UIView.animate(withDuration: duration/2, delay: delay, options: [.curveEaseOut], animations: {
            let rotationTransform = self.centerToLeftTransformation(shift: -1)
            view.layer.transform = CATransform3DScale(rotationTransform, 1, 1, 1)
        }) { (_) in }
    }
    
    //MARK: - Base Page animation
    
     private func rightToCenterTransformation(shift: CGFloat) -> CATransform3D {
         var transform = CATransform3DIdentity
         transform.m34 = -scaleFactor
         
         let sheetShift = shift * 0.5
         return CATransform3DRotate(transform, (sheetShift * .pi) + .pi, 0, 1, 0)
     }
     
     private func centerToLeftTransformation(shift: CGFloat) -> CATransform3D {
         var leftTransform = CATransform3DIdentity
         leftTransform.m34 = -scaleFactor
         
         let sheetShift = shift * 0.5
         return CATransform3DRotate(leftTransform, sheetShift * .pi, 0, 1, 0)
     }

}
