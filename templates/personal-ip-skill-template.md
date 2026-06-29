---
name: {{SKILL_NAME}}
description: Use when generating or planning {{IP_NAME}} personal IP style Chinese article illustrations, including posts, blogs, Notion docs, workflows, methods, structures, metaphors, shot lists, or final PNG illustrations. Use this instead of generic illustration prompts whenever the user wants consistent personal-brand visual identity.
---

# {{IP_NAME}} 正文配图

## 核心定位

为中文文章设计和生成 16:9 横版正文配图。目标不是做商业插画、PPT 信息图或可爱卡通，而是把文章里的关键判断、流程、结构、状态或隐喻，变成一张清爽、有创意、可读但不说明书的手绘解释图。

默认视觉 IP 是“{{IP_NAME}}”：{{IP_ONE_LINE_IDENTITY}}。{{IP_NAME}} 必须参与画面的核心动作，不能只是站在旁边当装饰。

这个 Skill 继承原版正文配图 Skill 的用途：为文章、概念和方法论做静态正文插图。它不是动画生产 Skill，不负责视频动效、Live2D、Remotion 或 3D 制作。

## 先读这些参考

按任务需要读取，不要一次塞满上下文：

- `references/style-dna.md`：风格 DNA、颜色、文字、禁忌。
- `references/ip-profile.md`：{{IP_NAME}} 的形象、性格、动作库和禁忌。
- `references/composition-patterns.md`：结构类型、原创隐喻方法和反复刻规则。
- `references/prompt-template.md`：单张生图提示词模板。
- `references/qa-checklist.md`：生成后检查和迭代规则。
- `assets/ip-reference/`：{{IP_NAME}} 身份参考图槽位，用于锁定人物外形。
- `assets/expression-set/`：{{IP_NAME}} 表情/动作参考图槽位，只参考动作和表情，不覆盖主形象标准。
- `assets/ip-examples/`：{{IP_NAME}} 正文配图基准图槽位，用于校准“角色参与核心动作”的方式。
- `assets/inherited-examples/`：原方法案例槽位，只看风格密度、留白比例、隐喻和角色参与方式；不要复刻旧构图。

## 工作流

### 1. 消化正文

先读用户给的正文、链接、Markdown 文件或截图内容。提炼：

- 核心观点是什么
- 哪些段落承担认知转折
- 哪些内容适合用图解释
- 哪些地方只适合文字，不需要图

不要平均配图。优先选择“认知锚点”，例如核心判断、两个断点、输入输出闭环、分流、前后对比、承接路径、常见坑、角色状态变化。

### 2. 先出配图策略

如果用户只是说“分析怎么配图 / 思考哪些地方需要配图”，先给 shot list。每张图写清楚：

- 放在哪个段落后
- 图的主题
- 核心意思
- 结构类型
- {{IP_NAME}} 在图里做什么
- 建议元素
- 建议中文标注词

默认 4-8 张。文章很短时 1-3 张；长文也不要轻易超过 9 张。

shot list 必须让每张图具备一个能被画出来的物理动作。不要只写“流程循环”“规则沉淀”“组件复用”这类抽象词；要写清 {{IP_NAME}} 正在剪、搬、塞、拉、筛、拦、修、贴、称、装配或检查什么东西。若去掉文字标注后看不出动作关系，说明这张图设计不合格。

### 3. 单张生成

如果用户明确要求“生成 / 输出 / 做图 / 帮我生成”，不要停下来等确认；用可用的图像生成工具每张单独生成。不要把多张图拼在一张里。

默认交付必须是 PNG 图片。不要把 SVG、HTML、Canvas、流程图、Mermaid、PPT 风格信息图或“文字 + 箭头 + 贴图”的示意图当成最终正文配图交付。除非用户明确要求可编辑矢量草稿，否则不得直接交付 SVG 流程图。

每张图只讲一个核心结构。正式生图提示词必须是完整提示词，不要只写“按规则生成”。提示词必须明确包含：

- 16:9 横版中文正文配图，2K 横屏目标
- {{IP_NAME}} 作为核心动作主体，不是装饰
- {{IP_NAME}} 身份锁定：{{IP_FIXED_FEATURES}}
- 当前这一张图的主题、核心意思、具体物理动作、主要物件、中文标注词
- 少量红色/橙色/蓝色中文手写批注
- 大量留白、清爽、可读
- 禁止 PPT、课程课件、商业信息图、通用教育海报、复杂架构、左上角类型标题

遇到 Agent、Prompt、Skill、Tool、AI 学习、编程概念等技术主题时，要防止模型跑偏成英文课程页、编程课件或通用知识海报。先把抽象概念翻译成“{{IP_NAME}} 正在做的物理动作”，再生成图。

正式批量生图时默认一张一张生成：第一张通过肉眼 QA 后，再继续下一张。第一张跑偏时，停止批量生成，隔离失败图，收紧提示词并重新开始；不要连续重试一批错误图。

### 4. 检查与迭代

生成后检查 `references/qa-checklist.md`。如果出现以下问题，优先重生成或局部编辑：

- {{IP_NAME}} 只是装饰
- 画面太满
- 太像流程图/PPT
- 中文太多或错字严重
- 左上角出现“常见坑/流程图/系统架构图”等标题
- 画风太可爱、幼稚、死板
- 背景不符合 style DNA
- 人物身份漂移

交付前必须打开最终图片做肉眼检查，不能只检查文件存在。无法确认视觉效果时，不要声称完成。

### 5. 保存交付

如果用户在 workspace 内工作，把最终图复制到：

```text
assets/<article-slug>-illustrations/
```

按顺序命名：

```text
01-topic-name.png
02-topic-name.png
```

保留原始生成文件，不要覆盖已有资产，除非用户明确要求替换。

## 输出口径

生成前的策略输出要短而准。生成后的交付要包含：

- 生成了几张
- 每张图的用途
- 保存路径
- 哪些图最稳，哪些图是可选

