//
//  NetworkImageView.swift
//  ManenoUI
//
//  Created by Evgeniya on 28.08.2021.
//

import UIKit

public class NetworkImageView: UIImageView {
    private var imageURLTask: URLSessionDataTask?
    
    public var placeholderImage: UIImage? {
        didSet {
            if image == nil {
                image = placeholderImage
            }
        }
    }
    
    public var url: URL? {
        didSet {
            imageURLTask?.cancel()
            if let url = url {
                imageURLTask = ImageService.image(from: url) { [weak self] img in
                    DispatchQueue.executeInMainThread {
                        self?.image = img
                    }
                }
            } else {
                image = placeholderImage
            }
        }
    }
}
