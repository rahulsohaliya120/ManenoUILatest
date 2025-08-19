//
//  ManenoUI.swift
//  ManenoUI
//
//  Created by Evgeniya on 25.06.2020.
//

import Foundation
import UIKit

private func log(_ message: String, function: String = #function, line: Int = #line) -> String  {
    return "iOS \(function) [Line \(line)] \(message)"
}


public func ManenoLog(_ message: String?,
                        function: String = #function,
                        line: Int = #line) {
    guard let str = message else { return }
    if ManenoUI.enableVerboseLogs {
        print(log(str, function: function, line: line))
    }
}

public class ManenoUI {
    //enable it if you want to see debug logs in the console
    static var enableVerboseLogs = true
    public static var isIphone = false

    public class func setup() {
        UIFont.loadFonts()
        //dyld: Library not loaded:
    }
}
