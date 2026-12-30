# premise-first

前提先行。想法还模糊时，先问透，再动手。

很多计划做偏，不是因为执行不行，是问题一开始就没想清。这个 skill 会分组提问：目标是什么、为谁、证据够不够、什么明确不做、成立靠哪些前提。问完给一份简短摘要，假设和没想清的地方单独列出。

它不直接给方案。结论可以是做、先验证、换个问法，或者不做。

## 安装

Claude、Codex、反重力、DeepSeek Harness、WorkBuddy 都能用，格式是同一套，只是目录不同。解压后在根目录跑脚本，一次装全部，已有同名会先备份：

```powershell
.\scripts\install.ps1   # Windows
```

```bash
./scripts/install.sh    # macOS / Linux
```

只装某几个：`.\scripts\install.ps1 claude,codex`。手动装就是把 `skills/premise-first/` 复制到对应目录：

| 工具 | 目录 | 调用 |
| --- | --- | --- |
| Claude Code | `~/.claude/skills/` | `/premise-first` |
| Codex | `~/.agents/skills/` | `$premise-first` |
| 反重力 | `~/.gemini/config/skills/` | `/premise-first` |
| DeepSeek Harness | `~/.dsh/skills/` | `/premise-first` |
| WorkBuddy | `~/.workbuddy/skills/`，或界面上传技能包 | 对话里点名 |

Claude 网页版和 WorkBuddy 上传用的技能包单独提供，`premise-first-上传包.zip`。不支持 skill 的工具，把 `skills/premise-first/SKILL.md` 全文粘过去也能用。

## 用法

```text
帮我梳理一下这个想法，先别出方案：我想做个……
```

它会先复述一遍理解，然后分组提问，每题带选项和推荐，你回编号就行，一般两轮问完。也可以直接说「拷打我」或「grill me」。

## License

MIT
