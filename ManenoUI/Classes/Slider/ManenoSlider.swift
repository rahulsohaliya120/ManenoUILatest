//
//  ManenoSlider.swift
//  ManenoUI
//
//  Created by Evgeniya on 11.07.2020.
//

import UIKit

public class ManenoSlider: UISlider {
    public weak var delegate: ProgressProtocol?
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        let thumbImage = UIImage.image(named: "manenUI_thumb")
        setThumbImage(thumbImage, for: .normal)
        
        maximumTrackTintColor = .white
        minimumTrackTintColor = .manenoCeriseRed
        
        self.addTarget(self, action: #selector(sliderAction(_:forEvent:)), for: UIControl.Event.allTouchEvents)
    }
 
    @objc private func sliderAction(_ sender: UISlider, forEvent event: UIEvent) {
        if let touchEvent = event.allTouches?.first {
            switch touchEvent.phase {
            case .began:
                delegate?.touchBegan(sender: self, event: event)
                
            case .ended, .cancelled:
                delegate?.touchEnd(sender: self, event: event)
                
            default:
                delegate?.touchChanged(sender: self, event: event)
            }
        }
    }
}
