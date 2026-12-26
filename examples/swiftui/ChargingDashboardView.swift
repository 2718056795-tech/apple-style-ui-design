import Charts
import SwiftUI

/// 示例：充电页「大数字仪表盘」骨架（见 examples/itoolbox.md）。
/// 数据为演示值；真实项目中读不到的量应显示 "—" 并说明原因，不填假数据。
struct ChargingDashboardView: View {
    struct PowerSample: Identifiable {
        let id = UUID()
        let minute: Int
        let watts: Double
    }

    private let samples: [PowerSample] = [
        .init(minute: 0, watts: 18), .init(minute: 2, watts: 42),
        .init(minute: 4, watts: 58), .init(minute: 6, watts: 65),
        .init(minute: 8, watts: 64), .init(minute: 10, watts: 61),
        .init(minute: 12, watts: 57), .init(minute: 14, watts: 52),
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: AppSpacing.groupSpacing) {
                    heroCard
                    statRow
                    historyGroup
                }
                .padding(.horizontal, AppSpacing.pageMargin)
                .padding(.vertical, AppSpacing.l)
            }
            .background(AppColor.background)
            .navigationTitle("充电")
        }
    }

    // MARK: - 主数据卡

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: AppSpacing.m) {
            HStack {
                Label {
                    Text("充电中")
                        .foregroundStyle(AppColor.textPrimary)
                } icon: {
                    Image(systemName: "bolt.fill")
                        .foregroundStyle(AppColor.statusCharging)
                }
                .font(.footnote.weight(.semibold))
                .padding(.horizontal, AppSpacing.m)
                .padding(.vertical, AppSpacing.s)
                .background(AppColor.surfaceMuted, in: Capsule())
                Spacer()
                Text("82%")
                    .font(.headline)
                    .foregroundStyle(AppColor.textPrimary)
                    .monospacedDigit()
            }

            HStack(alignment: .firstTextBaseline, spacing: AppSpacing.s) {
                Text("65")
                    .font(.system(size: 56, weight: .semibold))
                    .foregroundStyle(AppColor.textPrimary)
                    .monospacedDigit()
                    .contentTransition(.numericText())
                Text("W")
                    .font(.subheadline)
                    .foregroundStyle(AppColor.textSecondary)
            }

            Text("协商 20V ⎓ 3.25A · 预计 38 分钟充满")
                .font(.footnote)
                .foregroundStyle(AppColor.textSecondary)

            Chart(samples) { sample in
                AreaMark(
                    x: .value("分钟", sample.minute),
                    y: .value("功率", sample.watts)
                )
                .foregroundStyle(AppColor.accent.opacity(0.12))
                .interpolationMethod(.catmullRom)

                LineMark(
                    x: .value("分钟", sample.minute),
                    y: .value("功率", sample.watts)
                )
                .foregroundStyle(AppColor.accent)
                .lineStyle(StrokeStyle(lineWidth: 2.5, lineCap: .round))
                .interpolationMethod(.catmullRom)
            }
            .chartYAxis {
                AxisMarks(position: .leading)
            }
            .chartXAxis(.hidden)
            .frame(height: 120)
            .accessibilityLabel("功率曲线，当前 65 瓦，充电中")
        }
        .appCard(padding: AppSpacing.heroCardPadding)
    }

    // MARK: - 双统计小块

    private var statRow: some View {
        HStack(spacing: AppSpacing.m) {
            statBlock(label: "电压", value: "20.1", unit: "V")
            statBlock(label: "电流", value: "3.24", unit: "A")
            statBlock(label: "温度", value: "34.6", unit: "°C")
        }
    }

    private func statBlock(label: String, value: String, unit: String) -> some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            Text(label)
                .font(.footnote)
                .foregroundStyle(AppColor.textSecondary)
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value)
                    .font(.headline)
                    .foregroundStyle(AppColor.textPrimary)
                    .monospacedDigit()
                Text(unit)
                    .font(.caption)
                    .foregroundStyle(AppColor.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .appCard()
    }

    // MARK: - 分组列表

    private var historyGroup: some View {
        VStack(alignment: .leading, spacing: AppSpacing.s) {
            Text("记录")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(AppColor.textSecondary)
                .padding(.leading, AppSpacing.xs)

            VStack(spacing: 0) {
                row(icon: "clock.arrow.circlepath", title: "充电历史", value: "近 30 天")
                Rectangle()
                    .fill(AppColor.separator)
                    .frame(height: 0.5)
                    .padding(.leading, 40)
                row(icon: "exclamationmark.triangle", title: "异常记录", value: "无")
                Rectangle()
                    .fill(AppColor.separator)
                    .frame(height: 0.5)
                    .padding(.leading, 40)
                row(icon: "bell.badge", title: "充满提醒", value: "已开启")
            }
            .background(
                AppColor.surface,
                in: RoundedRectangle(cornerRadius: AppRadius.card, style: .continuous)
            )
        }
    }

    private func row(icon: String, title: String, value: String) -> some View {
        Button {
            // 导航到对应二级页
        } label: {
            HStack(spacing: AppSpacing.m) {
                Image(systemName: icon)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(AppColor.accent)
                    .frame(width: 28, height: 28)
                    .background(
                        AppColor.accentSoft,
                        in: RoundedRectangle(cornerRadius: 7, style: .continuous)
                    )
                Text(title)
                    .font(.headline)
                    .foregroundStyle(AppColor.textPrimary)
                Spacer()
                Text(value)
                    .font(.subheadline)
                    .foregroundStyle(AppColor.textSecondary)
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppColor.textTertiary)
            }
            .padding(.horizontal, AppSpacing.l)
            .frame(minHeight: 52)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ChargingDashboardView()
}
