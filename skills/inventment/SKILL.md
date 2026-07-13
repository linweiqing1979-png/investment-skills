---
name: inventment
description: 投资决策分析。触发词：/inventment 600031。自动拉取行情/财务/K线/技术面数据，填入五层分析模板，对照规则清单，输出买入/卖出/持有/观望建议。
version: 1.0.0
model: opus
allowed-tools: Bash(python3 /opt/homebrew/lib/node_modules/stock-analyzer-skill/scripts/*) Read(./Desktop/Claude code/投资策略/*) Write(./Desktop/Claude code/投资策略/*)
---

# My Investment — 投资决策自动填报

输入股票代码 → 自动拉取数据 → 填入五层框架 → 对照规则清单 → 输出决策 + 保存记录。

## Usage

```text
/inventment <股票代码>          # 分析并生成投资记录
/inventment 600031              # 分析三一重工
/inventment 002049              # 分析紫光国微
```

## 数据路径

- 投资记录模板：`~/Desktop/Claude code/投资策略/投资记录模板.md`
- 规则清单：`~/Desktop/Claude code/投资策略/投资规则清单.md`
- 分析报告：`~/Desktop/Claude code/投资策略/<代码>_<名称>_<日期>.md`

## 脚本路径

数据脚本来自 [stock-analyzer-skill](https://www.npmjs.com/package/stock-analyzer-skill) 包。

```bash
# 默认全局安装路径（按系统不同）
# macOS:  /opt/homebrew/lib/node_modules 或 /usr/local/lib/node_modules
# Linux:  /usr/local/lib/node_modules
# 脚本目录: <npm_global>/stock-analyzer-skill/scripts/
```

## Instructions

### Step 1：并行拉取数据

一次性并行执行以下 4 个命令：

```bash
python3 /opt/homebrew/lib/node_modules/stock-analyzer-skill/scripts/quote.py <code> -j
python3 /opt/homebrew/lib/node_modules/stock-analyzer-skill/scripts/finance.py <code> -j
python3 /opt/homebrew/lib/node_modules/stock-analyzer-skill/scripts/kline.py <code> -j
python3 /opt/homebrew/lib/node_modules/stock-analyzer-skill/scripts/technical.py <code> --quick
```

同时获取大盘：

```bash
python3 /opt/homebrew/lib/node_modules/stock-analyzer-skill/scripts/quote.py sh000001 -j
```

代码前缀规则：上海 `sh`，深圳 `sz`。6 开头 = 上海，0/3 开头 = 深圳。

### Step 2：解析数据

从返回的 JSON/文本中提取：

- **quote.py**：price、change_pct、pe、pb、turnover、total_cap
- **finance.py**：取最新季度（report_date 最近的条目），提取 roe、eps、revenue_yoy、net_profit_yoy、gross_margin、net_margin、debt_ratio、ocf_per_share、bps
- **kline.py**：最近 30 根日 K，找最低价(low)、最高价(high)、当前趋势(近5日方向)
- **technical.py**：评分、趋势、MACD 信号、量能评价、支撑/阻力位、买入/卖出信号

### Step 3：五层分析 + 规则对照

按以下框架输出：

```
1️⃣ 基本面：ROE/增速/毛利率/净利率/负债/OCF/PEG/PE分位 → 评级 + 结论
2️⃣ 技术面：趋势/均线/MACD/KDJ/量能/K线/支撑阻力/止损 → 评级 + 结论
3️⃣ 宏观：大盘/板块/政策/情绪 → 评级 + 结论
4️⃣ 估值：牛/基/熊三情景概率加权 → 期望收益 + 盈亏比
5️⃣ 仓位：建仓价/加仓条件/止盈T1T2/止损线/备选方案
```

然后逐条对照 `规则清单.md` 中的禁止/谨慎/加分规则，输出判定结果。

### Step 4：保存报告

将完整分析保存到 `~/Desktop/Claude code/投资策略/<代码>_<名称>_<日期>.md`。

## 输出格式

首行：一句话结论 + 方向（买/卖/持有/观望）
中间：五层分析表
尾行：数据时间戳 + 数据源

## Guardrails

- 所有数据必须实时拉取，不凭记忆判断
- 数据失败时说明影响，仍可给低置信度结论
- 明确声明不构成投资建议
- PE > 500 或亏损股（PE 为负）需显式警告
- 复盘时追加的规则必须有具体触发条件和来源交易
