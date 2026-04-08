#!/bin/bash
# AIMedia Claude Code 启动脚本
# 自动配置代理和 Kimi/MiniMax API

# Windows 主机 IP (WSL2 虚拟网络)
WINDOWS_IP="172.29.112.1"

echo "🚀 启动 Claude Code for AIMedia..."

# 设置代理（使用 Windows 主机 IP）
export HTTP_PROXY="http://$WINDOWS_IP:7897"
export HTTPS_PROXY="http://$WINDOWS_IP:7897"
export http_proxy="http://$WINDOWS_IP:7897"
export https_proxy="http://$WINDOWS_IP:7897"

# Claude Code 路径
export PATH="$HOME/.npm-global/bin:$PATH"

# 进入项目目录
cd "$HOME/.openclaw/workspace/AIMedia"

# Kimi API 配置（主模型）
export ANTHROPIC_API_KEY="sk-kimi-o5EGW4ylRMFuVdDYa3r6UxBwBPFoegzWxKv4svrjsV7bolyRADdXrbNqVjsuwYUx"
export ANTHROPIC_BASE_URL="https://api.kimi.com/coding"

echo "✅ 代理已配置: $WINDOWS_IP:7897"
echo "✅ API: Kimi (kimi-code)"
echo "✅ Base URL: $ANTHROPIC_BASE_URL"
echo "✅ 工作目录: $(pwd)"
echo "📝 Claude Code 版本: $(claude --version)"
echo ""
echo "⚡ 启动 Claude Code (--bare 模式)..."
echo ""

# 使用 --bare 模式跳过登录，直接用 API Key 认证
# 备选模型可通过 /model 命令切换
exec claude --bare "$@"
