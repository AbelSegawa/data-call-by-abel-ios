import SwiftUI

struct RecentsView: View {
    @EnvironmentObject var vm: AppViewModel

    var body: some View {
        NavigationStack {
            List(vm.recents) { call in
                HStack {
                    VStack(alignment: .leading) {
                        Text(call.name).font(.headline)
                        Text(call.phone).font(.caption).foregroundColor(.secondary)
                    }
                    Spacer()
                    Button {
                        vm.startCall(name: call.name, phone: call.phone)
                    } label: {
                        Image(systemName: "phone.fill").foregroundColor(.green)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Recents")
        }
    }
}