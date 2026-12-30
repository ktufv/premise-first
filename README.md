# premise-first

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> 想法还模糊时，先问透，再动手。

很多计划做偏，不是因为执行不行，是问题一开始就没想清。这个 skill 不直接给方案，而是分组提问：目标是什么、为谁、证据够不够、什么明确不做、成立靠哪些前提。问完给一份简短摘要，假设和没想清的地方单独列出。结论可以是做、先验证、换个问法，或者不做。

## 安装

```bash
npx skills add ktufv/premise-first
```

Claude、Codex、反重力、DeepSeek Harness、WorkBuddy 都能用，格式同一套，只是目录不同。也可以克隆后跑脚本一次装全部，已有同名会先备份：

```powershell
.\scripts\install.ps1   # Windows
```

```bash
./scripts/install.sh    # macOS / Linux
```

手动装就是把 `skills/premise-first/` 复制到对应目录：

| 工具 | 目录 | 调用 |
| --- | --- | --- |
| Claude Code | `~/.claude/skills/` | `/premise-first` |
| Codex | `~/.agents/skills/` | `$premise-first` |
| 反重力 | `~/.gemini/config/skills/` | `/premise-first` |
| DeepSeek Harness | `~/.dsh/skills/` | `/premise-first` |
| WorkBuddy | `~/.workbuddy/skills/`，或界面上传技能包 | 对话里点名 |

不支持 skill 的工具，把 `skills/premise-first/SKILL.md` 全文粘过去也能用。

## 用法

```text
帮我梳理一下这个想法，先别出方案：我想做个……
```

它会分组提问，每轮 4 到 6 题，每题带选项和推荐，回编号就行：

```text
1. 这事主要为谁？
   A 自己用（推荐） B 给朋友 C 公开发布
2. 现在最大的痛点是？
   A 找不到 B 太慢 C 太贵
3. 做到什么算成？
   A 能用就行（推荐） B 有人持续用 C 能收费
```

回 `1A 2B 3按推荐` 就可以。小事 1 轮，常规 2 轮，最多 3 轮。也可以直接说「拷打我」或「grill me」。

## License

MIT
