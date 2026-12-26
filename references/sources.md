# 参考分支索引

本仓库的规范不是贴链接拼出来的：每个来源都逐个打开阅读、提炼成规则后，再汇总进根目录的 [DESIGN.md](../DESIGN.md)（溯源表见其附录 A）。本目录下每个文件是一个参考分支，原始链接只作溯源。

| 参考分支 | 来源 | 提炼了什么 | 在汇总规范中的角色 |
| --- | --- | --- | --- |
| [apple-hig.md](apple-hig.md) | Apple Human Interface Guidelines 12 页 | 字阶行高、对比度、点击区、材质、底栏、列表、图表、动效、无障碍、按钮、Sheet、深色模式的规则与实测数值 | 平台规则，最高优先级 |
| [button-color.md](button-color.md) | Apple HIG、Apple-design、apple-hig-26、LiquidGlass-SwiftUI-Showcase | 操作层级与反馈、实色对比度、分组背景与悬浮控件的用色 | 对照第 2、3、8 节，区分平台建议与项目取值 |
| [stringers.md](stringers.md) | Stringers 风格库 Native / Linen Cobalt | 版式骨架、底色与钴蓝强调色的取/改/弃，证据等级标注 | 风格方向 |
| [apple-design-skill.md](apple-design-skill.md) | dickwu/apple-design-skill | 审查流程、五透镜顺序、报告格式、数值来源四级标注、令牌数值 | 审查方法 |
| [swiftui-motion.md](swiftui-motion.md) | ShipSwift / Pow / open-swiftui-animations | 组件分类、API 形态、动画参数、许可证与取舍 | 动效实现参考 |
| [other-design-systems.md](other-design-systems.md) | Material 3 / Fluent 2 / Carbon / Atlassian / Ant Design | 间距刻度、栅格、圆角、字阶的数值与能借/不能借判断 | 只借通用观念 |

## 原始链接（溯源用）

- Apple HIG：<https://developer.apple.com/design/human-interface-guidelines/>
- 按钮与颜色专题参考 [Fanch-hui/Apple-design](https://github.com/Fanch-hui/Apple-design)、[rhast2ax/apple-hig-26](https://github.com/rhast2ax/apple-hig-26)、[sk1gl4a/LiquidGlass-SwiftUI-Showcase](https://github.com/sk1gl4a/LiquidGlass-SwiftUI-Showcase)。[专题末尾](button-color.md#依据与取舍)列出具体文件与选用理由。
- Stringers 风格库：<https://stringers.io/styles/>（Native：<https://stringers.io/styles/?s=native>，Linen Cobalt：<https://stringers.io/styles/?s=linen-cobalt>）
- apple-design-skill：<https://github.com/dickwu/apple-design-skill>
- ShipSwift：<https://github.com/signerlabs/ShipSwift>；Pow：<https://github.com/EmergeTools/Pow>；open-swiftui-animations：<https://github.com/amosgyamfi/open-swiftui-animations>
- Material 3：<https://m3.material.io/>；Fluent 2：<https://fluent2.microsoft.design/>；Carbon：<https://carbondesignsystem.com/>；Atlassian：<https://atlassian.design/>；Ant Design：<https://ant.design/>
- 线索帖子：[@awe0_io 的 6 个 UI/动画库](https://x.com/awe0_io/status/2135306207393132822)、[@iskunzhenbai 的 6 家设计规范](https://x.com/iskunzhenbai/status/2135316918789902608)

## 提炼纪律

- 逐个打开原始页面阅读后用自己的话归纳，只保留规则、数值与判断；不复制 HIG 原文、Stringers 样张与规范文本、第三方组件代码。
- 页面上没有的数值标注「页面未给出」；样张看出的版式标注「视觉观察，非官方数值」；工程定版数值标注「工程取值」，不冒充官方规格。
- 版权归各自作者：Apple HIG 原文归 Apple Inc.，Stringers 风格与样张归其作者，三个动效库与 apple-design-skill 的代码许可见各分支文件。
