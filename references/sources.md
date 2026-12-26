# 参考来源与适用范围

本指南以 [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/) 为平台依据，结合可核查的实现示例与独立设计判断。以下按用途查找，专题正文附具体文档或代码链接。

## Apple 官方

- [设计原则](https://developer.apple.com/cn/design/human-interface-guidelines/design-principles)、[iOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-ios)、[iPadOS](https://developer.apple.com/cn/design/human-interface-guidelines/designing-for-ipados/)、[macOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-macos)与[品牌](https://developer.apple.com/design/human-interface-guidelines/branding)用于判断用户目标、平台习惯与品牌表达。
- [HIG 中文笔记](apple-hig.md)按 12 个主题整理布局、字体、颜色、材质、标签栏、列表、图表、动效、无障碍、按钮、Sheet 和深色模式。每项都有独立场景与官方原文。
- [Apple 设计资源](https://developer.apple.com/cn/design/resources/)、[SF Symbols](https://developer.apple.com/sf-symbols/) 和 [Icon Composer](https://developer.apple.com/icon-composer/)可用于核对系统组件与图标表现。目标系统的可用性、符号限制和资源使用条件要单独确认。
- [SwiftUI 文档](https://developer.apple.com/documentation/swiftui)、[UIKit 文档](https://developer.apple.com/documentation/uikit)、[WWDC25 材质与层次](https://developer.apple.com/videos/play/wwdc2025/219/)、[WWDC26 品牌表达](https://developer.apple.com/videos/play/wwdc2026/251/)及 [iPhone 使用手册](https://support.apple.com/zh-cn/guide/iphone/iphd6804774e/27/ios/27)补充控件、材质和用户设置的版本差异。

## 设计与实现专题

- [按钮与配色](button-color.md)　结合 Fanch-hui/Apple-design、rhast2ax/apple-hig-26 与 LiquidGlass-SwiftUI-Showcase 核对控件分层和外观变化。正文中的示意图为本指南绘制，颜色是算例。对比度方法参见 W3C 的[文字对比度](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum)及[非文字对比度](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast)。
- [导航、表单与异常](controls-navigation.md)　用 Point-Free 的 Swift Navigation、Composable Architecture 示例研究互斥弹层、焦点和搜索请求。参考交互逻辑时不要求采用其架构。
- [图标、启动和材质](icons-appearance-glass.md)　对照 pchelnikov/Liquid-Glass-Examples 的融合、形变、滚动边缘与背景测试。示例参数需在真实内容上复核。
- [窗口、输入与反馈](adaptation-interaction.md)　CVS Health 的 SwiftUI 无障碍示例与 Pow 的反馈分类帮助检查替代操作、布局重排和触觉。
- [SwiftUI 动效库](swiftui-motion.md)　ShipSwift、Pow、open-swiftui-animations 的适用场景与实现取舍。
- [设计评审](apple-design-skill.md)　借鉴 dickwu/apple-design-skill 的证据分类、审查顺序与改进建议。实际使用时可复制[验收清单](review.md)。

## 跨产品与跨平台设计研究

- [十个 GitHub 项目的应用与限制](community-practice.md)　来自 [Nero 的清单](https://x.com/neropursue/status/2136770507726872718)（[文字镜像](https://api.fxtwitter.com/neropursue/status/2136770507726872718)）。逐项链接到查阅的文件版本。前端布局、品牌研究、操作评审和动效案例可用于提出设计假设，平台交互回到系统组件核对。
- [五套设计系统的比较](other-design-systems.md)　Material 3、Fluent 2、Carbon、Atlassian 和 Ant Design 的分组、密度和响应式思路。明确区分直接阅读与搜索摘要，数值保留原单位。
- [Stringers 风格样本](stringers.md)　用 Native 与 Linen Cobalt 演示怎样记录样张观察、拆分设计角色和验证偏好。
- 早期线索还包括 [@awe0_io 的动效与界面资料](https://x.com/awe0_io/status/2135306207393132822)和 [@iskunzhenbai 的设计系统资料](https://x.com/iskunzhenbai/status/2135316918789902608)。具体观点按专题所列原始资料核对。

## 证据如何使用

平台默认值、最低值与工程起点分开记录。色彩计算须保留实际前景与底色，不能用单一色对证明整个界面可用。截图观察不推断精确尺寸或操作行为。社区代码用于了解实现方式，引入前核对目标版本、维护情况与许可。Apple 或社区资料更新后，优先回到相应页面和目标系统重新验证。

[返回主指南](../DESIGN.md)
