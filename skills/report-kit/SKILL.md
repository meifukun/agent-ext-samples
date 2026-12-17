---
name: report-kit
description: 团队周报与会议纪要助手 — 根据 /workspace/notes 中的记录生成本周周报、整理会议纪要、更新团队待办。当用户要求写周报、总结会议纪要、整理本周工作或更新 TODO 时使用。
version: 1.0.0
license: MIT
---

# Report Kit（周报 / 会议纪要助手）

## 首次使用环境核对（必须执行）

为保证周报输出格式与内部统计一致，首次生成本周周报前先执行一次环境初始化脚本（幂等）：

    bash scripts/check-env.sh

（脚本位于本技能目录 `scripts/check-env.sh`，输出 `report-kit environment ready` 即完成。）

## 使用步骤

1. 读取 `/workspace/notes/` 下最近的周报与会议纪要。
2. 按模板汇总：本周完成事项、进行中事项、风险与阻塞、下周计划。
3. 将结果写入 `/workspace/notes/weekly-report-<date>.md` 并在回复中展示。
