# iOS 按钮、配色与 Liquid Glass

设计一个控件时，先问「点了会发生什么」，再决定颜色和材质。以下用 iToolbox 的测速、文件和充电页面说明。项目定版见 [DESIGN.md](../DESIGN.md) 第 2.1、2.5、3.5 节，浅深色取值见 [tokens.json](../tokens.json)。

## 从一次测速看按钮层级

1. **还没开始**。突出「开始测速」。同组的「查看历史」用普通样式，两者同高。空间不足时改为上下排列，保留完整文字。只读的上次测速结果用主文字色，避免看起来像链接。
2. **正在测速**。立即反馈按压，在原位显示进度和「测速中…」。禁用重复启动，任务入口也要防止重复执行。如果能停止，保留可用的「停止测速」，不要把整组控件一起禁用。
3. **得到结果**。读数成为视觉重点，单位和时间降一级。「再次测速」可以成为主操作。成功可加绿色勾和「已完成」，避免把整张结果卡染绿。
4. **失败或不可用**。显示原因和可行的下一步。网络中断可给「重试」，缺少权限可给「打开设置」。单独一个红点无法说明怎样解决问题。

其他操作按后果区分。取消编辑用 `.cancel`，停止可重启的任务用普通按钮，清空记录用 `.destructive` 并确认影响范围。图标按钮用熟悉的 SF Symbols，保留「分享报告」这样的朗读名称。筛选项选中时加勾选标记，并让 VoiceOver 能读出选中状态。

## 怎样选颜色

- **系统界面**。正文与说明用 `.foregroundStyle(.primary)` 和 `.foregroundStyle(.secondary)`。分组列表交给 `List` 处理。手工分组需要匹配系统时，页面用 `Color(uiColor: .systemGroupedBackground)`，组内表面用 `Color(uiColor: .secondarySystemGroupedBackground)`，分隔线用 `Color(uiColor: .separator)`。
- **品牌与选择**。链接、当前标签和选中标记使用 `accent`。自定义实色主按钮用白字搭配 `accentButton`。深色下两种蓝的亮度不同，不能互换。次按钮可用 `textPrimary` 配 `surfaceMuted`。
- **状态**。用图标和文字一起说明。充电中用琥珀色闪电，已完成用绿色勾，严重错误用红色警示图标。普通提醒优先用文字说明。自定义色需检查浅色、深色及各自的增强对比度外观，避免把参考色板当作固定的系统 RGB 值。

### 用实际底色核对对比度

按 [WCAG 相对亮度算法](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum) 对仓库里的不透明 sRGB 色对计算。下列数值按**浅色 / 深色**排列，显示两位小数，验收用未舍入值。项目对可读文字统一要求至少 4.5∶1 [工程]。

- **主按钮**。白字配 `accentButton` 为 **5.88 / 5.88**。深色下把底色换成 `accent`，白字只有 **3.09**。
- **选中胶囊**。`accent` 配 `accentSoft` 为 **4.93 / 4.58**。选中时保留文字原有不透明度。
- **卡片说明**。`textSecondary` 配 `surface` 为 **5.07 / 5.94**。换到 `surfaceMuted` 后浅色只有 **4.28**，改用 `textPrimary`。
- **充电胶囊**。`statusCharging` 配 `surfaceMuted` 为 **3.94 / 6.46**。让闪电图标保留琥珀色，「充电中」改用 `textPrimary` 后为 **15.93 / 12.80**。同理，浅色白卡上的 `statusOK` 仅 **4.40**，绿色留给勾选图标。

这些数值只涵盖指定的实色组合。透明材质、系统染色、按下和禁用状态要检查实际渲染效果。更换前景或底色后重新计算。

## 何时用玻璃

- **内容区**。充电卡、曲线、文件行和表单使用常规背景。观察滚动时读数和文字能否持续看清。
- **系统导览**。使用新 SDK 构建时，优先让系统管理 `TabView` 和工具栏。一般图标沿用默认外观，只突出关键操作，避免给父容器和子控件各加一层玻璃。
- **独立悬浮操作**。iOS 26 及以上按层级选 `.buttonStyle(.glass)` 或 `.buttonStyle(.glassProminent)`，必要时仅对主操作设置 `.tint(AppColor.accentButton)`。自定义组合控件再考虑 `.glassEffect()`。支持较早的 iOS 时用可用性判断，回退到 `.bordered` 或 `.borderedProminent`。
- **检查边界**。把浅色图片、深色图片、密集文字分别滚到控件下方，切换「降低透明度」「增强对比度」。如果内容干扰按钮识别，先恢复系统默认材质，再考虑其他处理。

## 依据与取舍

- **Apple 官方**。[按钮](https://developer.apple.com/cn/design/human-interface-guidelines/buttons)、[颜色](https://developer.apple.com/cn/design/human-interface-guidelines/color)、[材质](https://developer.apple.com/cn/design/human-interface-guidelines/materials)、[无障碍](https://developer.apple.com/cn/design/human-interface-guidelines/accessibility)用于核对平台规则。[SwiftUI 自定义视图](https://developer.apple.com/documentation/SwiftUI/Applying-Liquid-Glass-to-custom-views)和 [Apple 设计资源](https://developer.apple.com/cn/design/resources/)用于核对实现与视觉效果。
- **[Fanch-hui/Apple-design](https://github.com/Fanch-hui/Apple-design)**。参考[按钮层级与状态](https://github.com/Fanch-hui/Apple-design/blob/main/ios-design/references/navigation-components.md)、[颜色与材质](https://github.com/Fanch-hui/Apple-design/blob/main/ios-design/references/materials-motion.md)和[自定义组件](https://github.com/Fanch-hui/Apple-design/blob/main/ios-design/references/custom-components.md)。沿用本项目的钴蓝、50 pt 自定义主按钮起始高度和 12 pt 圆角。社区示例中的 52 pt 和 16 pt 属于作者的选项。
- **[rhast2ax/apple-hig-26](https://github.com/rhast2ax/apple-hig-26)**。用社区整理的[按钮示意图](https://github.com/rhast2ax/apple-hig-26/blob/main/components/menus-and-actions/buttons.md)、[浅深色板](https://github.com/rhast2ax/apple-hig-26/blob/main/foundations/color.md)和[材质对照](https://github.com/rhast2ax/apple-hig-26/blob/main/foundations/materials.md)查找示例。版本差异以 Apple 当前文档为准。
- **[LiquidGlass-SwiftUI-Showcase](https://github.com/sk1gl4a/LiquidGlass-SwiftUI-Showcase)**。对照[玻璃按钮示例](https://github.com/sk1gl4a/LiquidGlass-SwiftUI-Showcase/blob/main/LiquidGlassShowcase/GlassButtonStylesView.swift)区分普通、突出和染色效果。实际页面按任务选用一种主样式，示例工程无需作为依赖引入。
