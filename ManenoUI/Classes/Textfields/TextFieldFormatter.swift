//
//  TextFieldFormatter.swift
//  ManenoUI
//
//  Created by Evgeniya on 21.12.2021.
//

import Foundation

public protocol TextFieldFormatable {
    var formattingPattern: String { get }
    var replacementChar: Character { get }
}

public struct PhoneTextFieldFormatter: TextFieldFormatable {
    public var formattingPattern: String { "+xx xxxx xxxxxx" }
    public var replacementChar: Character { "x" }

    public init() {
    }
}

public struct SocialNumberFieldFormatter: TextFieldFormatable {
    public var formattingPattern: String { "xxxxxxxxxx" }
    public var replacementChar: Character { "x" }

    public init() {
    }
}

public struct CodeTextFieldFormatter: TextFieldFormatable {
    public var formattingPattern: String { "x-x-x-x-x-x" }
    public var replacementChar: Character { "x" }

    public init() {
    }
}

public struct DateTextFieldFormatter: TextFieldFormatable {
    public var formattingPattern: String { "xx - xx - xxxx" }
    public var replacementChar: Character { "x" }

    public init() {
    }
}

extension TextFieldFormatable {
    func sourceText(_ value: String) -> String {
        return value.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
    }
    
    public func sourceTextOrNil(_ value: String?) -> String? {
        guard let str = value else { return nil }
        return sourceText(str)
    }
    
    func formattedText(_ value: String) -> String {
        let formatString = formattingPattern
        var finalText = ""

        let tempString = sourceText(value)
        if tempString.count > 0 {
            var stop = false
            
            var formatterIndex = formatString.startIndex
            var tempIndex = tempString.startIndex
            
            while !stop {
                let nextFormatterIndex = formatString.index(after: formatterIndex)
                let substring = String(formatString[formatterIndex..<nextFormatterIndex])
                if substring != String(replacementChar) {
                    finalText = finalText.appending(substring)
                } else {
                    let nextFormatterIndex = tempString.index(after: tempIndex)
                    let sourceTextSubstring = String(tempString[tempIndex..<nextFormatterIndex])
                    finalText = finalText.appending(sourceTextSubstring)
                    tempIndex = tempString.index(after: tempIndex)
                }
                
                formatterIndex = formatString.index(after: formatterIndex)
                if formatterIndex >= formatString.endIndex || tempIndex >= tempString.endIndex {
                    stop = true
                }
            }
        }
        return finalText
    }
}
