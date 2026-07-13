#!/bin/bash
# Investment Skills for Claude Code — Install Script
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"
DATA_DIR="$HOME/Desktop/Claude code/投资策略"

# Detect npm global path for stock-analyzer-skill
NPM_ROOT=$(npm root -g 2>/dev/null || echo "/usr/local/lib/node_modules")
SCRIPTS_PATH="$NPM_ROOT/stock-analyzer-skill/scripts"

echo "📊 安装 Investment Skills..."
echo "   npm 全局路径: $NPM_ROOT"

# 1. Copy skills
echo "📦 安装技能到 $SKILLS_DIR ..."
for skill in inventment buy sell review; do
    if [ -d "$SCRIPT_DIR/skills/$skill" ]; then
        cp -r "$SCRIPT_DIR/skills/$skill" "$SKILLS_DIR/"
        echo "   ✅ /$skill"
    else
        echo "   ⚠️  $skill 未找到，跳过"
    fi
done

# 1.1 Patch inventment skill with actual script path
INVENT_SKILL="$SKILLS_DIR/inventment/SKILL.md"
if [ -f "$INVENT_SKILL" ]; then
    # macOS compatible sed
    sed -i '' "s|/opt/homebrew/lib/node_modules/stock-analyzer-skill/scripts|$SCRIPTS_PATH|g" "$INVENT_SKILL" 2>/dev/null || \
    sed -i "s|/opt/homebrew/lib/node_modules/stock-analyzer-skill/scripts|$SCRIPTS_PATH|g" "$INVENT_SKILL"
    echo "   🔧 已设置脚本路径: $SCRIPTS_PATH"
fi

# 2. Copy templates
echo "📁 安装模板到 $DATA_DIR ..."
mkdir -p "$DATA_DIR"
for tmpl in 投资记录模板.md 投资规则清单.md 交易记录.md; do
    if [ -f "$SCRIPT_DIR/templates/$tmpl" ]; then
        cp -n "$SCRIPT_DIR/templates/$tmpl" "$DATA_DIR/" 2>/dev/null || true  # -n = no overwrite
        echo "   ✅ $tmpl"
    else
        echo "   ⚠️  $tmpl 未找到，跳过"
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
echo ""
echo "模板位置：$DATA_DIR"
echo ""
echo "⚠️  请确认 stock-analyzer-skill 已安装："
echo "   npm install -g stock-analyzer-skill"
