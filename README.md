# 📊 Investment Skills for Claude Code

一套完整的 A 股投资决策 + 交易记录 + 复盘系统，作为 Claude Code 的斜杠命令使用。

## ✨ 功能

| 命令 | 功能 |
|------|------|
| `/inventment <代码>` | 五层分析（基本面/技术面/宏观/估值/仓位）+ 规则对照 + 自动生成报告 |
| `/buy <代码> <价格> <股数>` | 记录买入到交易日志 |
| `/sell <代码> <价格>` | 记录卖出 + 自动算盈亏 + 复盘 + 追加投资规则 |
| `/review <代码>` | 深度复盘历史交易，提炼教训 |

## 📦 安装

### 前提

- [Claude Code](https://claude.ai/code) 已安装
- Python 3 和 [stock-analyzer-skill](https://www.npmjs.com/package/stock-analyzer-skill) 已安装（数据脚本依赖）

### 方式一：一键安装

```bash
git clone https://github.com/<your-username>/investment-skills.git
cd investment-skills
./install.sh
```

### 方式二：手动安装

```bash
# 复制技能到 Claude Code skills 目录
cp -r skills/* ~/.claude/skills/

# 复制模板到投资策略目录
mkdir -p ~/Desktop/Claude\ code/投资策略/
cp templates/* ~/Desktop/Claude\ code/投资策略/
```

## 📁 目录结构

```
investment-skills/
├── README.md
├── install.sh
├── skills/
│   ├── inventment/SKILL.md    # /inventment — 投资决策分析
│   ├── buy/SKILL.md           # /buy — 买入记录
│   ├── sell/SKILL.md          # /sell — 卖出+复盘+规则追加
│   └── review/SKILL.md        # /review — 深度复盘
└── templates/
    ├── 投资记录模板.md          # 五层分析空白模板
    ├── 投资规则清单.md          # 动态规则清单
    └── 交易记录.md              # 交易日志
```

## 🔄 工作流

```
1. /inventment 600031       → 分析，给出买入/观望建议
2. /buy 600031 18.50 1000   → 确认买入，写入交易记录
3. （持仓期间可随时 /inventment 跟踪）
4. /sell 600031 19.50       → 卖出 + 盈亏计算 + 复盘 + 规则追加
5. /review 600031           → 深度复盘
```

## 🛡️ 规则引擎

`/inventment` 自动对照规则清单，含三类规则：

- 🚫 **禁止**：PE>100、OCF连续为负、下跌趋势加仓等
- ⚠️ **谨慎**：负债>60%仓位减半、毛利率<15%等
- ✅ **加分**：PEG<1、MACD金叉+放量等

每笔交易复盘后自动追加新规则。

## 📊 五层分析框架

| 层级 | 分析内容 |
|------|----------|
| 1️⃣ 基本面 | ROE / 增速 / 毛利率 / 净利率 / 负债 / OCF / PEG / PE分位 |
| 2️⃣ 技术面 | 趋势 / 均线 / MACD / KDJ / 量能 / K线形态 / 支撑阻力 |
| 3️⃣ 宏观面 | 大盘 / 板块 / 政策 / 市场情绪 |
| 4️⃣ 估值 | 牛/基/熊三情景概率加权 → 期望收益 + 盈亏比 |
| 5️⃣ 仓位 | 建仓价 / 加仓条件 / 止盈 T1/T2 / 止损线 / 备选方案 |

## ⚠️ 免责声明

本工具仅供学习参考，不构成投资建议。所有分析基于公开数据，投资有风险，入市需谨慎。

## 📄 License

MIT
