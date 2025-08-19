//
//  UIImage+ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 11.07.2020.
//

import UIKit
import Accelerate

public extension UIImage {
    //For ObjC
    @objc static let manenoUpIcon = Fill.manenoUp
    @objc static let manenoAlarmIcon = Alert.manenoAlarm
    
    static let manenoNewChild = Colored.manenoUI_add_child
    
    static let manenoAudio            = UIImage.image(named: "manenoUI_audio")
    static let manenoBook             = UIImage.image(named: "manenoUI_book")
    static let manenoAccessible       = UIImage.image(named: "manenoUI_accessibility")
    static let manenoFilter           = UIImage.image(named: "manenoUI_filter")
    static let manenoStar             = UIImage.image(named: "manenoUI_star")
    static let manenoStarDeselected   = UIImage.image(named: "manenoUI_star_deselected")
    static let manenoButtonBack       = UIImage.image(named: "manenoUI_button_back")
    static let manenoButtonUnmute     = UIImage.image(named: "manenoUI_button_unmute")
    static let manenoButtonMute       = UIImage.image(named: "manenoUI_button_mute")
    static let manenoButtonArrow      = UIImage.image(named: "manenoUI_button_arrowdown")
    static let manenoButtonArrowNext  = UIImage.image(named: "manenoUI_button_arrow_right")
    static let manenoButtonPlus       = UIImage.image(named: "tabbaricon_speed_plus")
    static let manenoButtonMinus      = UIImage.image(named: "tabbaricon_speed_minus")
    static let manenoButtonQuizz      = UIImage.image(named: "tabbaricon_quizz_button")
    static let manenoButtonUndo      = UIImage.image(named: "tabbaricon_undo")

    enum ProgressBar {
        public static let success = UIImage.image(named: "progress_bar_success")
        public static let question = UIImage.image(named: "progress_bar_question")
    }
    
    enum TipsPopup {
        public static let starSelected = UIImage.image(named: "manenoUI_popup_star_highlight")
        public static let starDeselected = UIImage.image(named: "manenoUI_popup_star_deselected")
        public static let exercitation = UIImage.image(named: "manenoUI_popup_exercitation")
        public static let library = UIImage.image(named: "manenoUI_popup_book")
        public static let island  = UIImage.image(named: "manenoUI_popup_tips_island")
        public static let books   = UIImage.image(named: "manenoUI_popup_tips_books")
        public static let dragon  = UIImage.image(named: "manenoUI_popup_baby_dragon")
        public static let bell    = UIImage.image(named: "manenoUI_popup_bell")
        public static let dragons = UIImage.image(named: "manenoUI_popup_dragons")
        public static let reads   = UIImage.image(named: "manenoUI_popup_reads")
        public static let coins   = UIImage.image(named: "manenoUI_popup_coins")
    }
    
    enum Popup {
        public static let associatedAccount = UIImage.image(named: "manenoUI_popup_accotiated_acc")
        public static let background        = UIImage.image(named: "manenoUI_popup_background")
        public static let smallBabyDragon       = UIImage.image(named: "manenoUI_popup_baby_dragon_icon")
    }
    
    enum Alert {
        public static let manenoAlarm  = UIImage.image(named: "manenoUI_popup_alarm")
        public static let manenoLock = UIImage.image(named: "manenoUI_functions_lock")
        public static let manenoLockWhite = UIImage.image(named: "manenoUI_functions_lock_white")
        public static let manenoMedal = UIImage.image(named: "manenoUI_functions_medal")
    }
    
    enum Function {
        static let manenoBag  = UIImage.image(named: "manenoUI_functions_bag")
        static let manenoShop = UIImage.image(named: "manenoUI_functions_shop")
        static let manenoDances = UIImage.image(named: "manenoUI_music_icon")
    }
    
    enum Colored {
        static let manenoAcceptCall   = UIImage.image(named: "manenoUI_button_acceptCall")
        static let manenoAddUser      = UIImage.image(named: "manenoUI_add_user")
        static let manenoUI_add_child = UIImage.image(named: "manenoUI_add_child")
        static let manenoAdd          = UIImage.image(named: "manenoUI_button_add")
        static let manenoCancelCall   = UIImage.image(named: "manenoUI_button_cancelCall")
        static let manenoClose        = UIImage.image(named: "manenoUI_button_close")
        static let manenoQuestion     = UIImage.image(named: "manenoUI_button_question")
        static let manenoCheckmark    = UIImage.image(named: "manenoUI_button_checkmark")
        static let manenoPlay              = UIImage.image(named: "manenoUI_button_play")
        static let manenoSwipe             = UIImage.image(named: "manenoUI_button_swipe_next")
        static let manenoEdit            = UIImage.image(named: "manenoUI_button_edit")
        static let manenoEditGray           = UIImage.image(named: "manenoUI_button_edit_gray")
        public static let manenoCloseWhite          = UIImage.image(named: "manenoUI_button_close_white")
        
        public static let manenoFire   = UIImage.image(named: "manenoUI_icon_fire")
        public static let manenoUnmute = UIImage.image(named: "manenoUI_button_whiteMute")
        public static let manenoMute   = UIImage.image(named: "manenoUI_button_whiteUnmute")

        public static let manenoStar1             = UIImage.image(named: "manenoUI_star1")
        public static let manenoCoins             = UIImage.image(named: "manenoUI_coins")
        public static let manenoTime              = UIImage.image(named: "manenoUI_time")
        public static let manenoHourglass         = UIImage.image(named: "manenoUI_hourglass")
        public static let manenoCheckOn           = UIImage.image(named: "manenoUI_check_on")
        public static let manenoCloseRed          = UIImage.image(named: "manenoUI_close")
        public static let manenoAttention         = UIImage.image(named: "manenoUI_attention")
        public static let manenoCoint             = UIImage.image(named: "manenoUI_coint")
        public static let manenoMoney             = UIImage.image(named: "manenoUI_money")
        public static let manenoEngland           = UIImage.image(named: "manenoUI_flag_england")
        public static let manenoDenmark           = UIImage.image(named: "manenoUI_flag_denmark")
        public static let manenoGerman            = UIImage.image(named: "manenoUI_flag_german")
        public static let manenoFinland           = UIImage.image(named: "manenoUI_flag_finland")
        public static let manenoArrowDown         = UIImage.image(named: "manenUI_arrow_down")
        public static let manenoArrowUp           = UIImage.image(named: "manenUI_arrow_up")
        public static let manenoInfo              = UIImage.image(named: "manenoUI_info")
        public static let manenoPaywallCheckmark  = UIImage.image(named: "manenoUI_paywall_checkmark")
        public static let manenoDiamond           = UIImage.image(named: "manenoUI_diamond")
        public static let manenoScreenTime        = UIImage.image(named: "ic_screen_time")
        public static let manenoScreenTimeStop    = UIImage.image(named: "ic_screen_time_stop")
    }
    
    enum Dashboard {
        public static let manenoLevel            = UIImage.image(named: "manenoUI_dashboard_icon_level")
        public static let manenoBuddyReading     = UIImage.image(named: "manenoUI_dashboard_icon_buddy_reading")
        public static let manenoClarity          = UIImage.image(named: "manenoUI_dashboard_icon_clarity")
        public static let manenoSubscriptions    = UIImage.image(named: "manenoUI_dashboard_icon_subscriptions")
        public static let manenoMemberships      = UIImage.image(named: "manenoUI_dashboard_icon_memberships")
        public static let manenoPersonalDetails  = UIImage.image(named: "manenoUI_dashboard_icon_personal_details")
        public static let manenoReadingSettings  = UIImage.image(named: "manenoUI_dashboard_icon_reading_settings")
        public static let manenoEarphones        = UIImage.image(named: "manenoUI_dashboard_icon_earphones")
        public static let manenoBook             = UIImage.image(named: "manenoUI_dashboard_icon_book")
        public static let manenoAccessibile      = UIImage.image(named: "manenoUI_dashboard_icon_accessibility")
        public static let manenoSearch           = UIImage.image(named: "manenoUI_dashboard_icon_search")
        public static let manenoSpeed            = UIImage.image(named: "manenoUI_dashboard_icon_speed")
        public static let manenoVolume           = UIImage.image(named: "manenoUI_dashboard_icon_volume")
        public static let manenoMusic            = UIImage.image(named: "manenoUI_dashboard_icon_music")
        public static let manenoCheckmark        = UIImage.image(named: "manenoUI_dashboard_icon_checkmark")
        public static let manenoCheckboxBorder   = UIImage.image(named: "manenoUI_dashboard_icon_checkbox_border")
        public static let manenoRabbit           = UIImage.image(named: "manenoUI_dashboard_icon_rabbit")
        public static let manenoTurtle           = UIImage.image(named: "manenoUI_dashboard_icon_turtle")
        public static let manenoClose            = UIImage.image(named: "manenoUI_dashboard_icon_close")
        public static let manenoSearch1          = UIImage.image(named: "manenoUI_dashboard_icon_search-1")
        public static let manenoDownload         = UIImage.image(named: "manenoUI_dashboard_icon_download")
        public static let manenoHeart            = UIImage.image(named: "manenoUI_dashboard_icon_heart")
        public static let manenoFace             = UIImage.image(named: "manenoUI_dashboard_icon_face")
        public static let manenoWrench           = UIImage.image(named: "manenoUI_dashboard_icon_wrench")
        public static let manenoLenghtShort      = UIImage.image(named: "manenoUI_dashboard_icon_lenght_short")
        public static let manenoLengthLong       = UIImage.image(named: "manenoUI_dashboard_icon_length_long")
        public static let manenoLengthMedium     = UIImage.image(named: "manenoUI_dashboard_icon_length_medium")
        public static let manenoReadingPlan      = UIImage.image(named: "manenoUI_dashboard_icon_reading_plan")
    }
    
    enum Others {
        public static let manenoHeart            = UIImage.image(named: "manenoUI_heart")
        public static let manenoHeartDeselect    = UIImage.image(named: "manenoUI_heart_deselected")
        public static let manenoDownloadFilled   = UIImage.image(named: "manenoUI_download_filled")
        public static let manenoBookmark         = UIImage.image(named: "manenoUI_bookmark")
        public static let manenoBookmarkDeselect = UIImage.image(named: "manenoUI_bookmark_deselected")
    }
    
    enum Fill {
        public static let manenoButtonPrev     = UIImage.image(named: "manenoUI_fill_icon_arrow_prev")
        public static let manenoButtonNext     = UIImage.image(named: "manenoUI_fill_icon_arrow_next")
        public static let manenoCoinsMinus     = UIImage.image(named: "manenoUI_fill_icon_coins_minus")
        public static let manenoCoinsPlus      = UIImage.image(named: "manenoUI_fill_icon_coins_plus")
        public static let manenoFlash          = UIImage.image(named: "manenoUI_fill_icon_flash")
        public static let manenoDragon         = UIImage.image(named: "manenoUI_fill_icon_dragon")
        public static let manenoNotificationOn = UIImage.image(named: "manenoUI_fill_icon_notification_on")
        public static let manenoNotification   = UIImage.image(named: "manenoUI_fill_icon_notification")
        public static let manenoPause          = UIImage.image(named: "manenoUI_fill_icon_pause")
        public static let manenoRocket         = UIImage.image(named: "manenoUI_fill_icon_rocket")
        public static let manenoStop           = UIImage.image(named: "manenoUI_fill_icon_stop")
        public static let manenoPlay           = UIImage.image(named: "manenoUI_fill_icon_play")
        public static let manenoBook           = UIImage.image(named: "manenoUI_fill_icon_book")
        public static let manenoPeople         = UIImage.image(named: "manenoUI_fill_icon_people")
        public static let manenoProfile        = UIImage.image(named: "manenoUI_fill_icon_profile")
        public static let manenoStar           = UIImage.image(named: "manenoUI_fill_icon_star")
        public static let manenoArrowLeft      = UIImage.image(named: "manenoUI_fill_icon_arrow_left")
        public static let manenoArrowRight     = UIImage.image(named: "manenoUI_fill_icon_arrow_right")
        public static let manenoBack           = UIImage.image(named: "manenoUI_fill_icon_back")
        public static let manenoDown           = UIImage.image(named: "manenoUI_fill_icon_down")
        public static let manenoUp             = UIImage.image(named: "manenoUI_fill_icon_up")
        public static let manenoLeft           = UIImage.image(named: "manenoUI_fill_icon_left")
        public static let manenoRight          = UIImage.image(named: "manenoUI_fill_icon_right")
        public static let manenoSleep          = UIImage.image(named: "manenoUI_fill_icon_sleep")
        public static let manenoFontItalic     = UIImage.image(named: "manenoUI_fill_icon_font_italic")
        public static let manenoFont           = UIImage.image(named: "manenoUI_fill_icon_font")
        public static let manenoNight          = UIImage.image(named: "manenoUI_fill_icon_night")
        public static let manenoSize           = UIImage.image(named: "manenoUI_fill_icon_size")
        public static let manenoCheck          = UIImage.image(named: "manenoUI_fill_icon_check")
        public static let manenoHide           = UIImage.image(named: "manenoUI_fill_icon_hide")
        public static let manenoUnhide         = UIImage.image(named: "manenoUI_fill_icon_unhide")
        public static let manenoProgress       = UIImage.image(named: "manenoUI_fill_icon_progress")
        public static let manenoSettings       = UIImage.image(named: "manenoUI_fill_icon_settings")
        
        public static var manenoUnmute : UIImage? { UIImage.Colored.manenoUnmute }
        public static var manenoMute   : UIImage? { UIImage.Colored.manenoMute }
    }
    
    enum Paywall {
        public static let manenoPaywall1 = UIImage.image(named: "manenoUI_paywall_1")
        public static let manenoPaywall2 = UIImage.image(named: "manenoUI_paywall_2")
        public static let manenoPaywall3 = UIImage.image(named: "manenoUI_paywall_3")
    }
    
    enum Hover {
        public static let manenoDragon = UIImage.image(named: "manenoUI_hover_dragon")
        public static let manenoNotification = UIImage.image(named: "manenoUI_hover_notification")
        public static let manenoNotificationOn = UIImage.image(named: "manenoUI_hover_notification_on")
        public static let manenoBook = UIImage.image(named: "manenoUI_hover_book")
        public static let manenoPeople = UIImage.image(named: "manenoUI_hover_people")
        public static let manenoSettings = UIImage.image(named: "manenoUI_hover_settings")
        public static let manenoRocket = UIImage.image(named: "manenoUI_hover_rocket")
        public static let manenoProfile = UIImage.image(named: "manenoUI_hover_profile")
    }
    
    enum Social {
        public static let manenoFBIphone = UIImage.image(named: "ic_auth_social_fb_phone")
        public static let manenoFB = UIImage.image(named: "ic_auth_social_fb")
        public static let manenoAppleIphone = UIImage.image(named: "ic_auth_social_apple_phone")
        public static let manenoApple = UIImage.image(named: "ic_auth_social_apple")
        public static let manenoGoogleIphone = UIImage.image(named: "ic_auth_social_google_phone")
        public static let manenoGoogle = UIImage.image(named: "ic_auth_social_google")
    }
    
    enum Clouds {
        public static let manenoTransitionCloudBlue = UIImage.image(named: "manenoUI_img_transition_cloud_blue")
        public static let manenoTransitionCloudWhite = UIImage.image(named: "manenoUI_img_transition_cloud_white")
        public static let manenoTransitionCloudTopIpad = UIImage.image(named: "manenoUI_img_transition_top_clouds_ipad")
        public static let manenoTransitionCloudTopIphone = UIImage.image(named: "manenoUI_img_transition_top_clouds_iphone")
    }
}

public extension UIImage {
    class func image(named name: String) -> UIImage? {
        let bundle = Bundle(for: ManenoUI.self)
        if let image = UIImage(named: name, in: bundle, compatibleWith: nil) {
            return image
        }
        if let bundleURL = bundle.url(forResource: String(describing: ManenoUI.self), withExtension: "bundle"),
           let newBundle = Bundle(url: bundleURL) {
            return UIImage(named: name, in: newBundle, compatibleWith: nil)
        } else {
            // Handle the case where the bundle URL or bundle itself could not be found
            print("Could not find bundle or bundle URL for \(String(describing: ManenoUI.self)).")
            return nil
        }
    }

    func flipImage() -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(self.size, false, self.scale)
        let bitmap = UIGraphicsGetCurrentContext()!
        
        bitmap.translateBy(x: size.width / 2, y: size.height / 2)
        bitmap.scaleBy(x: -1.0, y: -1.0)
        
        bitmap.translateBy(x: -size.width / 2, y: -size.height / 2)
        bitmap.draw(self.cgImage!, in: CGRect(x: 0, y: 0, width: size.width, height: size.height))
        
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return image
    }
    
    func mergeImage(topImage: UIImage, initialFrame: CGRect, topImageFrame: CGRect, blendMode: CGBlendMode = .multiply) -> UIImage {
        UIGraphicsBeginImageContext(initialFrame.size)
        draw(in: initialFrame)

        switch blendMode {
        case .multiply:
            topImage.draw(in: topImageFrame, blendMode: blendMode, alpha: 0.8)
            
        default:
            topImage.draw(in: topImageFrame, blendMode: blendMode, alpha: 1.0)
        }

        let newImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return newImage
    }
    
    static func image(frame: CGRect, color: UIColor) -> UIImage? {
        UIGraphicsBeginImageContext(frame.size)
        let context = UIGraphicsGetCurrentContext()
        
        context?.setFillColor(color.cgColor)
        context?.fill(frame)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return image!
    }
    
    func scaleImage(to newSize:CGSize) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(newSize, false, 0.0);
        self.draw(in: CGRect(origin: .zero, size: newSize))
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return newImage
    }

    /**
    Returns the flat colorized version of the image, or self when something was wrong

    - Parameters:
        - color: The colors to user. By defaut, uses the ``UIColor.white`

    - Returns: the flat colorized version of the image, or the self if something was wrong
    */
    func colorized(with color: UIColor = .white) -> UIImage {
        UIGraphicsBeginImageContextWithOptions(size, false, scale)

        defer {
            UIGraphicsEndImageContext()
        }

        guard let context = UIGraphicsGetCurrentContext(), let cgImage = cgImage else { return self }


        let rect = CGRect(x: 0, y: 0, width: size.width, height: size.height)

        color.setFill()
        context.translateBy(x: 0, y: size.height)
        context.scaleBy(x: 1.0, y: -1.0)
        context.clip(to: rect, mask: cgImage)
        context.fill(rect)

        guard let colored = UIGraphicsGetImageFromCurrentImageContext() else { return self }

        return colored
    }

    /**
    Returns the stroked version of the fransparent image with the given stroke color and the thickness.

    - Parameters:
        - color: The colors to user. By defaut, uses the ``UIColor.white`
        - thickness: the thickness of the border. Default to `2`
        - quality: The number of degrees (out of 360): the smaller the best, but the slower. Defaults to `10`.

    - Returns: the stroked version of the image, or self if something was wrong
    */

    func stroked(with color: UIColor = .white, thickness: CGFloat = 2, quality: CGFloat = 10) -> UIImage {

        guard let cgImage = cgImage else { return self }

        // Colorize the stroke image to reflect border color
        let strokeImage = colorized(with: color)

        guard let strokeCGImage = strokeImage.cgImage else { return self }

        /// Rendering quality of the stroke
        let step = quality == 0 ? 10 : abs(quality)

        let oldRect = CGRect(x: thickness, y: thickness, width: size.width, height: size.height).integral
        let newSize = CGSize(width: size.width + 2 * thickness, height: size.height + 2 * thickness)
        let translationVector = CGPoint(x: thickness, y: 0)


        UIGraphicsBeginImageContextWithOptions(newSize, false, scale)

        guard let context = UIGraphicsGetCurrentContext() else { return self }

        defer {
            UIGraphicsEndImageContext()
        }
        context.translateBy(x: 0, y: newSize.height)
        context.scaleBy(x: 1.0, y: -1.0)
        context.interpolationQuality = .high

        for angle: CGFloat in stride(from: 0, to: 360, by: step) {
            let vector = translationVector.rotated(around: .zero, byDegrees: angle)
            let transform = CGAffineTransform(translationX: vector.x, y: vector.y)

            context.concatenate(transform)

            context.draw(strokeCGImage, in: oldRect)

            let resetTransform = CGAffineTransform(translationX: -vector.x, y: -vector.y)
            context.concatenate(resetTransform)
        }

        context.draw(cgImage, in: oldRect)

        guard let stroked = UIGraphicsGetImageFromCurrentImageContext() else { return self }

        return stroked
    }

    func applyLightEffect() -> UIImage? {
        return applyBlurWithRadius(30, tintColor: UIColor(white: 1.0, alpha: 0.3), saturationDeltaFactor: 1.8)
    }

    func applyExtraLightEffect() -> UIImage? {
        return applyBlurWithRadius(20, tintColor: UIColor(white: 0.97, alpha: 0.82), saturationDeltaFactor: 1.8)
    }

    func applyDarkEffect() -> UIImage? {
        return applyBlurWithRadius(20, tintColor: UIColor(white: 0.11, alpha: 0.73), saturationDeltaFactor: 1.8)
    }

    func applyTintEffectWithColor(_ tintColor: UIColor) -> UIImage? {
        let effectColorAlpha: CGFloat = 0.6
        var effectColor = tintColor

        let componentCount = tintColor.cgColor.numberOfComponents

        if componentCount == 2 {
            var b: CGFloat = 0
            if tintColor.getWhite(&b, alpha: nil) {
                effectColor = UIColor(white: b, alpha: effectColorAlpha)
            }
        } else {
            var red: CGFloat = 0
            var green: CGFloat = 0
            var blue: CGFloat = 0

            if tintColor.getRed(&red, green: &green, blue: &blue, alpha: nil) {
                effectColor = UIColor(red: red, green: green, blue: blue, alpha: effectColorAlpha)
            }
        }

        return applyBlurWithRadius(10, tintColor: effectColor, saturationDeltaFactor: -1.0, maskImage: nil)
    }

    func applyBlurWithRadius(_ blurRadius: CGFloat, tintColor: UIColor?, saturationDeltaFactor: CGFloat, maskImage: UIImage? = nil) -> UIImage? {
        // Check pre-conditions.
        if (size.width < 1 || size.height < 1) {
            print("*** error: invalid size: \(size.width) x \(size.height). Both dimensions must be >= 1: \(self)")
            return nil
        }
        guard let cgImage = self.cgImage else {
            print("*** error: image must be backed by a CGImage: \(self)")
            return nil
        }
        if maskImage != nil && maskImage!.cgImage == nil {
            print("*** error: maskImage must be backed by a CGImage: \(String(describing: maskImage))")
            return nil
        }

        let __FLT_EPSILON__ = CGFloat(Float.ulpOfOne)
        let screenScale = UIScreen.main.scale
        let imageRect = CGRect(origin: CGPoint.zero, size: size)
        var effectImage = self

        let hasBlur = blurRadius > __FLT_EPSILON__
        let hasSaturationChange = abs(saturationDeltaFactor - 1.0) > __FLT_EPSILON__

        if hasBlur || hasSaturationChange {
            func createEffectBuffer(_ context: CGContext) -> vImage_Buffer {
                let data = context.data
                let width = vImagePixelCount(context.width)
                let height = vImagePixelCount(context.height)
                let rowBytes = context.bytesPerRow

                return vImage_Buffer(data: data, height: height, width: width, rowBytes: rowBytes)
            }

            UIGraphicsBeginImageContextWithOptions(size, false, screenScale)
            guard let effectInContext = UIGraphicsGetCurrentContext() else { return  nil }

            effectInContext.scaleBy(x: 1.0, y: -1.0)
            effectInContext.translateBy(x: 0, y: -size.height)
            effectInContext.draw(cgImage, in: imageRect)

            var effectInBuffer = createEffectBuffer(effectInContext)


            UIGraphicsBeginImageContextWithOptions(size, false, screenScale)

            guard let effectOutContext = UIGraphicsGetCurrentContext() else { return  nil }
            var effectOutBuffer = createEffectBuffer(effectOutContext)


            if hasBlur {
                // A description of how to compute the box kernel width from the Gaussian
                // radius (aka standard deviation) appears in the SVG spec:
                // http://www.w3.org/TR/SVG/filters.html#feGaussianBlurElement
                //
                // For larger values of 's' (s >= 2.0), an approximation can be used: Three
                // successive box-blurs build a piece-wise quadratic convolution kernel, which
                // approximates the Gaussian kernel to within roughly 3%.
                //
                // let d = floor(s * 3*sqrt(2*pi)/4 + 0.5)
                //
                // ... if d is odd, use three box-blurs of size 'd', centered on the output pixel.
                //

                let inputRadius = blurRadius * screenScale
                let d = floor(inputRadius * 3.0 * CGFloat(sqrt(2 * .pi) / 4 + 0.5))
                var radius = UInt32(d)
                if radius % 2 != 1 {
                    radius += 1 // force radius to be odd so that the three box-blur methodology works.
                }

                let imageEdgeExtendFlags = vImage_Flags(kvImageEdgeExtend)

                vImageBoxConvolve_ARGB8888(&effectInBuffer, &effectOutBuffer, nil, 0, 0, radius, radius, nil, imageEdgeExtendFlags)
                vImageBoxConvolve_ARGB8888(&effectOutBuffer, &effectInBuffer, nil, 0, 0, radius, radius, nil, imageEdgeExtendFlags)
                vImageBoxConvolve_ARGB8888(&effectInBuffer, &effectOutBuffer, nil, 0, 0, radius, radius, nil, imageEdgeExtendFlags)
            }

            var effectImageBuffersAreSwapped = false

            if hasSaturationChange {
                let s: CGFloat = saturationDeltaFactor
                let floatingPointSaturationMatrix: [CGFloat] = [
                    0.0722 + 0.9278 * s,  0.0722 - 0.0722 * s,  0.0722 - 0.0722 * s,  0,
                    0.7152 - 0.7152 * s,  0.7152 + 0.2848 * s,  0.7152 - 0.7152 * s,  0,
                    0.2126 - 0.2126 * s,  0.2126 - 0.2126 * s,  0.2126 + 0.7873 * s,  0,
                    0,                    0,                    0,  1
                ]

                let divisor: CGFloat = 256
                let matrixSize = floatingPointSaturationMatrix.count
                var saturationMatrix = [Int16](repeating: 0, count: matrixSize)

                for i: Int in 0 ..< matrixSize {
                    saturationMatrix[i] = Int16(round(floatingPointSaturationMatrix[i] * divisor))
                }

                if hasBlur {
                    vImageMatrixMultiply_ARGB8888(&effectOutBuffer, &effectInBuffer, saturationMatrix, Int32(divisor), nil, nil, vImage_Flags(kvImageNoFlags))
                    effectImageBuffersAreSwapped = true
                } else {
                    vImageMatrixMultiply_ARGB8888(&effectInBuffer, &effectOutBuffer, saturationMatrix, Int32(divisor), nil, nil, vImage_Flags(kvImageNoFlags))
                }
            }

            if !effectImageBuffersAreSwapped {
                effectImage = UIGraphicsGetImageFromCurrentImageContext()!
            }

            UIGraphicsEndImageContext()

            if effectImageBuffersAreSwapped {
                effectImage = UIGraphicsGetImageFromCurrentImageContext()!
            }

            UIGraphicsEndImageContext()
        }

        // Set up output context.
        UIGraphicsBeginImageContextWithOptions(size, false, screenScale)

        guard let outputContext = UIGraphicsGetCurrentContext() else { return nil }

        outputContext.scaleBy(x: 1.0, y: -1.0)
        outputContext.translateBy(x: 0, y: -size.height)

        // Draw base image.
        outputContext.draw(cgImage, in: imageRect)

        // Draw effect image.
        if hasBlur {
            outputContext.saveGState()
            if let maskCGImage = maskImage?.cgImage {
                outputContext.clip(to: imageRect, mask: maskCGImage);
            }
            outputContext.draw(effectImage.cgImage!, in: imageRect)
            outputContext.restoreGState()
        }

        // Add in color tint.
        if let color = tintColor {
            outputContext.saveGState()
            outputContext.setFillColor(color.cgColor)
            outputContext.fill(imageRect)
            outputContext.restoreGState()
        }

        // Output image is ready.
        let outputImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        return outputImage
    }
}

extension CGPoint {
    /**
    Rotates the point from the center `origin` by `byDegrees` degrees along the Z axis.

    - Parameters:
        - origin: The center of he rotation;
        - byDegrees: Amount of degrees to rotate around the Z axis.

    - Returns: The rotated point.
    */
    func rotated(around origin: CGPoint, byDegrees: CGFloat) -> CGPoint {
        let dx = x - origin.x
        let dy = y - origin.y
        let radius = sqrt(dx * dx + dy * dy)
        let azimuth = atan2(dy, dx) // in radians
        let newAzimuth = azimuth + byDegrees * .pi / 180.0 // to radians
        let x = origin.x + radius * cos(newAzimuth)
        let y = origin.y + radius * sin(newAzimuth)
        return CGPoint(x: x, y: y)
    }
}
