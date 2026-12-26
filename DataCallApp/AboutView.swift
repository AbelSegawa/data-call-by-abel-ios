import SwiftUI

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("📞 DATA CALL BY ABEL").font(.title2.bold())
                Text("Modern Liquid Glass online voice calling app for iPhone with mutual-contact privacy, Gmail verification, and real-time data calls.")
                    .foregroundColor(.secondary)

                Divider()
                Text("Developer: Abel Ssegawa").bold()
                Text("Email: abelsegawa9@gmail.com")
                Text("Calls & WhatsApp: +256758303840")
                Text("Version: 1.0.0").foregroundColor(.secondary)

                HStack(spacing: 12) {
                    Link("Call Abel", destination: URL(string: "tel:+256758303840")!)
                        .buttonStyle(.borderedProminent).tint(.green)
                    Link("WhatsApp", destination: URL(string: "https://wa.me/256758303840")!)
                        .buttonStyle(.borderedProminent).tint(.cyan)
                }
                Link("Send Email", destination: URL(string: "mailto:abelsegawa9@gmail.com")!)
                    .buttonStyle(.bordered)
            }
            .padding()
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
            .padding()
        }
    }
}