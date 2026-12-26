# iOS 与 iPadOS 导航、表单与异常处理

先按用户意图选控件。浏览内容要能逐层返回，设置筛选条件要能回到当前列表，永久删除要让人知道会失去什么。下文以 [HIG] 标记平台建议，以 [工程] 标记可按产品调整的实现方案。按钮用色与操作反馈见[按钮与配色](button-color.md)。

## 1. 导航与标题

- **切换区域 [HIG]**。阅读应用可用系统 `TabView` 切换「书架」「发现」「收藏」等顶层区域，各自保留浏览位置。内容暂时为空时保留标签和说明。将「导入」「分享」放到对应页面，不占用导航标签。给标签提供简短名称和 SF Symbol，由系统处理选中外观。
- **逐层浏览 [工程]**。从书架进入书籍，再进入章节，可用 `NavigationStack` 和 `NavigationLink`。让系统管理返回键与侧滑返回。对于需要恢复的页面，按对象标识保存路径，目标已被删除时回到仍存在的最近一层。宽屏可用 `NavigationSplitView` 同时展示目录与详情，收窄后保留当前选择。
- **标题和工具栏 [工程]**。根列表可用大标题，详情、短表单或纵向空间紧张时可用行内标题。标题描述当前位置，如「订单详情」。工具栏放高频操作，相关命令相邻，低频项进入「更多」菜单。保留系统安全区与背景，避免手工覆盖返回入口或重复绘制同名标题。

## 2. 临时任务、菜单与删除

- **Sheet [HIG]**。适合筛选商品、添加收件人等完成后返回原处的短任务。内容半屏就能操作时，可提供中等和完整两档高度及抓手。需要大量输入时优先全高。复杂的多步创作可走导航页或独立全屏流程，避免层层弹出 Sheet。
- **[Popover](https://developer.apple.com/design/human-interface-guidelines/popovers) [HIG + 工程]**。iPad 宽窗口里，调整画笔等临时操作可从工具栏按钮旁展开，指向触发控件并避开正在编辑的区域。窗口变窄时让系统适配呈现方式，保留已选参数。
- **退出编辑 [工程]**。先编辑草稿，保存成功再更新原页面。取消或下滑退出时，未修改可直接关闭。有未保存修改时给出「舍弃更改」「继续编辑」，支持保留草稿时再提供「存为草稿」。保存失败保留已填内容。
- **菜单、操作选择与提醒 [HIG]**。`Menu` 收纳排序、重命名等当前上下文的命令。用户已发起操作、下一步有多种处理方式时用 `confirmationDialog`。只有需要立即注意和决策时用 `Alert`，如覆盖无法恢复的同名文件。长按菜单里的必要操作也要能从可见入口找到。
- **按恢复成本处理删除 [HIG + 工程]**。经常执行且能恢复的「移到最近删除」可直接完成，并提供真实可用的撤销或恢复路径。永久清空前写清范围和数量，例如「永久删除选中的 8 个文件？此操作无法撤销。」用 `.destructive` 标识删除，提供取消。滑动、菜单和批量删除走同一套判断，避免一次操作弹两次确认。

## 3. 表单、焦点与搜索

- **输入 [HIG]**。短文本用 `TextField`，长备注用 `TextEditor`，密码用 `SecureField`。名称、金额和单位应在输入后仍然可见，占位文字只作示例。优先使用合理默认值，避免重复索取已知信息。
- **键盘与校验 [工程]**。按字段选择键盘，金额按当前地区解析小数分隔符。使用 `@FocusState` 和 `.submitLabel(.next)` 组织前进顺序，数字键盘没有返回键时另给「完成」入口。键盘出现后确保当前输入、错误提示和提交入口可达。兼顾粘贴、中文输入法组词及外接键盘。暂未完成输入时避免过早报错。
- **提交 [工程]**。离开字段或点击保存时说明具体问题，如「金额必须大于 0」。将焦点移到首个错误项，保留其他字段。错误说明与字段关联，确保 VoiceOver 能读到。提交中阻止重复写入，返回失败时恢复提交能力。
- **搜索 [HIG + 工程]**。优先用 `.searchable`，提示范围如「搜索书架」。本地结果随输入更新。远程请求可短暂等待输入停顿，取消过期任务，只采纳最新查询的返回值。清空关键字恢复原列表并保留明确选中的筛选条件。「没有匹配项」提供清除筛选或修改关键词的路径。

## 4. 控件选择

按数据类型和选择方式选控件 [工程]。使用系统控件的标签、值和选中语义，避免靠颜色区分选项。

- **开关**。用 `Toggle` 表达「开播提醒」等二元设置。开启所需权限未获准时，不显示已生效，说明原因与处理方法。
- **选择器**。少量、互斥且文字放得下的选项，如「周 / 月 / 年」，可用分段样式的 `Picker`。大字号下挤压时换成菜单或列表。大量选项可进入带搜索的选择页，多选用带勾选的列表。
- **日期和时间**。用 `DatePicker` 选择送达日期或会议时刻，按需求限制范围并遵循地区格式。跨时区的会议应明确时间所对应的时区。
- **滑杆与步进器**。用 `Slider` 粗调图层不透明度，显示当前百分比并即时预览。要求精确值时补数字输入或 `Stepper`。各入口共用范围和步长，达到边界时避免继续增减。

## 5. 空白、等待和异常

每个状态都说明用户还能做什么 [工程]。只影响一个区块的错误就在该区块处理。

- **首次为空**。用 `ContentUnavailableView` 或等效布局说明「书架还是空的」，提供「浏览书库」。搜索无结果、数据暂不可用和首次为空分别处理。
- **正在加载**。已知总量时显示真实进度，未知时用活动指示器和任务说明。刷新已有数据时尽量保留旧内容。允许中止的长任务给出取消入口。
- **权限不足**。在用户主动使用功能时再请求权限，并解释用途。拒绝后保留其他功能。能通过系统设置恢复时提供「打开设置」，返回后重查授权。设备策略限制时说明限制，避免反复弹出请求。
- **断网或超时**。有缓存时标明更新时间，无可用数据时说明原因。保留用户输入，提供「重试」。提交订单超时且结果未知时先核对是否已完成，再允许重试，以免重复下单。

## 6. 验收路径

- [ ] 从目录进入子目录，切换标签再回来，当前路径和选择保持一致。返回上级后原列表位置合理。
- [ ] 用大字号、中文输入法和数字键盘编辑报销单，故意填错金额。确认焦点、错误及已填内容正确，再分别测试保存失败和取消退出。
- [ ] 先搜索 A 再搜索 B，让 A 更晚返回。只显示 B 的结果。清空时旧数据不再回填。
- [ ] 通过滑动和菜单删除同一类文件。普通删除可恢复，永久删除明确范围且可取消。
- [ ] 分别测试权限拒绝、授权后返回、首次无数据、断网与恢复，确认每条路径都能继续或安全退出。

## 7. 来源与取舍

- Apple 对[标签栏](https://developer.apple.com/design/human-interface-guidelines/tab-bars)、[工具栏](https://developer.apple.com/design/human-interface-guidelines/toolbars)、[菜单](https://developer.apple.com/design/human-interface-guidelines/menus)、[Sheet](https://developer.apple.com/design/human-interface-guidelines/sheets)、[操作选择](https://developer.apple.com/design/human-interface-guidelines/action-sheets/)和[提醒](https://developer.apple.com/design/human-interface-guidelines/alerts)的用途区分，以及 [NavigationStack](https://developer.apple.com/documentation/swiftui/navigationstack) 的系统导航行为。
- Apple 的[文本框](https://developer.apple.com/design/human-interface-guidelines/text-fields)、[搜索框](https://developer.apple.com/design/human-interface-guidelines/search-fields)、[开关](https://developer.apple.com/design/human-interface-guidelines/toggles)、[选择器](https://developer.apple.com/design/human-interface-guidelines/pickers)、[滑杆](https://developer.apple.com/design/human-interface-guidelines/sliders)、[隐私](https://developer.apple.com/design/human-interface-guidelines/privacy)和[进度指示](https://developer.apple.com/design/human-interface-guidelines/progress-indicators)指南。
- Point-Free 的 [EnumNavigation](https://github.com/pointfreeco/swift-navigation/blob/36aebe2351ab2dc951db2ef5c7bebf45472c1836/Examples/CaseStudies/SwiftUI/EnumNavigation.swift) 用枚举表示互斥的目标，适合避免同一入口同时弹出多个视图。各标签仍可独立维护自己的路径。
- Point-Free 的[焦点示例](https://github.com/pointfreeco/swift-composable-architecture/blob/e8f70e576f5cd4ab6031ad0f5ef4364606ebdc06/Examples/CaseStudies/SwiftUICaseStudies/01-GettingStarted-FocusState.swift)与[搜索示例](https://github.com/pointfreeco/swift-composable-architecture/blob/e8f70e576f5cd4ab6031ad0f5ef4364606ebdc06/Examples/Search/Search/SearchView.swift)分别演示首个空字段定位、延后查询与清空时取消请求。实际交付还需区分请求失败和空结果，保留错误恢复入口。这里只借鉴交互逻辑，无需引入第三方架构。
