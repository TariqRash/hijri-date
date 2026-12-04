// hijri prints a Gregorian date in the Umm al-Qura (Hijri) calendar.
// Usage: hijri            -> today
//        hijri 2026-12-05 -> that date
import Foundation

let riyadh = TimeZone(identifier: "Asia/Riyadh")!

func parse(_ text: String) -> Date? {
    let f = DateFormatter()
    f.calendar = Calendar(identifier: .gregorian)
    f.locale = Locale(identifier: "en_US_POSIX")
    f.timeZone = riyadh
    f.dateFormat = "yyyy-MM-dd"
    f.isLenient = false
    return f.date(from: text)
}

func hijri(_ date: Date, locale: String) -> String {
    let f = DateFormatter()
    f.calendar = Calendar(identifier: .islamicUmmAlQura)
    f.locale = Locale(identifier: locale)
    f.timeZone = riyadh
    f.dateFormat = "EEEE d MMMM yyyy"
    return f.string(from: date)
}

let args = CommandLine.arguments.dropFirst()
let date: Date
if let text = args.first {
    guard let parsed = parse(text) else {
        FileHandle.standardError.write("Expected a date like 2026-12-05\n".data(using: .utf8)!)
        exit(2)
    }
    date = parsed
} else {
    date = Date()
}
print(hijri(date, locale: "ar_SA"))
print(hijri(date, locale: "en_SA"))
