# Apple 风格 App 通用设计指南

从具体任务出发，设计清晰、易用、符合平台习惯的界面。以 iOS 与 iPadOS 为主，适用于阅读、社交、影音、购物、创作、数据分析、办公和设置等场景。可用于设计稿、SwiftUI、UIKit 及跨框架产品评审。

**[阅读完整指南](DESIGN.md)**　·　[按钮和颜色怎么选](references/button-color.md)　·　[逐项验收](references/review.md)　·　[参考来源](references/sources.md)

## 先看一个例子

同一个「导出照片」，开始时突出操作，执行时显示进度，失败时帮助恢复，成功后让人找到结果。深色方案把按钮文字改成深色，以适应更亮的填充色。

![照片导出的四个状态。左侧为浅色，右侧为深色。两种外观都保留停止、重试和查看结果的入口。](references/button-states.svg)

这是配色与状态示意，图中的蓝色、形状和尺寸均可替换。[查看对比度计算、系统颜色映射和按钮角色](references/button-color.md)。

## 按设计问题查找

- **如何组织首屏和信息层次？**　[通用指南](DESIGN.md)讲任务、字体、间距、形状、品牌与不同 App 的版式选择。
- **主按钮、链接、错误和选中怎么配色？**　[按钮与配色](references/button-color.md)讲状态、系统语义色与对比度。[语义角色清单](semantic-roles.json)可用于对齐设计与工程命名。
- **什么时候用导航、Sheet 或弹窗？**　[导航与控件](references/controls-navigation.md)涵盖标签、标题、返回、工具栏、菜单、输入、搜索、开关、选择器、滑杆、权限及异常恢复。
- **如何处理 SF Symbols、App 图标与液态玻璃？**　[图标与外观](references/icons-appearance-glass.md)讲图标变体与启动、玻璃分组、形变、滚动边缘和系统版本差异。
- **怎么适应小屏、横屏、iPad 和大字号？**　[适配与交互](references/adaptation-interaction.md)涵盖窗口、VoiceOver、键盘、手势替代、动效与触觉。
- **怎样判断界面是否好用？**　[验收清单](references/review.md)提供可复现步骤、影响分级和评审示例。给 AI 设计或审查时使用[工作流程](SKILL.md)。

## 依据和案例

- [Apple HIG 的 12 个主题](references/apple-hig.md)逐项链接到官方页面。平台建议、可选参数、色彩计算和社区观察分别说明。
- [十个 GitHub 项目的设计方法](references/community-practice.md)从参考图、品牌、构图到操作反馈，逐项说明适合原生 App 的做法与限制。
- [全部研究笔记](references/sources.md)还包括原生组件示例、无障碍实现、动效库和五家设计系统的对比。

## 旧版材料

[旧版设计说明](https://github.com/2718056795-tech/apple-style-ui-design/blob/0b0f5e4e031be4b893aa3123576b14cf0cda1c60/DESIGN.md)、[主题参数](tokens.json)和[早期示例](examples/)保留供对照。旧资料中的章节号及特定业务约束对应旧版说明。新设计从通用指南开始，无需导入旧主题。

## 声明

本仓库是独立整理的中文设计指南，与 Apple Inc. 无隶属或背书关系。Apple 官方资料与第三方作品归各自权利人。文中以原创归纳和链接为主。使用第三方代码或素材前请查阅相应许可。本仓库尚未提供开源许可。
