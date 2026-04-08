# AIMedia - AI 视频生产管线

## 项目概述

基于 MoneyPrinterTurbo 二次开发的 AI 视频生成工具，支持从选题到成片的完整工作流。

## 核心目标

- 纯文本生成视频（T2V）
- 系列化内容生产（选题 → 系列 → 分集）
- 集成配音、字幕、特效
- OpenClaw 常驻控制与调度

## 技术栈

- **后端**: Python + FastAPI
- **前端**: Vue3 + Element Plus
- **数据库**: SQLite
- **队列**: Celery + Redis
- **部署**: Docker Compose (WSL2)

## AI 服务集成

| 功能 | 服务商 | 模型/服务 |
|------|--------|----------|
| 视频生成 | 快手 | 可灵 (Kling) |
| 语音合成 | MiniMax | T2A |
| 大模型 | Moonshot | Kimi K2.5 |
| 备选视频 | 字节 | 即梦 |

## 工作流

```
选题 → 生成系列大纲 → 分集详细提纲 → 脚本+分镜 → 视频片段 → 配音合成 → 成片
```

## 项目状态

- [x] 需求确认
- [ ] 技术选型最终确认
- [ ] 基础架构搭建
- [ ] MoneyPrinterTurbo 集成
- [ ] 系列/分集管理开发
- [ ] OpenClaw 控制接口
- [ ] 测试与优化

## 目录结构

```
AIMedia/
├── docs/           # 项目文档
├── src/            # 源代码（后端/前端）
├── config/         # 配置文件
├── assets/         # 素材模板
└── tests/          # 测试用例
```

## 相关文档

- 完整架构：`AIMedia/docs/ARCHITECTURE.md`
- API 规范：`AIMedia/docs/API-SPEC.md`
- 开发流程：`AIMedia/docs/WORKFLOW.md`

---
*创建时间: 2026-04-08*
*负责人: 零 (协调) + 代码小一 (开发)*
