import SwiftUI

struct ContactsView: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var newPhone = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                HStack {
                    TextField("Save phone (+256...)", text: $newPhone)
                        .keyboardType(.phonePad)
                        .padding(12)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
                    Button("Save") {
                        vm.saveContact(phone: newPhone)
                        newPhone = ""
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.cyan)
                }
                .padding(.horizontal)

                Text("Only mutual contacts (saved by both users) appear below.")
                    .font(.caption)
                    .foregroundColor(.secondary)

                List(vm.mutualContacts) { contact in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(contact.name).font(.headline)
                            Text(contact.phone).font(.caption).foregroundColor(.secondary)
                        }
                        Spacer()
                        Button {
                            vm.startCall(name: contact.name, phone: contact.phone)
                        } label: {
                            Image(systemName: "phone.fill")
                                .foregroundColor(.green)
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Mutual Contacts")
        }
    }
}