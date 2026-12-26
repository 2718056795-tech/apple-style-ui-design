# 来源与取舍

本规范由以下来源组合而成。原则：**Apple 一家定平台规则，Stringers 定风格方向，SwiftUI 生态补动效组件，其他五家设计系统只借通用间距观念。** 所有来源只引用方向与链接，不复制原文、样张或组件代码。

## 1. Apple Human Interface Guidelines（平台规则，最高优先级）

官方入口：<https://developer.apple.com/design/human-interface-guidelines/>

本规范主要依据的页面（归纳为 DESIGN.md 的原则与硬约束，未复制原文）：

- Layout：<https://developer.apple.com/design/human-interface-guidelines/layout>
- Typography：<https://developer.apple.com/design/human-interface-guidelines/typography>
- Color：<https://developer.apple.com/design/human-interface-guidelines/color>
- Materials（含 Liquid Glass）：<https://developer.apple.com/design/human-interface-guidelines/materials>
- Tab bars：<https://developer.apple.com/design/human-interface-guidelines/tab-bars>
- Lists and tables：<https://developer.apple.com/design/human-interface-guidelines/lists-and-tables>
- Charts：<https://developer.apple.com/design/human-interface-guidelines/charts>
- Motion：<https://developer.apple.com/design/human-interface-guidelines/motion>
- Accessibility：<https://developer.apple.com/design/human-interface-guidelines/accessibility>
- SF Symbols：<https://developer.apple.com/design/human-interface-guidelines/sf-symbols>

取舍理由：目标是原生 SwiftUI App，用户对 iOS 系统惯例的肌肉记忆就是最好的可用性。HIG 的安全区、动态字体、44pt 点击区、深色模式等要求全部进入验收清单。

配套工具：[dickwu/apple-design-skill](https://github.com/dickwu/apple-design-skill) 把 HIG 整理成可供 AI 编程工具审查界面的 Skill（其 Skill 代码为 MIT，内含 HIG 文本版权归 Apple）。本仓库的 SKILL.md 是独立编写的精简工作流，未复制其内容；需要深度审查时可另行安装该 Skill，但注意不要把 HIG 原文再分发进公开仓库。

## 2. Stringers 风格库（风格方向）

入口：<https://stringers.io/styles/>

从其数百套 App 界面风格中按「iOS 系统感、工具类、浅色、单强调色」筛选，选定：

- **Native**（首选版式）：<https://stringers.io/styles/?s=native> — 雾灰白底、大数字曲线卡、分组列表、悬浮底栏。修正点：其主数字灰度偏低，本规范改为近黑。
- **Linen Cobalt**（备选/强调色来源）：<https://stringers.io/styles/?s=linen-cobalt> — 暖米白底、钴蓝 `#2E5AD8`、分组列表留白。本规范取其钴蓝作唯一强调色。
- 局部借鉴：Porcelain Deck（数据卡组织）、Redline Bracket（仪表数据条，红色只作告警）、Brushed Reel（黑色读数面板，弃拟物表盘）、Porcelain Squall（点阵回顾，数据色阶收敛为单色）。

明确排除：趣味插画、大胆撞色、复古拟物、杂志排版、深色霓虹仪表、蓝紫渐变——与工具 App 的克制系统感冲突。

注意：Stringers 的风格规范与样张版权归其作者，本仓库只记录风格名称、链接与配色方向，未复制其 DESIGN.md 或图片。

## 3. SwiftUI 动效与组件生态（实现参考）

来自 X 帖子 [@awe0_io 的 6 个 UI/动画库清单](https://x.com/awe0_io/status/2135306207393132822)，只取原生 SwiftUI 的三个：

- [ShipSwift](https://github.com/signerlabs/ShipSwift)：动画组件与图表/KPI 卡，适合充电主页与网速页。注意其仓库较新且带付费版，复制单文件前先审代码并核对许可证，不建议整包依赖。
- [Pow](https://github.com/EmergeTools/Pow)：状态变化特效，用于插电/充满/测速完成等一次性反馈，克制使用。
- [open-swiftui-animations](https://github.com/amosgyamfi/open-swiftui-animations)：弹簧动画参考集，对应 DESIGN.md 第 5 节参数。

排除 Reacticx、HeroUI Native、Voltra：均为 React Native/Expo 生态，不为动画库更换技术栈；小组件与实时活动用系统 WidgetKit / ActivityKit。

## 4. 其他五家设计系统（只借观念，不进 iOS 界面）

来自 X 帖子 [@iskunzhenbai 的 6 家设计规范清单](https://x.com/iskunzhenbai/status/2135316918789902608)（与 Apple HIG 并列的另外五家）：

- Google Material Design：<https://m3.material.io/foundations/layout/understanding-layout>
- Microsoft Fluent 2：<https://fluent2.microsoft.design/layout>
- IBM Carbon：<https://carbondesignsystem.com/building-blocks/layout>
- Atlassian Design：<https://atlassian.design/foundations/spacing>
- Ant Design：<https://ant.design/docs/spec/layout>

定位：这五家是安卓与网页的设计语言，其组件形态（FAB、Material 卡片阴影、24 栏栅格等）进入 iOS 原生 App 会破坏系统感，因此不作为界面依据。唯一借用的是跨平台通用观念——间距用 4/8 倍数刻度、分组靠留白、栅格对齐——这些已写入 DESIGN.md 2.3 节，建 Web 空间与个人网站时同样适用。

## 5. 组合关系一览

| 问题 | 由谁回答 |
| --- | --- |
| 长什么样（版式、配色方向） | Stringers Native + Linen Cobalt |
| 符不符合 iOS 规矩（组件、安全区、无障碍） | Apple HIG |
| 动起来什么样（弹簧、状态反馈） | ShipSwift / Pow / open-swiftui-animations 的思路 |
| 间距为什么是这几个数 | 五家系统的通用刻度观念 + HIG 边距惯例 |
