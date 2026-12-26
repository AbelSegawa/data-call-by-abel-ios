import SwiftUI

struct AuthView: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var name = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 16) {
            Text("📞").font(.system(size: 56))
            Text("DATA CALL BY ABEL")
                .font(.title2.bold())

            VStack(spacing: 12) {
                TextField("Full Name", text: $name)
                TextField("Gmail Address", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                TextField("Phone Number (+256...)", text: $phone)
                    .keyboardType(.phonePad)
                SecureField("Password (min 6 chars)", text: $password)
            }
            .textFieldStyle(.plain)
            .padding()
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))

            Button("Register & Send Gmail Verification") {
                vm.register(name: name, email: email, phone: phone, password: password)
            }
            .buttonStyle(.borderedProminent)
            .tint(.cyan)
            .frame(maxWidth: .infinity)

            Button("Sign In") {
                vm.signIn(email: email, password: password)
            }
            .buttonStyle(.bordered)
            .frame(maxWidth: .infinity)

            if !vm.statusMessage.isEmpty {
                Text(vm.statusMessage)
                    .font(.footnote)
                    .foregroundColor(.cyan)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(24)
    }
}