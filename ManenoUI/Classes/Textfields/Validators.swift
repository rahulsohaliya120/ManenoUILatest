import Foundation

public class ValidationError: Error {
    var message: String
    
    public init(_ message: String) {
        self.message = message
    }
}

public protocol ValidatorConvertible {
    func validated(_ value: String?) throws -> String
}

public protocol ValidatorTypeProtocol {
}

public struct EmailValidatorExample: ValidatorConvertible {
    public init() {
    }
    
    public func validated(_ value: String?) throws -> String {
        guard let value = value else {
            throw ValidationError("Invalid e-mail Address")
        }
        do {
            if try NSRegularExpression(pattern: "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}$", options: .caseInsensitive).firstMatch(in: value, options: [], range: NSRange(location: 0, length: value.count)) == nil {
                throw ValidationError("Invalid e-mail Address")
            }
        } catch {
            throw ValidationError("Invalid e-mail Address")
        }
        return value
    }
}
