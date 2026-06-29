# 生成后的个人 IP Skill 结构

目标产物应该是一套可以独立安装的 Skill，而不是一份长提示词。

```text
<new-skill-name>/
├── SKILL.md
├── agents/
│   └── openai.yaml
├── references/
│   ├── style-dna.md
│   ├── ip-profile.md
│   ├── composition-patterns.md
│   ├── prompt-template.md
│   └── qa-checklist.md
└── assets/
    ├── ip-reference/
    │   └── README.md
    ├── expression-set/
    │   └── README.md
    ├── ip-examples/
    │   └── README.md
    └── inherited-examples/
        └── README.md
```

## 文件职责

- `SKILL.md`：定义触发场景、核心定位、工作流、输出口径。
- `references/style-dna.md`：定义视觉风格，不写具体私人身份。
- `references/ip-profile.md`：定义角色身份、一致性、禁忌和参考图优先级。
- `references/composition-patterns.md`：定义结构类型、物理动作和反复刻规则。
- `references/prompt-template.md`：定义单张生图完整提示词结构。
- `references/qa-checklist.md`：定义生成后的肉眼检查和迭代规则。
- `assets/*/README.md`：说明应该放什么图，不在公开包里塞私有图片。

## 安装位置

Codex 环境通常安装到：

```text
C:\Users\<user>\.codex\skills\<new-skill-name>
```

Claude Code 环境通常安装到：

```text
~/.claude/skills/<new-skill-name>
```

具体路径按用户自己的工具环境调整。

