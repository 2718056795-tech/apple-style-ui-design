# 按钮、状态与配色

选按钮时先写出**对象、动作和后果**。然后决定它在这一组操作中有多重要，最后才选择颜色。下面用照片导出说明。对话、购物、创作或企业应用都可以沿用这套判断。

<a name="从一次测速看按钮层级"></a>

## 一个动作的四个时刻

![照片导出示意，左右分别为浅色与深色。从上到下依次为选择、导出中、空间不足和成功。深色版使用亮底深字。](button-states.svg)

每行是一段独立状态。图为自绘的实色示意，尺寸、颜色和进度均用于演示。使用系统按钮时保留系统对前景、按压与材质的处理。

1. **可执行**　已选 12 张，突出「导出照片」。同组的「取消」用普通样式，保持同一控件高度。尚未选择时可以禁用导出，并在附近说明「请至少选择一张照片」。
2. **进行中**　立刻反馈按压，随后显示真实进度，阻止重复启动。确实能停止时保留「停止」。应明确已生成的文件是保留还是清理。无法中断时避免显示无效的取消键。
3. **失败**　说明「空间不足，还差 80 MB」，提供「更改位置」和「重试」。只有在能算出差额时才写具体数量。若已有部分文件成功，显示成功与失败各多少，优先只重试失败项。
4. **完成**　显示实际完成数量并提供「查看照片」。执行结果应能从内容或记录再次找到。若用户此时已离开页面，避免强行拉回。

## 先辨认控件，再定外观

- **执行一次动作**　例如「保存草稿」「发送邀请」。使用按钮。主要操作可选系统突出样式，如 SwiftUI 的 `.borderedProminent`。普通操作用系统默认、`.bordered` 或上下文清楚的文字按钮。Apple 建议一个视图内的突出按钮控制在一到两个。阅读页可以没有突出按钮。
- **取消、关闭、返回**　取消放弃本次未提交的操作，关闭离开面板，返回回到上一层。自动保存的内容不宜配一个暗示回滚的「取消」。明确取消语义时用 `.cancel`。存在未保存更改时提供保留或舍弃选项。
- **破坏性动作**　使用 `.destructive` 和准确动词，如「永久删除 8 项」。让系统处理警示色和位置。频繁且可恢复的操作可提供撤销。不可恢复且影响较大时，确认范围并保留取消路径。避免用默认回车键触发不可逆操作。
- **去某处**　App 内逐层浏览用导航行或 `NavigationLink`，网页地址用链接。正文中的链接应有可辨别的视觉线索，如下划线。让用户能预判去向。
- **改变选择**　二元设置用开关，互斥选项用选择器，多选用勾选。收藏等可以切换的动作要说清「当前已收藏」及「再次点击会移除」。只读状态标签尽量不要长得像可点按钮。
- **工具栏与媒体上的按钮**　常用符号可搭配简洁文字或可访问名称。系统工具栏已有分组和材质，避免再次添加底板。单独悬浮在内容上方时再选普通或突出玻璃样式，见[图标与玻璃专题](icons-appearance-glass.md)。

同组操作优先通过样式表达主次，避免一个巨大按钮挤掉附属操作。短选项可以等宽，长短差异明显时按内容分配空间。大字号下整组纵排，显示完整动作。iOS 与 iPadOS 按钮通常给至少 **44 × 44 pt 的实际命中区**。小图标可以有更大的透明点击区，检查相邻区域是否重叠。

## 逐项画出交互状态

- **正常与按下**　系统按钮已有反馈。自定义按钮需在触碰时立即显示变化，手指移出取消后恢复。待确认的写入放在激活动作中，避免手指刚碰到就提交。
- **焦点与悬停**　键盘焦点清晰可见。移动焦点不改变已选值。指针提示可以补充快捷键，触摸和朗读也能找到命令。
- **选中与禁用**　勾、轮廓或明确文字表示选中，同步辅助功能状态。暂不可用时说明如何具备条件。若用户需要点击才能知道原因，保留解释入口。禁用视觉按系统处理，不靠整页降低透明度。
- **执行中**　固定按钮所在位置，必要时换为状态文字和进度。只锁定会造成冲突的操作。并发入口、键盘快捷键和菜单共享同一提交状态。
- **结果未知**　订单等写入超时先查状态。区分「尚未收到结果」「明确失败」「部分完成」，避免在结果未知时鼓励重复付款。保存成功再更新成功提示或关闭编辑页。

## 从系统语义色开始

下面列出 iOS 与 iPadOS 的对应关系。实现可以使用 SwiftUI、UIKit 或等效的平台接口。

- **主要文字、次要文字**　SwiftUI 使用 `.foregroundStyle(.primary)`、`.foregroundStyle(.secondary)`。UIKit 对应 `label`、`secondaryLabel` 等。关键说明、价格和错误原因都要可读。弱化文字前检查实际底色。
- **页面、分组与分隔线**　普通页面选 `systemBackground` 系列。系统分组列表优先保持默认。自绘分组可用 `systemGroupedBackground` 配 `secondarySystemGroupedBackground`，分隔线用 `separator`。小控件填充可考虑 `systemFill` 系列。半透明分隔线与实色边框作用不同。
- **强调、链接与选中**　原生控件优先继承系统 tint，链接保留系统链接语义。文字为主的界面可用品牌色强调交互。照片、海报或图表占据大面积时，先试单色工具栏，再决定是否需要染色。选中同时保留勾、底形或文字。
- **主按钮底与按钮文字**　把 `action.fill` 和 `action.onFill` 作为一对定义。链接色 `link.text` 单独定义。三者可以因外观而变化。浅色下适合作文字的品牌色，换到深色后可能适合深字亮底。
- **状态、分类、作品**　警告给出后果，错误给出修正办法，成功保留结果。颜色与符号或文字共同表达。日历、图表可以有多个稳定分类色，另配名称、线型或纹理。保留照片和色样的原始色彩。避免品牌染色覆盖警示和分类含义。

## 用实际底色核对对比度

本指南用 **4.5∶1** 作为正文及可用按钮文字的工程检查目标。更小的自定义文字可争取 7∶1。Apple 针对不同字重和字号的建议见[无障碍笔记](apple-hig.md)。Web 有独立的[文字](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum)与[非文字对比度](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast)适用范围。可将识别关键自绘控件和状态所需的图形与相邻色达到 3∶1 作为额外检查目标。

**图中按钮的计算示例**　均为不透明 sRGB 组合，数字按前景与底色计算，显示两位小数。用未舍入结果判定。

- 浅色实心按钮，`#FFFFFF` 配 `#0057B8` 得 **6.87∶1**。
- 深色实心按钮，亮蓝 `#68B2FF` 上若仍用 `#FFFFFF`，只有 **2.23∶1**。改为 `#0B1930` 得 **7.86∶1**。
- 同一亮蓝 `#68B2FF` 用作深色页面 `#16181D` 上的文字，得到 **7.95∶1**。这解释了为什么可以保留蓝色，并单独调整按钮文字。
- 若做自定义增强对比度变体，可试白字配 `#003C82`（**10.67∶1**），深字 `#081120` 配 `#ABD7FF`（**12.50∶1**）。这是演算示例，系统色随环境自适应。

**复算方法**　把每个 8 位通道除以 255 得到 `c`。当 `c ≤ 0.04045` 时取 `c / 12.92`，其余取 `((c + 0.055) / 1.055) ^ 2.4`。用线性化的通道算 `L = 0.2126R + 0.7152G + 0.0722B`。对比度等于 `(较亮 L + 0.05) / (较暗 L + 0.05)`。

**实际验收**　透明色、宽色域素材和玻璃不能直接套用上述十六进制结果。先确定色彩空间及合成后的前景与背景。对照片、滚动内容和系统染色，检查多个最不利画面。分别看浅色、深色、两者的增强对比度变体、降低透明度和不用颜色区分。用 VoiceOver 检查名称、选中、禁用和执行结果。

## 依据与取舍

- Apple 的[按钮](https://developer.apple.com/design/human-interface-guidelines/buttons)、[颜色](https://developer.apple.com/cn/design/human-interface-guidelines/color)、[材质](https://developer.apple.com/cn/design/human-interface-guidelines/materials)、[无障碍](https://developer.apple.com/cn/design/human-interface-guidelines/accessibility)与[提醒](https://developer.apple.com/design/human-interface-guidelines/alerts)说明交互和视觉原则。[分组背景](https://developer.apple.com/documentation/UIKit/UIColor/systemGroupedBackground)和[控件填充](https://developer.apple.com/documentation/uikit/uicolor/systemfill)可查对应语义。
- **[Fanch-hui/Apple-design](https://github.com/Fanch-hui/Apple-design)**。参考[按钮层级与状态](https://github.com/Fanch-hui/Apple-design/blob/main/ios-design/references/navigation-components.md)、[颜色与材质](https://github.com/Fanch-hui/Apple-design/blob/main/ios-design/references/materials-motion.md)和[自定义组件](https://github.com/Fanch-hui/Apple-design/blob/main/ios-design/references/custom-components.md)。借鉴其状态分类。示例里的高度与圆角可根据窗口、字体和相邻控件调整。
- **[rhast2ax/apple-hig-26](https://github.com/rhast2ax/apple-hig-26)**。用社区整理的[按钮示意图](https://github.com/rhast2ax/apple-hig-26/blob/main/components/menus-and-actions/buttons.md)、[浅深色板](https://github.com/rhast2ax/apple-hig-26/blob/main/foundations/color.md)和[材质对照](https://github.com/rhast2ax/apple-hig-26/blob/main/foundations/materials.md)查找示例。版本差异以 Apple 当前文档为准。
- **[LiquidGlass-SwiftUI-Showcase](https://github.com/sk1gl4a/LiquidGlass-SwiftUI-Showcase)**。对照[玻璃按钮示例](https://github.com/sk1gl4a/LiquidGlass-SwiftUI-Showcase/blob/main/LiquidGlassShowcase/GlassButtonStylesView.swift)区分普通、突出和染色效果。实际页面按任务选用一种主样式，示例工程无需作为依赖引入。
