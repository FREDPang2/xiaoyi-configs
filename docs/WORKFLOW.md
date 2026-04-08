# AIMedia 开发工作流

## 协作模式

```
┌─────────────┐     需求/确认      ┌─────────────┐
│   Fred      │ ◄────────────────► │   零         │
│   (岩哥)     │                    │ (OpenClaw)   │
└─────────────┘                    └──────┬──────┘
                                          │
                                          │ 任务分解
                                          ▼
                                   ┌─────────────┐
                                   │ Claude Code │
                                   │  (ACP 会话)  │
                                   └──────┬──────┘
                                          │
                                          │ 代码实现
                                          ▼
                                   ┌─────────────┐
                                   │   代码仓库    │
                                   │  (Git 管理)   │
                                   └─────────────┘
```

## 开发节奏

### 1. 需求确认阶段
- **我**: 分析需求，提出方案，确认细节
- **你**: 确认方向，提出修改意见
- **输出**: 更新 PROJECT.md / ARCHITECTURE.md

### 2. 技术实现阶段
- **我**: 创建任务清单，启动 Claude Code 会话
- **Claude Code**: 写代码、调试、测试
- **我**: 监控进度，汇报关键节点
- **你**: 审核关键设计决策

### 3. 测试验收阶段
- **我**: 运行测试，记录问题
- **Claude Code**: 修复 bug
- **你**: 验收功能

## Claude Code 会话管理

### 启动开发会话

```bash
# 我执行
openclaw acp spawn \
  --task "AIMedia 开发任务: [具体任务描述]" \
  --label "aimedia-dev" \
  --mode session \
  --cwd ~/.openclaw/workspace/AIMedia
```

### 会话交互方式

**方式一: 我代理模式**（推荐）
- 我阅读代码变更 → 汇报给你 → 你确认 → 我转述给 Claude Code
- 适合：架构调整、关键决策

**方式二: 你直连模式**
- 你有空时直接进 ACP 会话和 Claude Code 聊
- 适合：紧急修复、快速迭代

### 任务清单模板

每个开发任务包含：
```markdown
## 任务: [任务名]

### 目标
[一句话描述]

### 验收标准
- [ ] 标准1
- [ ] 标准2

### 相关文件
- `src/...`
- `tests/...`

### 备注
[特殊说明]
```

## Git 工作流

### 分支策略
```
main (稳定版本)
  └── dev (开发主干)
       └── feature/xxx (功能分支)
       └── fix/xxx (修复分支)
```

### 提交规范
```
feat: 添加系列管理功能
fix: 修复视频生成超时问题
docs: 更新 API 文档
refactor: 重构任务调度模块
```

### 我的 Git 操作
- 定期 `git status` 检查变更
- 关键节点 `git commit`
- 你确认后 `git push`

## 沟通节奏

| 场景 | 沟通方式 | 响应时间 |
|------|----------|----------|
| 关键决策 | 即时消息 | 等你回复 |
| 进度汇报 | 定时汇总 | 每 30-60 分钟 |
| 技术问题 | 直接询问 | 即时 |
| 代码审核 | 提交后 @你 | 等你方便时 |

## 当前任务队列

### Phase 1: 基础搭建
- [ ] 确认技术选型
- [ ] 拉取 MoneyPrinterTurbo 代码分析
- [ ] 创建 Docker Compose 配置
- [ ] 搭建开发环境

### Phase 2: 核心功能
- [ ] 项目/系列/分集数据模型
- [ ] AI 工作流编排引擎
- [ ] OpenClaw 控制接口

### Phase 3: 集成测试
- [ ] 端到端流程测试
- [ ] 可灵 API 集成测试
- [ ] MiniMax TTS 集成测试

### Phase 4: 优化迭代
- [ ] 性能优化
- [ ] UI/UX 打磨
- [ ] 文档完善

---

## Claude Code 环境配置

### 已安装版本
- **Claude Code**: 2.1.96
- **安装路径**: `~/.npm-global/bin/claude`
- **启动脚本**: `AIMedia/scripts/start-claude.sh`

### 模型配置
- **主模型**: Kimi (kimi-code) via Kimi API
- **备选模型**: MiniMax (MiniMax-M2.7-highspeed)
- **配置文件**: `config/claude-settings.json`

### 启动方式

**手动启动**:
```bash
# 使用启动脚本（自动配置代理和 API）
./AIMedia/scripts/start-claude.sh

# 或直接带参数启动
cd AIMedia && ./scripts/start-claude.sh --help
```

**ACP 会话启动**（OpenClaw 协调）:
```bash
# 我通过 OpenClaw 启动 Claude Code 会话
openclaw acp spawn \
  --task "AIMedia 开发: 拉取并分析 MoneyPrinterTurbo 代码" \
  --label "aimedia-dev" \
  --mode session \
  --cwd ~/.openclaw/workspace/AIMedia
```

### 环境变量
- `HTTP_PROXY=http://127.0.0.1:7897`
- `HTTPS_PROXY=http://127.0.0.1:7897`
- `CLAUDE_CODE_SETTINGS=config/claude-settings.json`

---

## 快速命令参考

```bash
# 启动 Claude Code（带 Kimi/MiniMax 配置）
./AIMedia/scripts/start-claude.sh

# 查看项目状态
openclaw status aimedia

# 启动开发会话
openclaw acp start aimedia-dev

# 查看任务队列
openclaw aimedia queue

# 查看日志
openclaw aimedia logs --tail 100
```

---
*最后更新: 2026-04-08*
*Claude Code 已安装 ✅ | Kimi/MiniMax API 已配置 ✅*
*下一任务: 拉取 MoneyPrinterTurbo 代码分析*
