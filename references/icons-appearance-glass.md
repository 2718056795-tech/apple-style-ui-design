# 界面图标、App 外观与 Liquid Glass

适用于 iOS 和 iPadOS。界面图标解释对象与操作，主屏幕图标帮助用户认出 App，材质则区分内容与控件。下文将 Apple 的平台建议和可按产品调整的设计选择分开，示例均可替换。

## 1. 在界面中使用 SF Symbols

**平台建议**。优先选用用户熟悉的系统符号。用 SF Symbols App 检查名称、系统版本、可用变体、图层和使用限制。新符号在最低支持版本不可用时，准备含义相同的早期符号或文字标签。

- **先认动作，再选形状**。分享可用 `square.and.arrow.up`，加入阅读列表和加入收藏如果是两种操作，就分别用书签和星形并配文字。对于容易混淆的业务动作，直接显示「提交审核」比单个勾更清楚。
- **粗细与大小分开调**。符号的九档字重匹配邻近文字，三档比例可调节同一字重下的视觉大小。先让 `Label` 继承文字样式，再用 `.imageScale` 做光学调整。比较圆形、细长和实心符号的视觉重量，点击区独立设置。大字号下图标应随文字协调缩放。
- **渲染方式按用途选**。工具栏通常采用单色。需要区分主体和附属图层时用分层色（hierarchical）。需要分别指定各层颜色时用调色板（palette）。天气等具有惯用配色的符号可用多色（multicolor）。逐个检查符号支持哪些图层。
- **让系统选择变体**。系统标签栏可自动请求填充变体，避免在选中与未选中时强制切换线框和填充。自定义选择控件可用勾选、形状和状态文字共同提示。前进、返回优先用系统导航，检查从右向左的界面，保留时钟等有固定方向的图形。
- **动画只解释变化**。例如收藏成功时让书签短暂弹动，播放切到暂停时用替换过渡。长时间同步用稳定的进度指示。开启「减弱动态效果」时可以直接显示最终符号。动画结束后仍能看出结果。
- **辅助功能**。仅显示图标时仍为按钮提供本地化名称。VoiceOver 应读出「添加到收藏」或「从收藏移除」，避免朗读资源文件名。相邻文字已表达相同意思时，隐藏重复的装饰图标，保留控件本身。

依据见 [SF Symbols 指南](https://developer.apple.com/design/human-interface-guidelines/sf-symbols/)、[界面图标](https://developer.apple.com/design/human-interface-guidelines/icons) 和 [SwiftUI 如何自动选择变体](https://developer.apple.com/videos/play/wwdc2021/10349/)。

## 2. 品牌、分类和状态怎样共用颜色

**平台建议**。同一场景中的颜色含义要一致。优先让内容承载品牌色，玻璃控件保留自适应能力。用图形、文字、线型或选中标记补充颜色。

**设计选择**。先明确用户需要分辨什么，再决定色彩数量。

- 阅读 App 可以只强调链接和当前选项，让封面提供丰富色彩。文章正文沿用语义文字色。
- 日历或团队协作 App 可为不同日历、部门或项目使用稳定的分类色。列表、筛选器与图例共用同一映射，给色点配名称。用户自选类别色时，状态仍通过独立图标和文字表达。
- 创作 App 的色板展示作品真实颜色。选中项用可辨认的描边或勾指示，避免因品牌染色而改变样本。商务表单里的错误则指向具体字段，写出原因与修正方法。

验收时切换浅色、深色、增强对比度和「不用颜色区分」，检查分类、选中与异常能否分别辨认。可参考 [Apple 颜色指南](https://developer.apple.com/cn/design/human-interface-guidelines/color) 与 [WWDC26 品牌表达](https://developer.apple.com/videos/play/wwdc2026/251/)。

## 3. 主屏幕图标与启动画面

**平台与工具**。iOS 和 iPadOS 的 App 图标以 1024 × 1024 px 方形布局设计，由系统应用外轮廓。绘制原创标识，避免把 SF Symbols 或与其容易混淆的图形用作 App 图标或商标。缩小到通知和设置列表中的尺寸，检查主体轮廓是否仍清晰。

1. 使用 Icon Composer 时，将背景、主体和必要的前景细节分层。预览高光、折射和阴影，避免在原图中预先画死系统会生成的圆角和光效。
2. 在 Default、Dark、Mono 下调整同一组图层。分别预览默认、深色、浅色透明、深色透明、浅色着色和深色着色。系统可自动生成未单独提供的外观。保持主体位置和剪影一致，单色下用轮廓和明暗区分相邻区域。
3. 将 `.icon` 文件加入 Xcode 的目标并核对 App 图标配置。已有位图流程也可使用资源目录。在最低支持系统和当前系统检查安装结果，覆盖明暗壁纸与小尺寸展示。

**启动衔接**。启动画面尽量贴合第一帧稳定内容。阅读页可先显示与首屏一致的背景，编辑器可先显示画布底色。避免固定文字、伪造数据、广告或额外的品牌停留页。启动画面结束后，真实界面负责加载、恢复上次位置、展示空状态或处理错误。检查深色冷启动是否闪白、横屏启动是否跳位、从深层链接进入时是否先闪过无关首页。

依据见 [App 图标](https://developer.apple.com/design/human-interface-guidelines/app-icons/)、[Icon Composer](https://developer.apple.com/icon-composer/)、[Xcode 集成](https://developer.apple.com/documentation/xcode/creating-your-app-icon-using-icon-composer) 和 [启动指南](https://developer.apple.com/design/human-interface-guidelines/launching)。

## 4. Liquid Glass 的位置、融合与滚动

**平台建议**。先采用系统导航栏、标签栏、工具栏和菜单的默认材质。保持正文、列表、表格、画布等内容可读。开关或滑块交互时出现的系统玻璃效果可保留。对自定义悬浮控件，按以下次序判断。

- **选择材质**。通常用 `regular`。仅在照片或视频等丰富媒体上方、局部调暗不会损害内容、且前景明亮清晰时考虑 `clear`。需要准确判断照片亮度的编辑区域应尽量避开调暗层。
- **安排滚动边缘**。先看系统自动效果。自定义底部操作区可用 `safeAreaBar(edge: .bottom)`。在密集表格上比较 `.soft` 与 `.hard` 的边界清晰度。确保最后一行能滚到操作区上方，浮动栏不会截获内容区域的手势。
- **分组与融合**。为相邻的自定义玻璃元素使用 `GlassEffectContainer`。容器间距决定靠近时何时融合，过大会使静止的独立按钮也连在一起。希望对齐工具共用一块底面时，可在相同命名空间中使用同一个 `glassEffectUnion` 标识。各项操作仍须独立命中和朗读。
- **展开与收起**。可为绘图工具的展开项指定同一命名空间内各自稳定的 `glassEffectID`，让系统在状态切换时协调形变。先设置内容尺寸与内边距，再应用玻璃效果。已使用玻璃按钮样式的控件避免再次叠加玻璃。快速反复开合后检查操作目标与视觉位置是否一致。

依据见 [材质](https://developer.apple.com/design/human-interface-guidelines/materials)、[WWDC25 透明材质的条件](https://developer.apple.com/cn/videos/play/wwdc2025/219/?time=360)、[SwiftUI 自定义玻璃](https://developer.apple.com/documentation/SwiftUI/Applying-Liquid-Glass-to-custom-views) 和 [滚动边缘 API](https://developer.apple.com/documentation/swiftui/scroll-views)。

## 5. 跨版本验收

以下是工程测试建议。按应用支持的系统范围执行，记录设备、系统、外观和未测项。

- **iOS 27**。在「设置 → 外观 → Liquid Glass」中分别检查滑块两端和中间位置。先关闭「降低透明度」和「增强对比度」才能调整滑块，完成后单独开启各项辅助设置复测，再恢复原设置。让亮图、暗图和密集文字依次滚过控件下方，检查标题、选中态和图标。见 [iPhone 使用手册](https://support.apple.com/zh-cn/guide/iphone/iphd6804774e/27/ios/27) 与 [WWDC26 平台更新](https://developer.apple.com/videos/play/wwdc2026/102/)。
- **iOS / iPadOS 26**。使用支持相应 API 的 SDK，确认系统栏没有重复底板，分别测试系统提供的玻璃外观选项。在 iPad 分屏、窄窗与宽窗之间切换，检查控件分组与滚动安全区。
- **较早版本**。用 `if #available(iOS 26, *)` 隔离新增玻璃 API。回退到平台原生栏和可用的普通按钮样式，必要时用安全区留出操作空间。逐项核对入口、返回路径、键盘焦点与朗读顺序。

### 社区实现参考

[pchelnikov/Liquid-Glass-Examples](https://github.com/pchelnikov/Liquid-Glass-Examples) 提供可独立对照的场景。以下链接固定到查阅的版本。

- [Unions](https://github.com/pchelnikov/Liquid-Glass-Examples/blob/07ef7a2ca5e1d361a41dc14a076f9f8a2b6ec0bc/LiquidGlassGallery/Examples/UnionsExample.swift) 与 [Morphing](https://github.com/pchelnikov/Liquid-Glass-Examples/blob/07ef7a2ca5e1d361a41dc14a076f9f8a2b6ec0bc/LiquidGlassGallery/Examples/MorphingExample.swift) 可对比固定分组与动态增减。示例中的图像仅演示材质，产品中要用真实按钮承接操作。
- [ScrollEdgeDock](https://github.com/pchelnikov/Liquid-Glass-Examples/blob/07ef7a2ca5e1d361a41dc14a076f9f8a2b6ec0bc/LiquidGlassGallery/Examples/ScrollEdgeDockExample.swift) 用同一份列表对照两种边缘效果。[Contrast](https://github.com/pchelnikov/Liquid-Glass-Examples/blob/07ef7a2ca5e1d361a41dc14a076f9f8a2b6ec0bc/LiquidGlassGallery/Examples/ContrastExample.swift) 演示不同背景的影响。可复用其对照方法，遮罩强度和前景色仍需在实际内容上检查。
