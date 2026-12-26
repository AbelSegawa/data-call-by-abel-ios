import SwiftUI

struct ContentView: View {
    @EnvironmentObject var vm: AppViewModel

    var body: some View {
        ZStack {
            TabView {
                RecentsView()
                    .tabItem { Label("Recents", systemImage: "clock.fill") }
                ContactsView()
                    .tabItem { Label("Contacts", systemImage: "person.2.fill") }
                DialpadView()
                    .tabItem { Label("Dialpad", systemImage: "circle.grid.3x3.fill") }
                AboutView()
                    .tabItem { Label("About", systemImage: "info.circle.fill") }
            }
            .tint(.cyan)

            if let target = vm.activeCallTarget {
                VStack(spacing: 28) {
                    Spacer()
                    Text("📞").font(.system(size: 72))
                    Text(target).font(.largeTitle.bold())
                    Text("Calling over data...").foregroundColor(.cyan)
                    Spacer()
                    HStack(spacing: 36) {
                        Button {
                            vm.isMuted.toggle()
                        } label: {
                            Image(systemName: vm.isMuted ? "mic.slash.fill" : "mic.fill")
                                .font(.title2)
                                .frame(width: 66, height: 66)
                                .background(.ultraThinMaterial, in: Circle())
                        }
                        Button {
                            vm.endCall()
                        } label: {
                            Image(systemName: "phone.down.fill")
                                .font(.title2)
                                .foregroundColor(.white)
                                .frame(width: 66, height: 66)
                                .background(Color.red, in: Circle())
                        }
                    }
                    .padding(.bottom, 50)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.ultraThinMaterial)
                .ignoresSafeArea()
            }
        }
    }
}