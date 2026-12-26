import SwiftUI

struct DialpadView: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var number = ""
    let keys = ["1","2","3","4","5","6","7","8","9","*","0","#"]

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Text(number.isEmpty ? "Enter number" : number)
                .font(.largeTitle.monospacedDigit())
                .frame(maxWidth: .infinity)
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
                .padding(.horizontal)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 16) {
                ForEach(keys, id: \.self) { key in
                    Button {
                        number.append(key)
                    } label: {
                        Text(key)
                            .font(.title.bold())
                            .frame(width: 74, height: 74)
                            .background(.ultraThinMaterial, in: Circle())
                    }
                }
            }
            .padding(.horizontal, 36)

            HStack(spacing: 28) {
                Button {
                    if !number.isEmpty {
                        vm.startCall(name: number, phone: number)
                    }
                } label: {
                    Image(systemName: "phone.fill")
                        .font(.title2)
                        .foregroundColor(.white)
                        .frame(width: 70, height: 70)
                        .background(Color.green, in: Circle())
                }
                Button {
                    if !number.isEmpty { number.removeLast() }
                } label: {
                    Image(systemName: "delete.left.fill")
                        .font(.title2)
                        .frame(width: 60, height: 60)
                        .background(.ultraThinMaterial, in: Circle())
                }
            }
            Spacer()
        }
    }
}