import Foundation

struct MutualContact: Identifiable {
    let id: String // phone number
    let name: String
    let phone: String
}

struct CallRecord: Identifiable {
    let id = UUID()
    let name: String
    let phone: String
    let timestamp: Date
}