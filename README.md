# Course Demo Projects

教学用 demo 项目集合 —— 里面是我在课程 / 演示里用到的 Claude Code Skill、脚本、小工具，开源出来方便学员对照学习。

> ⚠️ 这些 demo 主打"够用、能跑、教学清晰"，不是生产级方案。

---

## 📦 内容

### Skills（位于 `skills/`）

按 [Agent Skills](https://agentskills.io) 标准结构组织，每个 skill 一个独立目录：

| 名字 | 一句话 | 当前版本 |
|---|---|---|
| [`weather`](skills/weather) | 查询深圳南山区当日天气（实况 + 今日预报 + 生活贴士） | `weather-v0.0.1` |

---

## 🛠️ 安装单个 Skill

在 Claude Code / Codex / 其他兼容 Agent Skill 标准的 Agent 里，让 Agent 帮你装：

```
帮我安装这个 skill：https://github.com/MrArcrM/course-demo-projects/tree/main/skills/<skill-name>
```

或者手动 clone 然后软链到本地 skill 目录：

```bash
git clone https://github.com/MrArcrM/course-demo-projects.git
ln -s "$(pwd)/course-demo-projects/skills/weather" ~/.claude/skills/weather
```

---

## 🏷️ Tag / 版本机制

参照 [khazix-skills](https://github.com/KKKKhazix/khazix-skills) 的 **per-skill semver** 约定：

- **tag 命名**：`<skill-name>-v<MAJOR>.<MINOR>.<PATCH>`，例如 `weather-v0.0.1`
- **patch**：bug fix / 文档修订 / 行为不变的细节调整
- **minor**：新功能 / 新子命令 / 向后兼容的增强
- **major**：breaking change（API 改变、行为反转、删功能）

### 用脚本自动算 + 打 tag

```bash
# patch 升一档（aihot-v0.2.3 → aihot-v0.2.4）
./scripts/bump-tag.sh <scope> patch

# 带提交信息
./scripts/bump-tag.sh weather minor -m "加入未来 3 天预报"
```

脚本会：
1. 检查在 `main` 分支且工作区干净
2. 找该 scope 最新 tag，按 semver 规则自增
3. 在当前 HEAD 上打 annotated tag 并 push 到 origin

详见 [`scripts/bump-tag.sh`](scripts/bump-tag.sh)。

---

## 📁 目录结构

```
course-demo-projects/
├── skills/                 # Skill 集合，每个子目录 = 一个 skill
│   └── weather/
│       ├── SKILL.md        # Agent 读这个加载触发规则
│       └── weather.sh      # 实际执行的脚本
├── scripts/
│   └── bump-tag.sh         # 半自动 semver tag 工具
├── LICENSE                 # MIT
├── .gitignore
└── README.md
```

---

## 📄 License

[MIT](LICENSE)
