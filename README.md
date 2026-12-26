# apple-style-ui-design

一套面向原生 SwiftUI 工具类 App 的 Apple 风格 UI 设计规范：把 Apple Human Interface Guidelines（HIG）的平台规则、Stringers 风格库里筛选出的版式方向、以及 SwiftUI 动效组件生态，结合成一份可以直接交给 AI 编程工具或设计师执行的规格。

> 本项目是独立的个人设计项目，受 Apple 设计语言启发，与 Apple Inc. 无关，未获其背书。规范正文为原创归纳，不收录 HIG 原文；引用来源见 [references/sources.md](references/sources.md)。

## 设计方向一句话

**Native 的版式 + Linen Cobalt 的钴蓝强调色 + Apple HIG 的平台规则。**

- 雾灰白底、白色卡片、近黑文字、只有一个钴蓝强调色（`#2E5AD8`）
- 大标题 + 分组列表 + 大数字数据卡 + 悬浮底栏，像 iOS 系统 App 一样干净克制
- 不要蓝紫渐变、不要多色并置、不要吉祥物和拟物装饰——那是「AI 味」的来源

## 仓库结构

| 文件 | 用途 |
| --- | --- |
| [DESIGN.md](DESIGN.md) | 主规范：设计令牌（颜色/字号/间距/圆角）、组件规格、页面骨架、动效、无障碍、验收清单 |
| [SKILL.md](SKILL.md) | 给 AI 编程工具的 Skill：按本规范新建或审查 SwiftUI 界面的工作流 |
| [tokens.json](tokens.json) | 机器可读的设计令牌，与 DESIGN.md 数值一致 |
| [references/sources.md](references/sources.md) | 来源与取舍：HIG、apple-design-skill、Stringers、动效库、其他五家设计系统的定位 |
| [examples/itoolbox.md](examples/itoolbox.md) | 落地示例：充电 / 文件 / 工具三页如何套用本规范 |
| [examples/swiftui/](examples/swiftui/) | 可运行的 SwiftUI 示例：设计令牌 + 充电数据面板 |

## 怎么用

**给 AI 编程工具**：把 `DESIGN.md` 和 `SKILL.md` 一起交给它，说「按这份规范做/改这个页面」。SKILL.md 里写明了新建与审查两条工作流和报告格式。

**给人看**：先读 DESIGN.md 的第 1–3 节（原则、令牌、组件），再看 examples/itoolbox.md 的页面骨架，最后用 DESIGN.md 末尾的验收清单逐项核对。

**在 SwiftUI 里**：复制 `examples/swiftui/DesignTokens.swift` 到项目里，所有颜色、间距、圆角都从令牌取，不在页面代码里写裸数值。

## 适用范围

- 原生 SwiftUI / UIKit 的 iOS 工具类、数据类 App（充电监测、网速、文件、订阅管理等）
- 同样适用于 Muse 空间、个人网站等 Web 界面：令牌和骨架可直接映射为 CSS 变量，见 DESIGN.md 第 9 节
- 不适用于游戏、社交、内容消费类 App——那些需要更强的品牌表达，本规范的克制路线会显得寡淡

## 许可与边界

- 本仓库的规范文字与示例代码为原创内容；仓库尚未添加开源许可证，在添加之前默认保留所有权利。
- Apple HIG 原文版权归 Apple Inc.，本仓库只做归纳并链接回官方页面，不复制原文。
- Stringers 风格样张、ShipSwift / Pow 等第三方组件的版权与许可归各自作者；本仓库只引用其设计方向和链接，复制任何组件代码前请先核对对应仓库的许可证。
