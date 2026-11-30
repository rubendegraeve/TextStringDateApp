import SwiftUI

struct JaartallenView: View {
    let jaar: Int = 2026

    var body: some View {
        NavigationStack {
            List {
                Section("Fout: SwiftUI zet een duizendtalpunt") {
                    FormaatRij(code: "Text(\"\\(jaar)\")") {
                        Text("\(jaar)")
                    }
                    FormaatRij(code: "Text(jaar, format: .number)") {
                        Text(jaar, format: .number)
                    }
                }

                Section("Juist: zonder scheidingsteken") {
                    FormaatRij(code: "Text(verbatim: \"\\(jaar)\")") {
                        Text(verbatim: "\(jaar)")
                    }
                    FormaatRij(code: "Text(String(jaar))") {
                        Text(String(jaar))
                    }
                    FormaatRij(code: "Text(jaar, format: .number.grouping(.never))") {
                        Text(jaar, format: .number.grouping(.never))
                    }
                    FormaatRij(code: "Text(\"Schooljaar \\(String(jaar))-\\(String(jaar + 1))\")") {
                        Text("Schooljaar \(String(jaar))-\(String(jaar + 1))")
                    }
                }

                Section("Als datum") {
                    FormaatRij(code: "Text(datum, format: .dateTime.year())") {
                        Text(eersteJanuari, format: .dateTime.year())
                    }
                    FormaatRij(code: "Text(datum, format: .dateTime.year(.twoDigits))") {
                        Text(eersteJanuari, format: .dateTime.year(.twoDigits))
                    }
                }
            }
            .navigationTitle("Jaartallen")
        }
    }

    // 1 januari van het jaar, om het jaartal als datum te kunnen opmaken
    var eersteJanuari: Date {
        Calendar.current.date(from: DateComponents(year: jaar, month: 1, day: 1)) ?? .now
    }
}

#Preview {
    JaartallenView()
        .environment(\.locale, Locale(identifier: "nl_BE"))
}
