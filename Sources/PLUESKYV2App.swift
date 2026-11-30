import SwiftUI

@main
struct PLUESKYV2App: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @State private var config1 = false
    @State private var config2 = false
    @State private var config3 = false
    @State private var logMessage: String = "Sẵn sàng. Bật Config 1, 2 hoặc 3 để chạy config.cs..."
    @State private var configContent: String = ""

    let neonCyan = Color(red: 0.0, green: 0.95, blue: 1.0)
    let neonPink = Color(red: 1.0, green: 0.0, blue: 0.5)
    let neonPurple = Color(red: 0.55, green: 0.17, blue: 0.98)
    let darkBg = Color(red: 0.04, green: 0.04, blue: 0.08)

    var body: some View {
        ZStack {
            darkBg.ignoresSafeArea()

            Circle()
                .fill(neonCyan.opacity(0.15))
                .frame(width: 260, height: 260)
                .blur(radius: 70)
                .offset(x: -110, y: -220)

            Circle()
                .fill(neonPink.opacity(0.15))
                .frame(width: 260, height: 260)
                .blur(radius: 70)
                .offset(x: 110, y: 220)

            VStack(spacing: 20) {
                VStack(spacing: 6) {
                    Text("PLUESKYV2")
                        .font(.system(size: 30, weight: .black, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [neonCyan, neonPink],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .shadow(color: neonCyan.opacity(0.7), radius: 10, x: 0, y: 0)

                    Text("ad: @ngotansang")
                        .font(.system(size: 13, weight: .semibold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.85))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .stroke(neonPurple, lineWidth: 1)
                                .background(Capsule().fill(neonPurple.opacity(0.2)))
                        )
                }
                .padding(.top, 12)

                Divider()
                    .background(neonCyan.opacity(0.4))

                VStack(spacing: 14) {
                    NeonToggleRow(
                        title: "CONFIG 1",
                        subtitle: "Kích hoạt Config 1 từ config.cs",
                        accentColor: neonCyan,
                        isOn: $config1
                    )
                    .onChange(of: config1) { newValue in
                        if newValue {
                            config2 = false
                            config3 = false
                            runConfig(index: 1)
                        } else if !config2 && !config3 {
                            resetConfig()
                        }
                    }

                    NeonToggleRow(
                        title: "CONFIG 2",
                        subtitle: "Kích hoạt Config 2 từ config.cs",
                        accentColor: neonPink,
                        isOn: $config2
                    )
                    .onChange(of: config2) { newValue in
                        if newValue {
                            config1 = false
                            config3 = false
                            runConfig(index: 2)
                        } else if !config1 && !config3 {
                            resetConfig()
                        }
                    }

                    NeonToggleRow(
                        title: "CONFIG 3",
                        subtitle: "Kích hoạt Config 3 từ config.cs",
                        accentColor: Color.green,
                        isOn: $config3
                    )
                    .onChange(of: config3) { newValue in
                        if newValue {
                            config1 = false
                            config2 = false
                            runConfig(index: 3)
                        } else if !config1 && !config2 {
                            resetConfig()
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Circle()
                            .fill(config1 || config2 || config3 ? Color.green : Color.orange)
                            .frame(width: 8, height: 8)
                        Text("CONSOLE LOG")
                            .font(.system(size: 11, weight: .bold, design: .monospaced))
                            .foregroundColor(neonCyan)
                    }

                    Text(logMessage)
                        .font(.system(size: 12, design: .monospaced))
                        .foregroundColor(.white)

                    if !configContent.isEmpty {
                        ScrollView {
                            Text(configContent)
                                .font(.system(size: 10, design: .monospaced))
                                .foregroundColor(.green.opacity(0.9))
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .frame(height: 75)
                        .padding(6)
                        .background(Color.black.opacity(0.6))
                        .cornerRadius(6)
                    }
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.black.opacity(0.45))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(neonCyan.opacity(0.35), lineWidth: 1)
                )
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.08, green: 0.08, blue: 0.14).opacity(0.92))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(
                        LinearGradient(
                            colors: [neonCyan, neonPurple, neonPink],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 2
                    )
            )
            .shadow(color: neonCyan.opacity(0.3), radius: 20, x: 0, y: 0)
            .padding(.horizontal, 20)
        }
    }

    private func runConfig(index: Int) {
        if let url = Bundle.main.url(forResource: "config", withExtension: "cs"),
           let text = try? String(contentsOf: url, encoding: .utf8) {
            logMessage = "[OK] Đã chạy config.cs -> Config \(index)"
            configContent = text
        } else {
            logMessage = "[ERR] Không tìm thấy config.cs trong app!"
            configContent = ""
        }
    }

    private func resetConfig() {
        logMessage = "[IDLE] Đã tắt Config."
        configContent = ""
    }
}

struct NeonToggleRow: View {
    let title: String
    let subtitle: String
    let accentColor: Color
    @Binding var isOn: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 16, weight: .bold, design: .monospaced))
                    .foregroundColor(isOn ? accentColor : .white)
                    .shadow(color: isOn ? accentColor.opacity(0.8) : .clear, radius: 6)

                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundColor(.gray)
            }

            Spacer()

            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(accentColor)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(isOn ? accentColor.opacity(0.14) : Color.white.opacity(0.04))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(isOn ? accentColor : Color.white.opacity(0.12), lineWidth: 1.5)
        )
        .shadow(color: isOn ? accentColor.opacity(0.35) : .clear, radius: 8)
        .animation(.easeInOut(duration: 0.2), value: isOn)
    }
}
