---
name: weather
description: 查询郭大大所在地（中国深圳南山区）的当日天气，包含实时实况、今日预报和生活贴士。郭大大说"天气"、"今天天气"、"南山天气"、"深圳天气"、"查个天气"、"查天气"等触发。数据来自中国天气网 weather.com.cn。
---

# 深圳南山区天气查询

固定查询郭大大所在的深圳南山区（区代码 `101280604`），不要问"查哪里"。

## 执行

跑此 SKILL.md **同目录下的 `weather.sh`**。具体路径取决于 skill 安装位置，常见的几种：

- 本仓库 clone 后：`<repo-root>/skills/weather/weather.sh`
- 软链到本地 Claude Code skill 目录：`~/.claude/skills/weather/weather.sh` 或 `<project>/.claude/skills/weather/weather.sh`

Agent（你）知道自己加载的 SKILL.md 文件路径，把同目录的 `weather.sh` 跑起来即可：

```bash
bash "<SKILL.md 所在目录>/weather.sh"
```

脚本会拉取中国天气网综合接口 `http://d1.weather.com.cn/weather_index/101280604.html`，解析三个 JS 变量（`cityDZ` 今日预报 / `dataSK` 实况 / `dataZS` 生活指数），按统一格式打印 Markdown 到 stdout。

## 输出处理

把脚本 stdout **原样**展示给用户，不要重新组织或加额外解读，除非用户问具体问题。

## 异常处理

- 脚本返回非 0：网络问题或接口异常，告知用户并把 stderr 给他看
- 输出里有 "数据解析失败"：接口结构变了，需要手动看接口返回 debug
- `date` 字段比今天还旧（接口偶尔缓存）：照常展示，同时提醒用户数据可能有几小时延迟
