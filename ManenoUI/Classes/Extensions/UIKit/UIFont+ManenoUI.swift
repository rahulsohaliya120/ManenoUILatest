//
//  UIFont+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 25.06.2020.
//

import UIKit

extension UIFont {
    private static let schoolbellFontName          = "Schoolbell"
    private static let balooRegularFontName        = "Baloo-Regular"
    
    private static let montserratRegularFontName   = "Montserrat-Regular"
    private static let montserratMediumFontName    = "Montserrat-Medium"
    private static let montserratBoldFontName      = "Montserrat-Bold"
    private static let montserratExtraBoldFontName = "Montserrat-ExtraBold"
    private static let montserratSemiboldFontName  = "Montserrat-SemiBold"

    
    @objc public class func manenoButton1() -> UIFont {
        return UIFont.manenoBaloonOrSystem(of: 24.0)
    }
    
    @objc public class func manenoButton2() -> UIFont {
        return UIFont.manenoBaloonOrSystem(of: 20.0)
    }
    
    @objc public class func manenoButton3() -> UIFont {
        return UIFont.manenoBaloonOrSystem(of: 16.0)
    }
    
    @objc public class func manenoBaloonOrSystem(of size: CGFloat) -> UIFont {
        return manenoBaloonRegularFont(of: size) ?? UIFont.systemFont(ofSize: size).scaled()
    }
    
    @objc public class func manenoSchoolbellOrSystem(of size: CGFloat) -> UIFont {
        return manenoSchoolbellRegularFont(of: size) ?? UIFont.systemFont(ofSize: size).scaled()
    }
    
    @objc public class func manenoMontserratOrSystem(of size: CGFloat, weight: UIFont.Weight) -> UIFont {
        let defaultFont = UIFont.systemFont(ofSize: size, weight: weight).scaled()
        let font: UIFont?
        
        switch weight {
        case .bold:
            font = UIFont(name: montserratBoldFontName, size: size)?.scaled()
            
        case .regular:
            font = UIFont(name: montserratRegularFontName, size: size)?.scaled()
            
        case .medium:
            font = UIFont(name: montserratMediumFontName, size: size)?.scaled()
            
        case .semibold:
            font = UIFont(name: montserratSemiboldFontName, size: size)?.scaled()
            
        default:
            font = UIFont(name: montserratExtraBoldFontName, size: size)?.scaled()
        }
        
        return font ?? defaultFont
    }
    
    @objc public class func manenoSchoolbellRegularFont(of size: CGFloat) -> UIFont? {
        return UIFont(name: schoolbellFontName, size: size)?.scaled()
    }
    
    @objc public class func manenoBaloonRegularFont(of size: CGFloat) -> UIFont? {
        var fontName = balooRegularFontName
        let suffix = "-Regular"
        if balooRegularFontName.hasSuffix(suffix) {
            fontName = String(balooRegularFontName.dropLast(suffix.count))
        }
        return UIFont(name: fontName, size: size)?.scaled()
    }
    
    public static func loadFonts() {
        var bundle = Bundle(for: ManenoUI.self)
        var success = false
        for fontName in [schoolbellFontName, balooRegularFontName, montserratRegularFontName, montserratMediumFontName, montserratBoldFontName, montserratExtraBoldFontName, montserratSemiboldFontName] {
            if registerFont(bundle: bundle, fontName: fontName, fontExtension: ".ttf") == false {
                ManenoLog("Failed to register font \(fontName)")
            } else {
                success = true
                ManenoLog("Font did register successfully \(fontName)")
            }
        }
        guard !success else { return }

        // Fallback to get bundle from bundle file
        bundle = Bundle(url: bundle.url(forResource: String(describing: ManenoUI.self), withExtension: "bundle")!)!
        for fontName in [schoolbellFontName, balooRegularFontName, montserratRegularFontName, montserratMediumFontName, montserratBoldFontName, montserratExtraBoldFontName, montserratSemiboldFontName] {
            if registerFont(bundle: bundle, fontName: fontName, fontExtension: ".ttf") == false {
                ManenoLog("Failed to register font \(fontName)")
            } else {
                ManenoLog("Font did register successfully \(fontName)")
            }
        }
    }
    
    static func registerFont(bundle: Bundle, fontName: String, fontExtension: String) -> Bool {
        guard let fontURL = bundle.url(forResource: fontName, withExtension: fontExtension) else { return false }
        
        guard let fontDataProvider = CGDataProvider(url: fontURL as CFURL) else { return false }
        guard let font = CGFont(fontDataProvider) else { return false }
        
        var error: Unmanaged<CFError>?
        let success = CTFontManagerRegisterGraphicsFont(font, &error)
        guard success else { return false }
        
        return true
    }
    
}
