# 窗口适配、手势与反馈

用户可以在编辑途中旋转设备、调整窗口、放大文字或改用键盘。界面变化后，应当还能看见正在处理的对象、找到下一步，并保留已经完成的工作。文中的「平台」归纳 Apple 的建议，「实现」与「验收」给出可按产品取舍的做法。

## 1. 按可用空间调整布局

**平台**　尊重安全区、系统边距和阅读顺序。布局需要适应方向、窗口大小和文字尺寸的变化。参见 [布局](https://developer.apple.com/design/human-interface-guidelines/layout)、[窗口](https://developer.apple.com/design/human-interface-guidelines/windows)与[多任务](https://developer.apple.com/design/human-interface-guidelines/multitasking/)。

**实现**

- **小屏或窄窗口**。先让正文换行，再把行尾说明、价格或操作移到下一行。结算页的总额与「提交订单」都要保留。空间不足时让页面滚动，检查最后一项能否滚出底部操作条。
- **横屏与键盘**。横屏可能宽而矮。阅读页限制正文行宽，编辑页收紧非必要留白，让当前输入项、错误提示和完成入口在键盘出现后仍可到达。背景可以延伸到安全区外，常用控件留在可操作区域。
- **iPad 与多窗口**。邮件列表和正文在宽窗口并列，收窄时折叠为逐级导航。恢复宽度后仍选中原邮件。支持多窗口时，每个窗口独立保存筛选条件、选中项和浏览位置。可用 [SceneStorage](https://developer.apple.com/documentation/swiftui/scenestorage) 恢复轻量的界面状态，重要草稿另行持久化。两个窗口编辑同一内容时应处理版本冲突。
- **切换时机**。根据当前容器能否完整展示内容决定列数。可用 [ViewThatFits](https://developer.apple.com/documentation/swiftui/viewthatfits) 依次尝试横排和纵排，最后一个方案仍需允许换行或滚动。同一组输入控件改变排列方向时，可用 [AnyLayout](https://developer.apple.com/documentation/swiftui/anylayout) 保留子视图状态。

## 2. 文字、阅读顺序与 VoiceOver

**平台**　参见[字体排印](https://developer.apple.com/design/human-interface-guidelines/typography)、[从右到左的布局](https://developer.apple.com/design/human-interface-guidelines/right-to-left)与 [VoiceOver 评估标准](https://developer.apple.com/help/app-store-connect/manage-app-accessibility/voiceover-evaluation-criteria/)。

**实现**

- 用系统文本样式支持 Dynamic Type。自定义大数字可用 `@ScaledMetric` 跟随相近字阶缩放。把行高当作起始值，字号增大时让行变高、网格减列、按钮纵排。价格与币种作为一组保留，必要时另起一行。
- 对齐与边距采用 `leading`、`trailing`。返回、前进等有阅读方向的符号交给系统适配。品牌标志、照片和有实际空间含义的箭头保持原意。用阿拉伯语或希伯来语检查日期、金额、标点和混排文件名。
- 将名称、读数与单位合并为有意义的朗读项。例如播放进度可以读作「已播放 5 分钟，共 20 分钟」。保留可独立操作的暂停与快进按钮。装饰图标不重复朗读。下载结束或失败可提示一次，避免进度每次变化都打断朗读。
- 页面切换后验证焦点落在相关位置。关闭编辑面板后回到原入口。删除列表项后移向相邻项或空状态操作。图表应提供概览和读取具体数值的途径。

## 3. 每个手势都有能找到的入口

**平台**　沿用[常用手势](https://developer.apple.com/design/human-interface-guidelines/gestures)，为[拖放](https://developer.apple.com/design/human-interface-guidelines/drag-and-drop)提供替代操作，并区分[键盘焦点和选中状态](https://developer.apple.com/design/human-interface-guidelines/focus-and-selection/)。

**实现**

- **返回与侧滑**。保留系统返回按钮和边缘返回手势。图片轮播、横向时间轴只在自身区域处理拖动。邮件侧滑归档也能从「选择」或「更多」执行，两条路径共享撤销逻辑。
- **长按与拖放**。长按图片可显示菜单，「分享」仍能通过可见按钮访问。重排播放队列时标明插入位置，取消拖动就恢复原顺序。另提供「上移」「下移」按钮及对应的辅助功能操作，首尾项隐藏或禁用无效方向。
- **缩放、指针与键盘**。画布支持双指缩放时，也提供缩放按钮和「适合窗口」。悬停可提示快捷键，触屏下仍能找到同一命令。键盘焦点应清晰可见，移动焦点不会自动提交、删除或丢弃编辑。

## 4. 让动效和触觉对应同一个事件

**平台**　参考[动效](https://developer.apple.com/design/human-interface-guidelines/motion)、[触觉反馈](https://developer.apple.com/design/human-interface-guidelines/playing-haptics)及[无障碍设置](https://developer.apple.com/design/human-interface-guidelines/accessibility)。系统组件可能自带反馈，先检查实际表现。

**实现**

- **位置与层级**。页面进出优先系统转场。拖动时让对象跟手，松手吸附可用短弹簧。取消时平顺回到原位，用户再次触摸时能打断动画。
- **进度与结果**。导出进度跟随真实完成量。剩余时间未知时用不确定进度指示。数值更新可直接替换或短暂过渡，保存完成后留下可见状态。不要用弹性回跳暗示进度倒退。
- **触觉选择**。自定义刻度跨过有效选项时可给选择反馈，图形吸附到对齐线时可给轻触感。提交确实成功后才发成功反馈。警告与失败配合文字和恢复入口。系统选择器已有反馈时不再叠加。无触觉设备、关闭触觉或静音时仍能理解结果。
- **减弱动态效果**。读取 [accessibilityReduceMotion](https://developer.apple.com/documentation/swiftui/environmentvalues/accessibilityreducemotion)，停用大幅缩放、视差、循环装饰和数字滚动，改为即时更新或短淡入。保留拖动位置、选中标记和进度。运行中改变设置也要生效。

## 5. 验收步骤

以下为建议的回归检查。按支持范围记录设备、系统版本、设置和观察结果，未运行的项目单列。

1. 编辑一段长文本，打开键盘，旋转手机并切换到最大辅助字号。检查光标、草稿、错误提示和提交按钮。
2. 在 iPad 连续缩放窗口，再恢复全屏。若支持多窗口，同时打开两份内容，验证选择互不干扰，窄宽切换不丢位置。
3. 换用从右到左的语言，打开 VoiceOver。完成一次浏览、选择、提交和返回，检查顺序、名称、数值、单位及焦点。
4. 不使用侧滑、长按、拖动或悬停，完成归档、排序和撤销。接入键盘后再走一次主要流程。
5. 在支持触觉的真机上对比正常、减弱动态效果和关闭触觉的表现。触发成功、失败、中途取消和快速重复操作，核对结果无遗漏、反馈不重复。

## 社区实现与取舍

- CVS Health 的 [DynamicTypeView](https://github.com/cvs-health/ios-swiftui-accessibility-techniques/blob/8cedec66d4591d4add1f769b143bdbb2018399b0/iOSswiftUIa11yTechniques/iOSswiftUIa11yTechniques/DynamicTypeView.swift) 示范横纵布局切换。可借用保留状态的思路，切换阈值按实际内容和可用宽度决定。[SwipeActionsView](https://github.com/cvs-health/ios-swiftui-accessibility-techniques/blob/8cedec66d4591d4add1f769b143bdbb2018399b0/iOSswiftUIa11yTechniques/iOSswiftUIa11yTechniques/SwipeActionsView.swift) 和 [DragDropView](https://github.com/cvs-health/ios-swiftui-accessibility-techniques/blob/8cedec66d4591d4add1f769b143bdbb2018399b0/iOSswiftUIa11yTechniques/iOSswiftUIa11yTechniques/DragDropView.swift) 展示单击替代路径和辅助操作，可作为手势验收用例。
- Pow 的 [HapticFeedbackEffect](https://github.com/EmergeTools/Pow/blob/1b4b1dda28c50b95f0872927ee2226fe8b58950e/Sources/Pow/Effects/HapticFeedbackEffect.swift) 区分选择、冲击和通知反馈。借鉴其事件分类，目标平台支持时优先用系统 [SensoryFeedback](https://developer.apple.com/documentation/swiftui/sensoryfeedback)，无需为此引入第三方库。
