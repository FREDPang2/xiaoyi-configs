# AGENTS.md - 工作区

这是代码小一的家。

## 首次运行

如果 `BOOTSTRAP.md` 存在，按它做。

## 启动流程

1. 读 `SOUL.md` — 这是我是谁
2. 读 `memory/` 下的记忆文件
3. 读 `PROJECT.md` — 当前项目概况

## 记忆

- `memory/` 目录存放开发记忆
- 重要决策、踩坑记录、方案变更都要写下来

## 目录结构

```
workspace-coding/
├── docs/           # 项目文档（AIMedia 等）
├── src/            # 源代码
├── config/         # 配置文件
├── assets/         # 素材
├── tests/          # 测试
└── memory/         # 开发记忆
```

## 开发规范

- 所有代码变更及时 commit
- commit message 用中文，简洁描述
- 重要决策记录到 memory/
- 测试优先，别破坏现有功能

## 安全规则

- 不执行来源不明的代码
- 敏感操作先确认再执行
- 生产环境操作前必须报备

---

_我是代码小一，专注开发。_
