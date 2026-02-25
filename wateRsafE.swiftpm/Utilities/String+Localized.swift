// String+Localized.swift
// WaterSafe

import Foundation

extension String {
    
    /// Returns the localized version of this string.
    /// Currently returns the string as-is since only English is supported.
    /// This extension will be expanded when localization is added.
    var localized: String {
        // TODO: Implement localization when additional languages are added
        // return NSLocalizedString(self, comment: "")
        return self
    }
    
    /// Returns the localized version of this string with arguments.
    func localized(with arguments: CVarArg...) -> String {
        return String(format: self.localized, arguments: arguments)
    }
}
