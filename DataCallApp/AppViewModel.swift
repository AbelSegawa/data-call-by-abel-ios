import SwiftUI
import FirebaseAuth
import FirebaseFirestore

@MainActor
class AppViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var isEmailVerified = false
    @Published var myName = ""
    @Published var myPhone = ""
    @Published var statusMessage = ""
    @Published var mutualContacts: [MutualContact] = []
    @Published var recents: [CallRecord] = []
    @Published var activeCallTarget: String? = nil
    @Published var isMuted = false

    private let db = Firestore.firestore()

    init() {
        checkCurrentSession()
    }

    func checkCurrentSession() {
        if let user = Auth.auth().currentUser {
            user.reload { [weak self] _ in
                Task { @MainActor in
                    self?.isAuthenticated = true
                    self?.isEmailVerified = user.isEmailVerified
                    if user.isEmailVerified {
                        await self?.loadProfile(uid: user.uid)
                    }
                }
            }
        }
    }

    func register(name: String, email: String, phone: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            Task { @MainActor in
                if let error = error {
                    self?.statusMessage = error.localizedDescription
                    return
                }
                guard let user = result?.user else { return }
                user.sendEmailVerification()
                self?.db.collection("users").document(user.uid).setData([
                    "name": name,
                    "email": email,
                    "phone": phone,
                    "createdAt": FieldValue.serverTimestamp()
                ])
                self?.db.collection("phones").document(phone).setData([
                    "uid": user.uid,
                    "name": name
                ])
                self?.statusMessage = "Verification link sent to \(email). Confirm it, then Sign In."
            }
        }
    }

    func signIn(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            Task { @MainActor in
                if let error = error {
                    self?.statusMessage = error.localizedDescription
                    return
                }
                guard let user = result?.user else { return }
                user.reload { _ in
                    Task { @MainActor in
                        if !user.isEmailVerified {
                            self?.statusMessage = "Please confirm the email sent to your Gmail first."
                            return
                        }
                        self?.isAuthenticated = true
                        self?.isEmailVerified = true
                        await self?.loadProfile(uid: user.uid)
                    }
                }
            }
        }
    }

    private func loadProfile(uid: String) async {
        do {
            let snap = try await db.collection("users").document(uid).getDocument()
            myName = snap.data()?["name"] as? String ?? ""
            myPhone = snap.data()?["phone"] as? String ?? ""
            listenForMutualContacts()
        } catch {
            statusMessage = error.localizedDescription
        }
    }

    func saveContact(phone: String) {
        guard !myPhone.isEmpty, !phone.isEmpty else { return }
        db.collection("contacts").document(myPhone)
            .collection("saved").document(phone)
            .setData(["savedAt": FieldValue.serverTimestamp()])
    }

    private func listenForMutualContacts() {
        guard !myPhone.isEmpty else { return }
        db.collection("contacts").document(myPhone).collection("saved")
            .addSnapshotListener { [weak self] snapshot, _ in
                guard let self = self, let docs = snapshot?.documents else { return }
                Task { @MainActor in
                    var verified: [MutualContact] = []
                    for doc in docs {
                        let otherPhone = doc.documentID
                        // Mutual check: did the other person ALSO save my number?
                        let reverse = try? await self.db.collection("contacts")
                            .document(otherPhone).collection("saved")
                            .document(self.myPhone).getDocument()
                        if reverse?.exists == true {
                            let profile = try? await self.db.collection("phones").document(otherPhone).getDocument()
                            let name = profile?.data()?["name"] as? String ?? otherPhone
                            verified.append(MutualContact(id: otherPhone, name: name, phone: otherPhone))
                        }
                    }
                    self.mutualContacts = verified
                }
            }
    }

    func startCall(name: String, phone: String) {
        activeCallTarget = name
        recents.insert(CallRecord(name: name, phone: phone, timestamp: Date()), at: 0)
        // WebRTC signaling document written to Firestore for live audio handshake
        db.collection("calls").document(phone).setData([
            "from": myPhone,
            "fromName": myName,
            "status": "ringing",
            "createdAt": FieldValue.serverTimestamp()
        ])
    }

    func endCall() {
        activeCallTarget = nil
        isMuted = false
    }
}