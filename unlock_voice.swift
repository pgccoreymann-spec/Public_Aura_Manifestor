import Cocoa

func todaysAgendaSummary() -> String {
let agendaPath = NSHomeDirectory() + "/Scripts/agenda.txt"
guard let content = try? String(contentsOfFile: agendaPath, encoding: .utf8) else {
    return "You have no agenda file set up yet."
}

let isoFormatter = DateFormatter()
isoFormatter.locale = Locale(identifier: "en_US_POSIX")
isoFormatter.dateFormat = "yyyy-MM-dd"
let todayPrefix = isoFormatter.string(from: Date()) + ":"

let items = content
    .components(separatedBy: .newlines)
    .map { $0.trimmingCharacters(in: .whitespaces) }
    .compactMap { line -> String? in
        if line.hasPrefix("DAILY:") {
            return line.dropFirst("DAILY:".count).trimmingCharacters(in: .whitespaces)
        } else if line.hasPrefix(todayPrefix) {
            return line.dropFirst(todayPrefix.count).trimmingCharacters(in: .whitespaces)
        }
        return nil
    }
    .filter { !$0.isEmpty }

if items.isEmpty {
    return "Nothing is on your agenda for today."
} else if items.count == 1 {
    return "On your agenda today: \(items[0])."
} else {
    let joined = items.joined(separator: ". Next, ")
    return "On your agenda today: \(joined)."
}
}

let dnc = DistributedNotificationCenter.default()
dnc.addObserver(forName: NSNotification.Name("com.apple.screenIsUnlocked"), object: nil, queue: .main) { _ in
let now = Date()

let dateFormatter = DateFormatter()
dateFormatter.locale = Locale.current
dateFormatter.dateStyle = .full

let timeFormatter = DateFormatter()
timeFormatter.locale = Locale.current
timeFormatter.timeStyle = .short

let formattedDate = dateFormatter.string(from: now)
let formattedTime = timeFormatter.string(from: now)
let agendaText = todaysAgendaSummary()

let phrase = "Welcome back. It is \(formattedTime) on \(formattedDate). \(agendaText)"

let task = Process()
task.launchPath = "/usr/bin/say"
task.arguments = ["-v", "Samantha", phrase]
task.launch()
}
RunLoop.main.run()