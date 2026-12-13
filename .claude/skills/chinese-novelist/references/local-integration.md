# Chinese Novelist 本机接入

本文件优先于上游流程中的默认行为，适用于 Codex 与 Claude Code。

- 直接使用当前助手及用户已有订阅完成文字创作。不配置、索取或使用按量付费 API、第三方中转站、Base URL 或 API key；不修改模型供应商配置。
- 默认 serial：由当前助手逐章写作、检查并修复。串行模式的第四阶段由当前助手处理，不创建 worker；仅在用户明确选择并行且宿主支持时使用子代理。安装技能不代表授权派子代理。
- 不自动启动小说书房、服务器或浏览器。仅当用户明确要求查看本地书房时运行自带入口，绑定 127.0.0.1；无需 npm/pip 安装。Windows 后台进程须隐藏窗口。
- 创作范围以用户本次要求为准：只要大纲、单章或局部修改时，不强制写完整本。用户可随时暂停、纠正或改方向；持续工作时正常汇报进度。
- 先复用用户已回答的题材、人设、原稿、世界观与选择，只有确实缺少的关键条件才提问。不强行改变已确认剧情。
- {skillBaseDir} 是当前 SKILL.md 所在目录，不是作品目录。作品只写到用户项目的新目录；安装目录只读，不覆盖已有原稿。迁移旧摘要须先备份，保留原始内容。
- 上游 Edit/Write/Bash/AskUserQuestion 等工具名按宿主实际能力适配。Codex 用可用的补丁/文件工具，Claude Code 用其实际文件工具；不存在的能力不伪装执行。
- Node.js 已在本机提供。字数检查与项目校验使用自带 Node 脚本，不安装依赖。注意 validate_project.mjs 会回写项目写作计划，并非只读；仅对当前授权的作品运行。
- 字数达标不代表文学质量通过：仍须检查人物、因果、视角、承接和文风，不虚报完稿。
- 中文回复。写作方法是参考，安静场景也可以推进人物关系，不机械地给每章塞反转。

## 与已有技能分工

完整中文小说的规划、逐章写作和断点续写以 chinese-novelist 为主。局部描写、战斗、心理和对白技巧按需用 novel-writing；宏观结构诊断用 story-structure-architect；人物弧线和对白分别用 character-arc、dialogue。不循环加载整套资料。

## 来源

- 上游：https://github.com/PenglongHuang/chinese-novelist-skill
- 固定提交：15b6100ceb38b0cda3c0b8fc8934fa68da520cc7
- 授权：MIT，保留 LICENSE 与 scripts/visual/THIRD_PARTY.md 及 vendor 许可。
- 本机只安装技能、参考及自带脚本；不安装 npm/Python 包，不设置账号、密钥、MCP 或后台自动任务。README 广告及宣传图片不安装。
