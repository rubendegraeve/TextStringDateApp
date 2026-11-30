import SwiftUI

// Eén regel in de lijst: bovenaan de code die we gebruiken, daaronder het resultaat.
struct FormaatRij<Resultaat: View>: View {
    let code: String
    @ViewBuilder let resultaat: Resultaat

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            resultaat
                .font(.title2)
            Text(verbatim: code)
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}

// Vaste Vlaamse locale voor .formatted() op een String (die kijkt niet naar .environment)
let vlaams = Locale(identifier: "nl_BE")
