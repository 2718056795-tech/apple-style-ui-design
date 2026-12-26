import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

/// 设计令牌，与仓库根目录 DESIGN.md 第 2 节、tokens.json 保持一致。
/// 页面代码只从这里取色、间距与圆角，不写裸数值。
enum AppColor {
    static let background = dynamic(light: 0xF6F6F4, dark: 0x000000)
    static let surface = dynamic(light: 0xFFFFFF, dark: 0x1C1C1E)
    static let surfaceMuted = dynamic(light: 0xECECE9, dark: 0x2C2C2E)
    static let textPrimary = dynamic(light: 0x111113, dark: 0xF5F5F7)
    static let textSecondary = dynamic(light: 0x6E6E73, dark: 0x98989F)
    static let textTertiary = dynamic(light: 0xAEAEB2, dark: 0x636366)
    static let separator = dynamic(light: 0xE3E3DF, dark: 0x38383A)
    /// 唯一强调色：Linen Cobalt 钴蓝，深色模式提亮以满足对比度。
    static let accent = dynamic(light: 0x2E5AD8, dark: 0x6E8BFF)
    static let accentSoft = dynamic(light: 0xE4EBFC, dark: 0x1E2A4A)
    /// 主按钮填充：与强调色文字分开取值。深色模式保持浅色钴蓝，
    /// 否则白字压提亮强调色对比度只有 3.09:1，不合格。
    static let accentButton = dynamic(light: 0x2E5AD8, dark: 0x2E5AD8)
    static let statusCharging = dynamic(light: 0xB25E09, dark: 0xE8A33D)
    static let statusOK = dynamic(light: 0x248A3D, dark: 0x30D158)
    static let statusDanger = dynamic(light: 0xD70015, dark: 0xFF453A)

    private static func dynamic(light: UInt32, dark: UInt32) -> Color {
        Color(uiColor: UIColor { traits in
            traits.userInterfaceStyle == .dark
                ? UIColor(rgb: dark)
                : UIColor(rgb: light)
        })
    }
}

private extension UIColor {
    convenience init(rgb: UInt32) {
        self.init(
            red: CGFloat((rgb >> 16) & 0xFF) / 255,
            green: CGFloat((rgb >> 8) & 0xFF) / 255,
            blue: CGFloat(rgb & 0xFF) / 255,
            alpha: 1
        )
    }
}

/// 间距刻度只从 4/8/12/16/20/24/32 里取。
enum AppSpacing {
    static let xs: CGFloat = 4
    static let s: CGFloat = 8
    static let m: CGFloat = 12
    static let l: CGFloat = 16
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 24
    static let xxxl: CGFloat = 32
    /// 页面左右边距；密集列表可用 16。
    static let pageMargin: CGFloat = 20
    static let cardPadding: CGFloat = 16
    static let heroCardPadding: CGFloat = 20
    static let groupSpacing: CGFloat = 24
}

/// 圆角三档，全部连续圆角；嵌套时内层 = 外层 - 间距。
enum AppRadius {
    static let control: CGFloat = 12
    static let card: CGFloat = 20
    static let panel: CGFloat = 24
}

extension View {
    /// 数据卡容器：白卡 + 连续圆角，浅色一层极淡阴影，深色靠明度差分层。
    func appCard(padding: CGFloat = AppSpacing.cardPadding) -> some View {
        self
            .padding(padding)
            .background(
                AppColor.surface,
                in: RoundedRectangle(cornerRadius: AppRadius.card, style: .continuous)
            )
            .shadow(color: .black.opacity(0.04), radius: 12, y: 2)
    }
}

extension Animation {
    /// 常规弹簧：response 0.35-0.5、阻尼 0.85-1.0。
    static let appStandard = Animation.spring(response: 0.42, dampingFraction: 0.9)
    /// 干脆型：按钮、开关、胶囊切换。
    static let appSnappy = Animation.spring(response: 0.3, dampingFraction: 0.85)
    /// 只用于成功反馈的弹性。
    static let appSuccess = Animation.spring(response: 0.45, dampingFraction: 0.7)
}
