# 从十个 GitHub 项目学设计取舍

[Nero 的原帖](https://x.com/neropursue/status/2136770507726872718)（[文字镜像](https://api.fxtwitter.com/neropursue/status/2136770507726872718)）列出了十个设计仓库。配套视频展示了控件、日历、图片轮播和悬浮导航等例子。视频适合观察视觉层级，无法据此断定组件出处、点击范围、动画参数或辅助功能表现。

以下按设计顺序组织。每项都链接到实际查阅的文件版本。「怎么用」是本指南面向原生 App 的建议。设计流程和网页案例可以提供思路，系统行为以 [Apple HIG](https://developer.apple.com/design/human-interface-guidelines/) 和目标设备为准。

## 一、先找到产品自己的视觉语言

### 1. 用真实内容确定第一眼看什么

[anthropics/skills](https://github.com/anthropics/skills) · [前端设计方法](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/frontend-design/SKILL.md)

Anthropic 的前端设计资料强调题材、受众和视觉选择之间的联系。把首页换上真实长度的标题、不同明暗的照片和典型记录，再决定字号、裁切和留白。摄影展览可以由作品和作者署名主导，协作收件箱可以由待回复的人和最新消息主导。两者使用相同的系统返回与分享行为。

**复核** 盖住产品名称，读者还能从首屏判断产品用途吗？如果只看见一句口号和三张同样大的卡片，先换回真实信息。这里引用的是 Anthropic 的设计方法，Apple 的平台建议另见[设计原则](https://developer.apple.com/cn/design/human-interface-guidelines/design-principles)。

### 2. 让参考图回答具体问题

[agshinrajabov/no-slop-design](https://github.com/agshinrajabov/no-slop-design) · [情绪板与评审流程](https://github.com/agshinrajabov/no-slop-design/blob/ae2ecc20970ff982a7f2cc7b145d859e1df9ef21/SKILL.md)

整理一小组参考，分别记录它解决的任务、可借鉴的细节和不适用的条件。把文字密度、图像占比、色彩角色、动作位置写成可检查的决定。已有成熟设计系统时，先看现有页面。

**例子** 旅行相册选取一张逆光照片、一行很长的地名、一组深色夜景。试出标题能否放在图上。若需永久遮暗照片才能读清，标题移至图外。先解决这组冲突，再选风格。

### 3. 为品牌色找依据

[Nutlope/hallmark](https://github.com/Nutlope/hallmark) · [品牌资料核对](https://github.com/Nutlope/hallmark/blob/04977e15f3dfd6ee4b74c887dac3eb52665d6c92/skills/hallmark/references/brand-truth.md)

核对品牌指南、获准使用的资产和当前界面，保留来源与版本。缺资料时标为候选色。将标志原色、内容插画色和可点击文字色分开管理。

**例子** 明黄色可保留在活动主视觉中。若黄色在白底看不清，把操作改成深色文字配黄色实底，或使用系统按钮。深色模式另验。网页截色、截图中的混合色都不直接写成品牌标准。

## 二、根据任务安排版式

### 4. 先看信息关系，再决定卡片数量

[prathameshagrawal/design-anti-slop](https://github.com/prathameshagrawal/design-anti-slop) · [常见结构问题](https://github.com/prathameshagrawal/design-anti-slop/blob/5937afd3cd2fd271d0655bf166c1e115dc817f4c/skills/design-anti-slop/patterns/structural.md)

检查等宽三列、满屏卡片和固定侧栏是否表达了真实关系。相同类型的记录适合一致节奏。异质信息需要能看出主次。

**例子** 课程首页有「继续上次课程」「课程目录」「学习天数」。先给出上次停留的章节和继续入口，目录用列表，天数可放进个人统计。若三项是同等可选的套餐，则保留等权布局有助比较。

### 5. 只在需要讲述时安排叙事节奏

[Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) · [展示页结构](https://github.com/Leonxlnx/taste-skill/blob/033b4aa63209158a6a8dd90c8a20bc2e782efbca/skills/taste-skill/references/architecture.md)

先用简图依次验证每段要解释的问题，再补图像与过渡。适合新功能介绍、作品故事或展览导览。每段要有新信息，并允许用户跳过。

**界限** 打开收件箱应能直接处理消息。长篇展示页的滚动锁定、整屏逐段入场和悬停揭示会妨碍重复操作。保留系统滚动和返回，减弱动态效果时仍能按顺序读完。

### 6. 让数据支持一个决定

[LeoStehlik/no-slop-ui](https://github.com/LeoStehlik/no-slop-ui) · [工作台、表单和列表检查](https://github.com/LeoStehlik/no-slop-ui/blob/50a6a729f009597b3d1b992af475c455bec777ba/SKILL.md)

从用户要比较的字段和下一步操作出发。先标明范围、时段、排序和当前筛选。需要逐项核对时使用对齐的数值和单位。缺数、过期和零值各有不同含义。

**例子** 排班页先显示今天缺人的班次，点开能看到未分配的时段。宽窗口并排展示日期和人员，窄窗口保留班次、缺口与分配入口。不要让统计卡把最需要处理的班次推到屏外。

## 三、把组件放进完整流程

### 7. 让授权动作清楚可查

[flohoeller/affectui](https://github.com/flohoeller/affectui) · [运行中的授权交互示例](https://github.com/flohoeller/affectui/blob/64f1fbe481f0584f4844852c01b8ec84bfe54caa/skills/affectui/example-approvals.md)

该示例讨论 AI 助手等待人确认时的交互。可借鉴的是将待确认、已决定和执行结果分别展示。一次选择可就地处理，多项请求可分开审核。

**例子** 发送邀请前显示收件人、范围和内容预览，提供「修改」「取消」「发送邀请」。用户点了发送，先显示发送中，收到成功回执再标记为已发送。若发送结果未知，先核对记录。这里借用状态设计，原生端可用系统表单和按钮。

### 8. 把长清单转成适用的测试

[nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) · [UX 规则数据](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/990fab94e83bd0d1d1e7815bbfd1a0599dca398b/src/ui-ux-pro-max/data/ux-guidelines.csv)

先按平台、输入方式和组件筛选，再写成能观察结果的步骤。对照项目里的返回、焦点和内容溢出检查。遇到网页专用的像素、CSS 和浏览器行为，回到 Apple 平台的对应控件验证。

**例子** iPad 外接键盘进入筛选面板，逐项移动焦点并关闭面板。记录焦点是否可见、是否回到入口、未提交的条件如何处理。用触屏和 VoiceOver 重走一遍。

## 四、交付前复核

### 9. 分开记录视觉判断和操作证据

[pbakaus/impeccable](https://github.com/pbakaus/impeccable) · [设计评审方法](https://github.com/pbakaus/impeccable/blob/c4038dfd98efdee945831b8d91a91db6cbe25466/.agents/skills/impeccable/reference/critique.md)

先看第一眼的层级、信息是否准确、控件能否发现，再检查实际交互与可访问性。记录证据范围。静态截图能证明按钮重叠，不能证明触控区大小或保存成功。

**例子** 「标题不够突出」可以改写成「阅读页的作者名比标题更粗，扫读时先看到作者。标题改用标题样式，作者放到署名行。再用两行长标题和最大字号验证」。保留有效设计，按用户受阻程度排序。

### 10. 检查动效的频率和中断

[emilkowalski/skills](https://github.com/emilkowalski/skills) · [动效审查](https://github.com/emilkowalski/skills/blob/82d613b20ae1ef6e8c1951232d8f8edabf784f95/skills/improve-animations/AUDIT.md)

记录动效解释哪次变化、每天触发多少次、从哪里开始、用户再次操作时如何结束。系统转场优先。连续输入和频繁切换可能更适合直接更新。

**例子** 图片点开后放大，关闭时回到原缩略图。放大中立刻返回、连续切换图片、删除原图片、开启减弱动态效果分别试一次。原图已不存在时用简单离场，避免飞向错误位置。

## 把视频里的细节变成验收题

- **日历**　把今天、已选日期和不可选日期放在同一周。今天有文字或轮廓，选中有独立标记，不可选日期提供原因。检查时区、周起始日和旁白读法。
- **开关与滑杆**　开关有清楚的设置名称和生效结果。滑杆能读出当前值，精调时提供替代输入。单个按钮的点击只改变对应状态。
- **图片上的导航**　同一组图标依次盖在亮天空、暗海面和密集纹理上。检查选中态、标签和最末行内容，必要时换回默认材质或把控件移出图片。
- **输入与翻页**　清空、撤销和前后翻页都能被发现。切换图片时同步更新页码和朗读信息，最后一页的下一个动作符合实际结果。

回到[通用指南](../DESIGN.md) · [按钮与配色](button-color.md) · [图标与材质](icons-appearance-glass.md) · [评审清单](review.md)
