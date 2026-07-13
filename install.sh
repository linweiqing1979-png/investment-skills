#!/bin/bash
# Investment Skills for Claude Code — Install Script
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"
DATA_DIR="$HOME/Desktop/Claude code/投资策略"

echo "📊 安装 Investment Skills..."

# 0. Ensure stock-analyzer-skill is installed
NPM_ROOT=$(npm root -g 2>/dev/null || echo "/usr/local/lib/node_modules")
SCRIPTS_PATH="$NPM_ROOT/stock-analyzer-skill/scripts"

if [ ! -f "$SCRIPTS_PATH/quote.py" ]; then
    echo "📦 安装 stock-analyzer-skill（首次需下载，约 1-2 分钟）..."
    npm install -g stock-analyzer-skill
    # Re-detect after install
    NPM_ROOT=$(npm root -g 2>/dev/null || echo "/usr/local/lib/node_modules")
    SCRIPTS_PATH="$NPM_ROOT/stock-analyzer-skill/scripts"
fi
echo "   脚本路径: $SCRIPTS_PATH"

# 1. Copy skills
echo "📦 安装技能到 $SKILLS_DIR ..."
for skill in inventment buy sell review; do
    if [ -d "$SCRIPT_DIR/skills/$skill" ]; then
        cp -r "$SCRIPT_DIR/skills/$skill" "$SKILLS_DIR/"
        echo "   ✅ /$skill"
    fi
done

# 1.1 Patch all skills with actual script path
echo "   🔧 设置脚本路径..."
for skill in inventment buy sell; do
    SKILL_FILE="$SKILLS_DIR/$skill/SKILL.md"
    if [ -f "$SKILL_FILE" ]; then
        sed -i '' "s|__SCRIPTS_PATH__|$SCRIPTS_PATH|g" "$SKILL_FILE" 2>/dev/null || \
        sed -i "s|__SCRIPTS_PATH__|$SCRIPTS_PATH|g" "$SKILL_FILE"
    fi
done

# 2. Copy templates
echo "📁 安装模板到 $DATA_DIR ..."
mkdir -p "$DATA_DIR"
for tmpl in 投资记录模板.md 投资规则清单.md 交易记录.md; do
    if [ -f "$SCRIPT_DIR/templates/$tmpl" ]; then
        cp -n "$SCRIPT_DIR/templates/$tmpl" "$DATA_DIR/" 2>/dev/null || true
        echo "   ✅ $tmpl"
    fi
done

echo ""
echo "✅ 安装完成！"
echo ""
echo "使用方法："
echo "   /inventment 600031      # 分析股票"
echo "   /buy 600031 18.50 1000  # 记录买入"
echo "   /sell 600031 19.50      # 记录卖出"
echo "   /review 600031          # 复盘"
