import SwiftUI
import Network
import UIKit

@main
struct NOVORTEXBoostApp: App {
    var body: some Scene {
        WindowGroup { KeyGateView().preferredColorScheme(.dark) }
    }
}

struct KeyGateView: View {
    @State private var key = ""
    @State private var unlocked = false
    @State private var error = false
    var body: some View {
        Group {
            if unlocked { DashboardView() }
            else {
                ZStack {
                    LinearGradient(colors: [.black, Color(red: 0.02, green: 0.09, blue: 0.15)], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
                    VStack(spacing: 20) {
                        Image(systemName: "bolt.shield.fill").font(.system(size: 54)).foregroundStyle(Color.cyan)
                        Text("NOVORTEX BOOST").font(.system(size: 28, weight: .black, design: .rounded)).foregroundStyle(.cyan)
                        Text("SECURITY VERIFICATION").font(.caption.bold()).tracking(2).foregroundStyle(.white.opacity(0.65))
                        SecureField("ENTER ACCESS KEY", text: $key).textInputAutocapitalization(.never).autocorrectionDisabled().padding().background(.white.opacity(0.08)).clipShape(RoundedRectangle(cornerRadius: 12)).overlay(RoundedRectangle(cornerRadius: 12).stroke(.cyan.opacity(0.5)))
                        Button { if key == "BloxKid" { unlocked = true; error = false } else { error = true } } label: { Text("UNLOCK").fontWeight(.heavy).frame(maxWidth: .infinity).padding().background(Color.cyan).foregroundStyle(.black).clipShape(RoundedRectangle(cornerRadius: 12)) }
                        if error { Text("KEY KHÔNG ĐÚNG").font(.caption.bold()).foregroundStyle(.red) }
                        Text("FREE EDITION • iPHONE").font(.caption2).foregroundStyle(.white.opacity(0.45))
                    }.padding(28)
                }
            }
        }
    }
}

@MainActor final class DeviceStatus: ObservableObject {
    @Published var thermal = "Đang kiểm tra"
    @Published var network = "Đang kiểm tra"
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "novortex.network")
    func start() {
        updateThermal()
        monitor.pathUpdateHandler = { [weak self] path in
            Task { @MainActor in self?.network = path.status == .satisfied ? (path.usesInterfaceType(.wifi) ? "Wi-Fi" : "Có kết nối") : "Mất kết nối" }
        }
        monitor.start(queue: queue)
    }
    func updateThermal() {
        switch ProcessInfo.processInfo.thermalState {
        case .nominal: thermal = "Bình thường"
        case .fair: thermal = "Ấm — cân nhắc giảm tải"
        case .serious: thermal = "Nóng — nên nghỉ game"
        case .critical: thermal = "Rất nóng — ngừng chơi, để nguội tự nhiên"
        @unknown default: thermal = "Không xác định"
        }
    }
}

struct DashboardView: View {
    @StateObject private var status = DeviceStatus()
    private let cyan = Color(red: 0.18, green: 0.84, blue: 1)
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.black, Color(red: 0.02, green: 0.08, blue: 0.14)], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("NOVORTEX").font(.system(size: 32, weight: .black, design: .rounded)).tracking(1.5).foregroundStyle(cyan)
                        Text("BOOST / MAX PERFORMANCE").font(.caption2.bold()).tracking(2).foregroundStyle(.white.opacity(0.6))
                        HStack { statusTile("THERMAL STATE", status.thermal, "thermometer.medium"); statusTile("NETWORK", status.network, "wifi") }
                        Button {
                            if let url = URL(string: "roblox://") {
                                UIApplication.shared.open(url, options: [:]) { opened in
                                    if !opened, let webURL = URL(string: "https://www.roblox.com/home") {
                                        UIApplication.shared.open(webURL)
                                    }
                                }
                            }
                        } label: {
                            Label("OPEN ROBLOX", systemImage: "gamecontroller.fill")
                                .font(.system(size: 15, weight: .heavy, design: .rounded))
                                .tracking(1)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(cyan)
                                .foregroundStyle(.black)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        module("AUTO THERMAL CARE", "Đọc trạng thái nhiệt iOS và cảnh báo. Không thể chủ động làm mát hoặc điều khiển CPU/GPU.", "thermometer.sun")
                        module("FPS STABILITY", "Hướng dẫn giảm tải đồ họa Roblox. iOS không cho app khác ép FPS hoặc đọc FPS nội bộ Roblox.", "speedometer")
                        module("CRASH GUARD", "Đưa ra khuyến nghị giảm nguy cơ quá tải; không thể ngăn iOS đóng ứng dụng Roblox.", "shield.lefthalf.filled")
                        module("TEXTURE CLEANER", "Không thể truy cập/xóa texture hoặc cache riêng của Roblox do sandbox iOS.", "square.stack.3d.up.slash")
                        module("SMART VPN", "Chưa cấu hình máy chủ VPN. Cần máy chủ thật và entitlement Network Extension; không nhúng máy chủ giả.", "lock.shield")
                        Button { status.updateThermal() } label: { Label("REFRESH STATUS", systemImage: "arrow.clockwise").fontWeight(.bold).frame(maxWidth: .infinity).padding().background(cyan).foregroundStyle(.black).clipShape(RoundedRectangle(cornerRadius: 12)) }
                        Text("NOVORTEX BOOST • FREE EDITION").font(.caption2).foregroundStyle(.white.opacity(0.4)).frame(maxWidth: .infinity).padding(.top, 6)
                    }.padding(18)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .onAppear { status.start() }
        }
    }
    private func statusTile(_ title: String, _ value: String, _ icon: String) -> some View {
        VStack(alignment: .leading, spacing: 8) { Image(systemName: icon).foregroundStyle(cyan); Text(title).font(.caption2.bold()).foregroundStyle(.white.opacity(0.55)); Text(value).font(.subheadline.bold()).foregroundStyle(.white).fixedSize(horizontal: false, vertical: true) }.frame(maxWidth: .infinity, alignment: .leading).padding(13).background(.white.opacity(0.06)).overlay(RoundedRectangle(cornerRadius: 14).stroke(cyan.opacity(0.25))).clipShape(RoundedRectangle(cornerRadius: 14))
    }
    private func module(_ title: String, _ detail: String, _ icon: String) -> some View {
        HStack(alignment: .top, spacing: 12) { Image(systemName: icon).font(.title3).foregroundStyle(cyan).frame(width: 34); VStack(alignment: .leading, spacing: 5) { Text(title).font(.caption.bold()).tracking(0.8).foregroundStyle(.white); Text(detail).font(.caption).foregroundStyle(.white.opacity(0.62)).fixedSize(horizontal: false, vertical: true) } }.padding(14).background(.white.opacity(0.045)).overlay(RoundedRectangle(cornerRadius: 14).stroke(.white.opacity(0.08))).clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
