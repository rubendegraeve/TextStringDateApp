import SwiftUI

struct BedragenView: View {
    let bedrag: Double = 19.965
    // Voor geld gebruik je beter Decimal: een Double kan 19,965 niet exact bewaren
    let bedragDecimal = Decimal(string: "19.965")!

    var body: some View {
        NavigationStack {
            List {
                Section("Fout: zonder opmaak") {
                    FormaatRij(code: "Text(\"€ \\(bedrag)\")") {
                        Text("€ \(bedrag)")
                    }
                }

                Section("Als munt (currency)") {
                    FormaatRij(code: ".currency(code: \"EUR\")") {
                        Text(bedrag, format: .currency(code: "EUR"))
                    }
                    FormaatRij(code: ".currency(code: \"EUR\").precision(.fractionLength(0))") {
                        Text(bedrag, format: .currency(code: "EUR").precision(.fractionLength(0)))
                    }
                    FormaatRij(code: ".currency(code: \"EUR\").presentation(.isoCode)") {
                        Text(bedrag, format: .currency(code: "EUR").presentation(.isoCode))
                    }
                    FormaatRij(code: ".currency(code: \"EUR\").presentation(.fullName)") {
                        Text(bedrag, format: .currency(code: "EUR").presentation(.fullName))
                    }
                    FormaatRij(code: "Text(bedrag * 1000, format: .currency(code: \"EUR\"))") {
                        Text(bedrag * 1000, format: .currency(code: "EUR"))
                    }
                    FormaatRij(code: "Text(-bedrag, format: .currency(code: \"EUR\"))") {
                        Text(-bedrag, format: .currency(code: "EUR"))
                    }
                }

                Section("Afronden: 19,965 → 19,96 of 19,97?") {
                    FormaatRij(code: "Double, standaard afronding") {
                        Text(bedrag, format: .currency(code: "EUR"))
                    }
                    FormaatRij(code: "Decimal, .rounded(rule: .toNearestOrAwayFromZero)") {
                        Text(bedragDecimal, format: .currency(code: "EUR")
                            .rounded(rule: .toNearestOrAwayFromZero))
                    }
                }

                Section("Als String") {
                    FormaatRij(code: "bedrag.formatted(.currency(code: \"EUR\").locale(vlaams))") {
                        Text(bedrag.formatted(.currency(code: "EUR").locale(vlaams)))
                    }
                    FormaatRij(code: "String(format: \"€ %.2f\", locale: vlaams, bedrag)") {
                        Text(String(format: "€ %.2f", locale: vlaams, bedrag))
                    }
                }
            }
            .navigationTitle("Bedragen")
        }
    }
}

#Preview {
    BedragenView()
        .environment(\.locale, Locale(identifier: "nl_BE"))
}
