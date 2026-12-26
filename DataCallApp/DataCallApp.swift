import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        FirebaseApp.configure()
        return true
    }
}

@main
struct DataCallApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var vm = AppViewModel()

    var body: some Scene {
        WindowGroup {
            ZStack {
                LiquidGlassBackground()
                if vm.isAuthenticated && vm.isEmailVerified {
                    ContentView()
                        .environmentObject(vm)
                } else {
                    AuthView()
                        .environmentObject(vm)
                }
            }
            .preferredColorScheme(.dark)
        }
    }
}

struct LiquidGlassBackground: View {
    var body: some View {
        ZStack {
            Color(red: 0.03, green: 0.04, blue: 0.08).ignoresSafeArea()
            Circle()
                .fill(Color.cyan.opacity(0.35))
                .frame(width: 280, height: 280)
                .blur(radius: 70)
                .offset(x: -110, y: -260)
            Circle()
                .fill(Color.indigo.opacity(0.4))
                .frame(width: 300, height: 300)
                .blur(radius: 80)
                .offset(x: 120, y: 260)
        }
    }
}