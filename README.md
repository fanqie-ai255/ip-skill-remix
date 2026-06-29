# IP Skill Remix

## 项目定位

这不是一个公开个人 IP 素材包，而是一套“如何把通用正文配图 Skill 改造成个人 IP 配图 Skill”的方法模板。

这套方法的原型场景是：基于“小黑正文配图 Skill”的任务结构和配图方法，拆出可复用的方法论，再迁移成新的个人 IP 正文配图 Skill。

## Source Skill

本改造包没有把小黑 Skill 文件再次打包进来。使用时请先获取原始 Source Skill：

- Source Skill: [Ian Xiaohei Illustrations](https://github.com/helloianneo/ian-xiaohei-illustrations)
- Author: [Ian / helloianneo](https://github.com/helloianneo)
- License: MIT License，使用和改造时请保留原作者署名与原仓库链接。

克隆原始 Skill：

```bash
git clone https://github.com/helloianneo/ian-xiaohei-illustrations.git
```

本仓库的作用是提供“拆解、替换、重组、验证”的改造方法。你需要把原始仓库中的 `ian-xiaohei-illustrations/` 作为 Source Skill 输入，再用自己的个人 IP 信息和参考资产生成新的 Skill。

核心思路：

```text
先拆原 Skill 的正文配图方法论
再替换角色系统
再建立参考图资产结构
再改造 Skill 文件
最后用真实文章测试并反向修正
```

## 怎么使用

### 1. 准备 Source Skill

```text
ian-xiaohei-illustrations/
└── ian-xiaohei-illustrations/
    ├── SKILL.md
    ├── agents/
    ├── references/
    └── assets/
```

### 2. 准备你的目标 IP 信息

至少准备：

- IP 名称
- 固定外形特征
- 性格和画面职责
- 允许变化和禁止漂移
- 可公开/不可公开的资产边界
- 参考图资产槽位规划

### 3. 用本改造包生成新的 Skill

在支持 Skill 的环境里调用：

```text
Use $ip-skill-remix

Source Skill folder: <your-path>/ian-xiaohei-illustrations/ian-xiaohei-illustrations
Target IP profile: <你的个人 IP 设定>
Output Skill name: <your-ip-illustrations>
```

生成后的 Skill 应该是一个独立目录，不再依赖小黑作为默认角色，但会继承原 Skill 的正文配图方法论、shot list、提示词结构和 QA 习惯。

## 为什么不能直接公开原项目

原始私有项目里包含用户个人 IP 的参考图、标准图、生成示例图和角色细节。这些资产属于个人品牌识别系统，不适合公开分享。

公开版只分享：

- 改造流程
- 角色设定字段模板
- 参考图资产结构
- Skill 改造检查表
- QA 和隐私边界

## 适合作为网站展示的名称

```text
IP Skill Remix
```

一句话介绍：

```text
把一个通用正文配图 Skill 拆成方法论，再改造成适合自己个人 IP 的正文配图工作流。
```

## 当前公开方法包结构

```text
ip-skill-remix/
├── README.md
├── SKILL.md
├── workflow.md
├── agents/
│   └── openai.yaml
├── docs/
│   ├── generated-skill-structure.md
│   ├── privacy-boundary.md
│   ├── qa-checklist.md
│   ├── xiaohei-skill-deconstruction-example.md
│   └── xiaohei-skill-deconstruction-template.md
├── evals/
│   └── test-prompts.md
├── scripts/
│   └── New-PersonalIpSkillSample.ps1
├── templates/
│   ├── references/
│   ├── personal-ip-skill-template.md
│   ├── role-profile-template.md
│   ├── asset-structure-template.md
│   └── skill-remix-checklist.md
└── tests/
```

## 网站展示重点

这个项目应该展示“我能把一个现成 Skill 拆开、理解它的能力边界，再迁移成自己的长期工作流”，而不是展示具体个人 IP 形象。

建议页面短文案：

```text
不是照搬别人的 Skill，而是拆出方法论，再把角色系统换成自己的个人 IP。
```
