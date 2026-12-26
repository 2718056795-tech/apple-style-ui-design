# 社区研究 · SwiftUI 动效与反馈

先确定用户需要看懂哪一次变化。列表切换需要保留空间关系，拖动需要跟手，订单完成需要清楚的结果。相似的视觉效果在不同任务中的价值可能完全不同。

本笔记整理于 2026-12-26，线索来自 [awe0_io 的组件清单](https://x.com/awe0_io/status/2135306207393132822)。以下记录来自三个社区仓库的说明与示例。平台依据见 Apple [动效](https://developer.apple.com/design/human-interface-guidelines/motion)和[触觉反馈](https://developer.apple.com/design/human-interface-guidelines/playing-haptics)，适配与验收见[窗口适配、手势与反馈](adaptation-interaction.md)。

## 1. ShipSwift · 按组件挑选实现

[signerlabs/ShipSwift](https://github.com/signerlabs/ShipSwift) 同时提供 SwiftUI 组件、组合模块和配套开发说明。评估前先辨认依赖层级。

- **SWAnimation** 涵盖加载微光、扫描、图标反馈、网格渐变、粒子和转场，也有 Canvas 绘制与 Metal 着色器示例。
- **SWChart** 包含折线、面积、柱状、环形、散点、热力图等表达形式。先按比较、趋势或占比选择图形，再考虑数据刷新方式。
- **SWComponent** 提供统计卡、徽章、占位、文本、图片、搜索框、步进器、提醒和加载等视图。可分别评估布局、交互和反馈。
- **SWModule** 将登录、相机、购买、聊天或图像处理等流程组合为多文件模块。不同模块可能引入 Amplify、Cognito、StoreKit 2、Vision、SpriteKit 或第三方服务。
- **SWUtil** 提供日志和扩展等共享能力。示例的类型通常以 `SW` 开头，修饰符常以 `.sw` 开头。检查单个文件时还要追踪它引用的扩展、资源和工具。

**取舍**　资讯流可借鉴与最终内容同尺寸的占位布局。请求很快完成时避免骨架闪烁，失败时替换为可恢复的错误状态。照片编辑器可参考局部扫描反馈，长时间阅读页则要控制持续运动。采用着色器前，比较开启和关闭效果时的滚动流畅度、耗电与低性能设备表现。

仓库介绍了本地开发资料、MCP 集成和按文件复用等路径。仅研究视觉效果时，可先在隔离示例中验证所需视图和最小依赖。用到完整模块时，另外检查权限、网络、后台服务和数据流。原仓库对 iOS 客户端代码与 Pro 资源区分授权，复用前核对目标文件及随附资源的条款。

## 2. Pow · 区分事件反馈和视图转场

[EmergeTools/Pow](https://github.com/EmergeTools/Pow) 支持通过 Swift Package 接入。其接口将「视图仍在，值发生变化」与「视图进入或离开层级」分开处理。

- **Change Effects** 通过 `.changeEffect(_:value:isEnabled:)` 监听值变化。Ping、Jump、Shake、Shine、Spray 等效果可调整形状、强度、方向或时长。选择能准确代表业务事件的触发值，例如一次操作的完成标识。视图刷新和重复回调都需避免重复触发。
- **Transitions** 使用 `AnyTransition` 与 `.movingParts` 系列效果，适合确实发生插入或移除的元素。可比较 Blur、Pop、Flip 等效果对空间关系的影响。普通层级导航优先沿用系统转场。
- **Particle Layer** 可以将粒子放到指定层级绘制，处理列表行或祖先容器裁剪。检查滚动后粒子是否仍跟随原对象，以及是否遮挡邻近内容或按钮。
- **声音与触觉**。从[触觉反馈源码](https://github.com/EmergeTools/Pow/blob/1b4b1dda28c50b95f0872927ee2226fe8b58950e/Sources/Pow/Effects/HapticFeedbackEffect.swift)可见，选择变化、物理碰撞和成功或失败通知分别处理。支持系统 [SensoryFeedback](https://developer.apple.com/documentation/swiftui/sensoryfeedback) 时可先评估原生实现，避免与选择器等已有反馈重复。

**取舍**　收藏状态完成切换后可更新图标并短暂强调。付款场景等待交易结果明确后再提示成功，保留可查阅的结果文字。游戏化学习完成阶段目标时可以有庆祝效果，连续输入和逐帧进度更新宜保持稳定。在设备静音或没有触觉时仍能理解结果。

## 3. open-swiftui-animations · 查找系统实现手法

[amosgyamfi/open-swiftui-animations](https://github.com/amosgyamfi/open-swiftui-animations) 由 Xcode 示例、独立视图、预览和 Gist 组成，适合按技术查找实现。

- **状态编排**。用 `PhaseAnimator` 表达几个有顺序的视觉阶段，用 `KeyframeAnimator` 分别安排属性随时间的变化。导入或上传的业务进度应由实际任务驱动。
- **文字和符号**。数字可直接替换、淡入或使用数字过渡。符号效果适合表达选中、播放或下载状态变化。读数更新很快时检查用户能否看清最终值。
- **图形和手势**。描边相位、路径修剪与局部旋转可表达绘制过程。拖动时位置跟随手指，松手后视任务采用短弹簧吸附、平滑回位或直接定位。
- **材质形变**。可研究 `GlassEffectContainer` 中相关操作的展开与收拢。优先保留操作对象的空间连续性，参考[玻璃与外观](icons-appearance-glass.md)选择适用范围和低版本替代。

**取舍**　作者说明部分示例由生成工具产出且未经充分编辑。按所需效果提取技术思路，检查目标 SDK、生命周期、任务取消和无障碍行为。旧示例与新 API 可能并存，预览动画不能证明在目标设备上可用。

## 4. 选择与验证

1. **先试系统行为**。导航、列表、按钮和选项切换已有系统反馈。需要自定义时，先写清触发条件、结束状态和可中断方式。样式参数按内容密度和操作频率调整。
2. **区分连续变化和离散事件**。跟手操作随输入更新，确定进度随任务更新。短暂强调可绑定到一次明确结果。低频事件可有较明显的反馈，高频编辑尽量少打断视线。
3. **检查取消和重入**。动画未结束时再次点击、滑走、切后台或取消请求。返回后应显示真实状态，避免过期的成功反馈、滞留的加载层或重复音效。
4. **降低运动强度**。开启减弱动态效果后，移除大幅位移、缩放和非必要循环，改用即时更新或短淡入。保留选择、进度与结果信息。检查触觉、声音和视觉反馈能否各自关闭或缺席。
5. **核对引入成本**。记录上游版本、所用文件和许可范围。ShipSwift 的公开客户端代码及 Pow 在查阅时标注 MIT，open-swiftui-animations 主仓库标注 Unlicense。另行托管的 Gist、图片、字体与付费模块逐项核对。引入代码时按对应许可保留声明。

本文只做方案比较，未引入依赖、分发第三方代码或完成真机性能测试。
