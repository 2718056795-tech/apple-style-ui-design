---
name: apple-style-ui-design
description: 按 Apple HIG 平台规则与 Native/Linen Cobalt 风格基线，新建或审查原生 SwiftUI 工具类 App 界面。适用于充电/网速数据面板、工具与文件分组列表、订阅日历等页面；也适用于把同一套令牌映射到 Web 空间与个人网站。
---

# Apple Style UI Design

先读同目录的 `DESIGN.md` 全文，它是汇总规格；需要查某条规则的出处时再读 `references/` 下对应参考分支（apple-hig / stringers / apple-design-skill / swiftui-motion / other-design-systems）。本文件只规定工作流。数值以 DESIGN.md 与 `tokens.json` 为准，不要凭记忆另编一套；引用数值时带来源等级（[HIG]/[计算]/[工程]/[观察]，见 DESIGN.md 开头），无规范覆盖处明说是自己的判断。

## 新建页面时

1. **选骨架**：从 DESIGN.md 第 4 节三种骨架里选一种（大数字仪表盘 / 安静分组列表 / 日历时间线），说明选择理由。不要混搭骨架。
2. **套令牌**：颜色、字号、间距、圆角全部从令牌取；页面代码里不出现裸色值和刻度外间距。SwiftUI 先引入 `examples/swiftui/DesignTokens.swift` 同款令牌定义。
3. **用系统组件**：NavigationStack 大标题、List 分组、TabView、Sheet、SF Symbols 优先；自绘前先确认系统组件做不到，并写明原因。
4. **三态齐全**：空状态、加载、数据不可用与正常态一起交付；数据不可用显示 `—` 加原因，绝不填假数据。
5. **自检**：按 DESIGN.md 第 8 节验收清单逐项核对，深色模式与 Dynamic Type 最大档必须实际看过再交付。

## 审查已有界面时

逐项对照 DESIGN.md，输出问题清单，每条包含三部分：

- **问题**：具体位置和现象（如「充电页主数字为 #AEAEB2 灰色」）
- **依据**：违反的规则（引用 DESIGN.md 章节，如「2.1 主数字必须 textPrimary」）
- **改法**：可直接执行的修改（给出令牌名或数值，不写「优化一下」这类空话）

审查顺序（五透镜，借鉴 apple-design-skill）：无障碍与对比度 → 平台惯例（系统组件、底栏、安全区）→ 视觉令牌（颜色/间距/圆角）→ 交互与状态（加载/空/错误/破坏性操作）→ 动效与文案。禁止清单（第 7 节）命中任何一条，单独列为必须修改。报告先给总评（可交付/小修/大改/重做），再列问题清单。

## 硬约束

- 一个强调色；状态色只表达状态。
- 间距只用 4/8/12/16/20/24/32；页面边距 20（密集列表 16）。
- 主数字近黑、等宽数字；正文对比度 ≥ 4.5:1。
- 可点元素 ≥ 44×44；整行可点。
- 动效只用弹簧参数（DESIGN.md 第 5 节），不用线性缓动。
- 不复制 Apple HIG 原文、不复制 Stringers 样张与第三方组件代码；需要组件时引用来源并核对许可证（见 `references/sources.md`）。
