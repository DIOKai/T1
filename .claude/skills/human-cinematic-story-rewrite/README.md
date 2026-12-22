# human-cinematic-story-rewrite（人味电影感故事改写）

把已有故事改写为有七情六欲、有人味、有电影感的中文叙事；对白尤其不能有 AI 味。

## 文件结构

- `SKILL.md` —— 主文件：触发词、改写流程（含“步骤0先读懂整个故事与人”）、三档改写、七情六欲 / 电影感 / 人的指纹 / 三遍检视、交付规则。
- `references/scene-story-character-bible.md` —— 场景·人物·关系·寄托手册。
- `references/emotion-and-cinema.md` —— 七情六欲、情绪与电影感的落地写法。
- `references/dialogue-human-voice.md` —— 对白去 AI 味（人物说话像人，不像朗读稿）。
- `references/human-texture-audit.md` —— 成稿前的人味审查表。
- `references/examples.md` —— 前后对照示例。

## 怎么使用

在 DeepSeek Harness / Claude Code / Codex 里直接点名即可，例如：

> 用 human-cinematic-story-rewrite 改写下面这个故事，改得更有电影感、更像人写的。

或直接贴原文，说一句“用「人味电影感故事改写」改一下”。

## 怎么更改

- 改**流程 / 触发 / 交付规则** → 编辑 `SKILL.md`。
- 改**具体写法细则** → 编辑 `references/` 下对应的文件。
- 改**示例** → 编辑 `references/examples.md`。
- 改完保存即生效；换客户端时让该客户端重新加载（重启或新开一个会话）。

## 边界

不承诺“保证通过 AI 检测”；目标是让文本更具体、有矛盾、有体温、有个人声音。
