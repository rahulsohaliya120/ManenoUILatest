//
//  ImageService.swift
//  ManenoUI
//
//  Created by Evgeniya on 15.07.2021.
//

import Foundation
import UIKit

public protocol ImageServiceDelegate: AnyObject {
    func image(from url: URL, size: CGSize?, completion: ((UIImage?) -> ())?)
}

public class ImageService {
    private let imageCache = NSCache<NSString, UIImage>()
    public static let shared = ImageService()
    public var delegate: ImageServiceDelegate?
    
    @discardableResult class func image(from urlString: String, completion: ((UIImage?) -> ())?) -> URLSessionDataTask? {
        return ImageService.shared.image(from: urlString, completion: completion)
    }
    
    @discardableResult class func image(from url: URL, size: CGSize? = nil, completion: ((UIImage?) -> ())?) -> URLSessionDataTask? {
        return ImageService.shared.image(from: url, size: size, completion: completion)
    }
    
    @discardableResult func image(from urlString: String, size: CGSize? = nil, completion: ((UIImage?) -> ())?) -> URLSessionDataTask? {
        guard let url = URL(string: urlString) else { return nil }
        return self.image(from: url, size: size, completion: completion)
    }
    
    @discardableResult func image(from url: URL, size: CGSize? = nil, completion: ((UIImage?) -> ())?) -> URLSessionDataTask? {
        if let delegate = delegate {
            delegate.image(from: url, size: size) { cachedImg in
                if let img = cachedImg {
                    completion?(img)
                } else {
                    _ = self.fetchImageFrom(from: url, completion: completion)
                }
            }
            return nil
        } else {
            return self.fetchImageFrom(from: url, completion: completion)
        }
    }
    
    private func fetchImageFrom(from url: URL, size: CGSize? = nil, completion: ((UIImage?) -> ())?) -> URLSessionDataTask? {
        if let img = self.imageCache.object(forKey: url.absoluteString as NSString) {
            completion?(img)
            return nil
        } else {
            let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
                guard let data = data else { return }
                guard let image = UIImage(data: data, scale: 1) else {
                    completion?(nil)
                    return
                }
                self.imageCache.setObject(image, forKey: url.absoluteString as NSString)
                completion?(image)
            }

            task.resume()
            return task
        }
    }
}

