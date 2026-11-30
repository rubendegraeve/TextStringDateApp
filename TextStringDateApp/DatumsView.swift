import SwiftUI

struct DatumsView: View {
    let vandaag: Date = .now

    var body: some View {
        NavigationStack {
            List {
                Section("DD/MM/JJJJ") {
                    FormaatRij(code: "Text(vandaag, format: .dateTime.day(.twoDigits).month(.twoDigits).year())") {
                        Text(vandaag, format: .dateTime.day(.twoDigits).month(.twoDigits).year())
                    }
                    FormaatRij(code: "DateFormatter met dateFormat = \"dd/MM/yyyy\"") {
                        Text(ddMMyyyy.string(from: vandaag))
                    }
                }

                Section("Standaardstijlen") {
                    FormaatRij(code: "Text(vandaag, style: .date)") {
                        Text(vandaag, style: .date)
                    }
                    FormaatRij(code: "Text(vandaag, format: .dateTime)") {
                        Text(vandaag, format: .dateTime)
                    }
                    FormaatRij(code: "Date.FormatStyle(date: .numeric, time: .omitted)") {
                        Text(vandaag, format: Date.FormatStyle(date: .numeric, time: .omitted))
                    }
                    FormaatRij(code: "Date.FormatStyle(date: .abbreviated, time: .omitted)") {
                        Text(vandaag, format: Date.FormatStyle(date: .abbreviated, time: .omitted))
                    }
                    FormaatRij(code: "Date.FormatStyle(date: .long, time: .omitted)") {
                        Text(vandaag, format: Date.FormatStyle(date: .long, time: .omitted))
                    }
                    FormaatRij(code: "Date.FormatStyle(date: .complete, time: .shortened)") {
                        Text(vandaag, format: Date.FormatStyle(date: .complete, time: .shortened))
                    }
                }

                Section("Dagen en maanden in het Nederlands") {
                    FormaatRij(code: ".dateTime.weekday(.wide)") {
                        Text(vandaag, format: .dateTime.weekday(.wide))
                    }
                    FormaatRij(code: ".dateTime.weekday(.abbreviated)") {
                        Text(vandaag, format: .dateTime.weekday(.abbreviated))
                    }
                    FormaatRij(code: ".dateTime.weekday(.narrow)") {
                        Text(vandaag, format: .dateTime.weekday(.narrow))
                    }
                    FormaatRij(code: ".dateTime.month(.wide)") {
                        Text(vandaag, format: .dateTime.month(.wide))
                    }
                    FormaatRij(code: ".dateTime.month(.abbreviated)") {
                        Text(vandaag, format: .dateTime.month(.abbreviated))
                    }
                    FormaatRij(code: ".dateTime.weekday(.wide).day().month(.wide).year()") {
                        Text(vandaag, format: .dateTime.weekday(.wide).day().month(.wide).year())
                    }
                    FormaatRij(code: "DateFormatter().shortWeekdaySymbols") {
                        Text(weekdagen.joined(separator: " "))
                    }
                }

                Section("Tijd") {
                    FormaatRij(code: "Text(vandaag, style: .time)") {
                        Text(vandaag, style: .time)
                    }
                    FormaatRij(code: ".dateTime.hour().minute().second()") {
                        Text(vandaag, format: .dateTime.hour().minute().second())
                    }
                    FormaatRij(code: "Text(vandaag, style: .relative)") {
                        Text(vandaag, style: .relative)
                    }
                }
            }
            .navigationTitle("Datums")
        }
    }

    // DateFormatter: zelf het patroon kiezen (dd = dag, MM = maand, yyyy = jaar)
    var ddMMyyyy: DateFormatter {
        let formatter = DateFormatter()
        formatter.locale = vlaams
        formatter.dateFormat = "dd/MM/yyyy"
        return formatter
    }

    // ma di wo do vr za zo (in België begint de week op maandag)
    var weekdagen: [String] {
        let formatter = DateFormatter()
        formatter.locale = vlaams
        let dagen = formatter.shortWeekdaySymbols ?? []
        return Array(dagen.dropFirst()) + dagen.prefix(1)
    }
}

#Preview {
    DatumsView()
        .environment(\.locale, Locale(identifier: "nl_BE"))
}
