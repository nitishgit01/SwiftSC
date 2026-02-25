// Date+Extensions.swift
// WaterSafe

import Foundation

extension Date {
    
    /// Returns the date normalized to midnight (00:00:00) in the current calendar.
    /// Used to ensure DailyChecklistLog entries are unique per calendar day.
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }
    
    /// Returns true if this date falls on the same calendar day as the other date.
    func isSameDay(as other: Date) -> Bool {
        Calendar.current.isDate(self, inSameDayAs: other)
    }
    
    /// Returns the day index since a fixed epoch date.
    /// Used for cycling through TipOfTheDay entries.
    var dayIndex: Int {
        let epoch = Calendar.current.date(from: DateComponents(year: 2024, month: 1, day: 1))!
        return Calendar.current.dateComponents([.day], from: epoch, to: self).day ?? 0
    }
    
    /// Returns a formatted date string for display (e.g., "Monday, February 23")
    var formattedDayString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d"
        return formatter.string(from: self)
    }
    
    /// Returns a short formatted date string (e.g., "Feb 23")
    var shortFormattedString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter.string(from: self)
    }
}
