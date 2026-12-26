# apple-style-ui-design

一套面向原生 SwiftUI 工具类 App 的 Apple 风格 UI 设计规范：把 Apple Human Interface Guidelines（HIG）的平台规则、Stringers 风格库里筛选出的版式方向、以及 SwiftUI 动效组件生态，结合成一份可以直接交给 AI 编程工具或设计师执行的规格。

> 本项目是独立的个人设计项目，受 Apple 设计语言启发，与 Apple Inc. 无关，未获其背书。规范正文为逐个打开来源链接后提炼的原创归纳，不收录 HIG 原文；每个来源的提炼文件在 [references/](references/sources.md)，DESIGN.md 附录 A 有逐条溯源表。

## 设计方向一句话

**Native 的版式 + Linen Cobalt 的钴蓝强调色 + Apple HIG 的平台规则。**

- 雾灰白底、白色卡片、近黑文字、只有一个钴蓝强调色（`#2E5AD8`）
- 大标题 + 分组列表 + 大数字数据卡 + 悬浮底栏，像 iOS 系统 App 一样干净克制
- 不要蓝紫渐变、不要多色并置、不要吉祥物和拟物装饰——那是「AI 味」的来源

## 按钮和配色从哪里看

先看[按钮、配色与 Liquid Glass](references/button-color.md)。它用一次测速串起开始、等待、成功和失败四种状态，也列出了主按钮、选中胶囊和充电提示在浅色与深色下的对比度。实现时对照 [DESIGN.md](DESIGN.md) 的第 2.1、2.5、3.5 节，交付前用第 8 节检查。

## 仓库结构

| 文件 | 用途 |
| --- | --- |
| [DESIGN.md](DESIGN.md) | 主规范：设计令牌（颜色/字号/间距/圆角）、组件规格、页面骨架、动效、无障碍、验收清单 |
| [SKILL.md](SKILL.md) | 给 AI 编程工具的 Skill：按本规范新建或审查 SwiftUI 界面的工作流 |
| [tokens.json](tokens.json) | 机器可读的设计令牌，与 DESIGN.md 数值一致 |
| [references/](references/sources.md) | 参考分支：每个来源逐个打开提炼成规则文件，原始链接只作溯源（索引见 references/sources.md） |
| [references/apple-hig.md](references/apple-hig.md) | HIG 12 页逐页提炼：字阶、对比度、点击区、材质、底栏、列表、图表等实测数值 |
| [references/button-color.md](references/button-color.md) | 按钮角色与交互、语义色与实际底色、液态玻璃适用范围、SwiftUI 示例来源 |
| [references/stringers.md](references/stringers.md) | Native / Linen Cobalt 的取、改、弃与证据等级 |
| [references/apple-design-skill.md](references/apple-design-skill.md) | 审查方法、五透镜顺序、数值来源四级标注 |
| [references/swiftui-motion.md](references/swiftui-motion.md) | ShipSwift / Pow / open-swiftui-animations 的分类、参数与取舍 |
| [references/other-design-systems.md](references/other-design-systems.md) | 五家设计系统的间距/栅格/圆角数值与能借/不能借 |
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
