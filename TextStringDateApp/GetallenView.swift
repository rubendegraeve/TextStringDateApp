import SwiftUI

struct GetallenView: View {
    let getal: Double = 2019.495

    var body: some View {
        NavigationStack {
            List {
                Section("Fout: zonder opmaak") {
                    FormaatRij(code: "Text(\"\\(getal)\")") {
                        Text("\(getal)")
                    }
                    FormaatRij(code: "Text(String(getal))") {
                        Text(String(getal))
                    }
                }

                Section("Met format:") {
                    FormaatRij(code: "Text(getal, format: .number)") {
                        Text(getal, format: .number)
                    }
                    FormaatRij(code: ".number.precision(.fractionLength(2))") {
                        Text(getal, format: .number.precision(.fractionLength(2)))
                    }
                    FormaatRij(code: ".number.precision(.fractionLength(1))") {
                        Text(getal, format: .number.precision(.fractionLength(1)))
                    }
                    FormaatRij(code: ".number.precision(.fractionLength(0))") {
                        Text(getal, format: .number.precision(.fractionLength(0)))
                    }
                    FormaatRij(code: ".number.grouping(.never)") {
                        Text(getal, format: .number.grouping(.never))
                    }
                    FormaatRij(code: ".number.rounded(rule: .down, increment: 1)") {
                        Text(getal, format: .number.rounded(rule: .down, increment: 1))
                    }
                    FormaatRij(code: ".number.notation(.scientific)") {
                        Text(getal, format: .number.notation(.scientific))
                    }
                    FormaatRij(code: ".number.notation(.compactName)") {
                        Text(getal, format: .number.notation(.compactName))
                    }
                    FormaatRij(code: ".number.sign(strategy: .always())") {
                        Text(getal, format: .number.sign(strategy: .always()))
                    }
                }

                Section("Als String") {
                    FormaatRij(code: "getal.formatted(.number.locale(vlaams))") {
                        Text(getal.formatted(.number.locale(vlaams)))
                    }
                    FormaatRij(code: "String(format: \"%.2f\", getal)") {
                        Text(String(format: "%.2f", getal))
                    }
                    FormaatRij(code: "String(format: \"%.2f\", locale: vlaams, getal)") {
                        Text(String(format: "%.2f", locale: vlaams, getal))
                    }
                }
            }
            .navigationTitle("Getallen")
        }
    }
}

#Preview {
    GetallenView()
        .environment(\.locale, Locale(identifier: "nl_BE"))
}
