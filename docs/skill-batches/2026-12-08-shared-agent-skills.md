# Instagram 技能清單（Codex + Claude Code）

這批採用上游安裝方式。技能檔與相依資源從各自上游取得，使用時依 T1 的技能規則。執行安裝需要 Node.js 22.20 以上與可存取 GitHub 的網路。

```powershell
# 在目標專案中預覽上游有哪些技能
& "C:/path/to/T1/scripts/install_shared_skills.ps1" -Name interface-design,better-typography -List

# 在同一個專案安裝到 Codex 和 Claude Code
& "C:/path/to/T1/scripts/install_shared_skills.ps1" -Name interface-design,better-typography
```

以實際 T1 路徑替換 `C:/path/to/T1`。在 T1 根目錄中可用 `./scripts/install_shared_skills.ps1`。加 `-Global` 可安裝到目前使用者的範圍。安裝保留上游的互動提示。腳本可指定多個名稱，逐個執行。

| 參數 | 上游 |
|---|---|
| `unslop` | [heydamir/unslop](https://github.com/heydamir/unslop) |
| `logo-design` | [kaankiziltug/logo-design-skill](https://github.com/kaankiziltug/logo-design-skill) |
| `pixelfx` | [patch-gg/pixelfx](https://github.com/patch-gg/pixelfx) |
| `100x-engineer` | [DeadInternetStudios/100x-engineer-skill](https://github.com/DeadInternetStudios/100x-engineer-skill) |
| `video-explainer` | [petergyang/video-explainer](https://github.com/petergyang/video-explainer) |
| `sprite-stacking` | [danielwh2/sprite-stacking](https://github.com/danielwh2/sprite-stacking) |
| `fast-anything` | [EL4CTEO/fast-anything](https://github.com/EL4CTEO/fast-anything) |
| `hyperframes` | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) |
| `hallmark` | [nutlope/hallmark](https://github.com/nutlope/hallmark) |
| `hue` | [dominikmartn/hue](https://github.com/dominikmartn/hue) |
| `interface-design` | [Dammyjay93/interface-design](https://github.com/Dammyjay93/interface-design) |
| `better-typography` | [jakubkrehel/skills](https://github.com/jakubkrehel/skills) |
| `extract-design-md` | [google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills) |
| `shadcn` | [shadcn-ui/ui](https://github.com/shadcn-ui/ui) |

- **介面**。現有 T1 已有 Impeccable、UI UX Pro Max、Taste Skill 和 Anthropic Frontend Design。做 SI GEO 的工具列與側欄可選 Interface Design。表格字級、單位與數值排版可選 Better Typography。要從前端原始碼整理設計規範時可選 Stitch 的 Extract DESIGN.md。
- **影片**。HyperFrames 用於 HTML 動畫。Video Explainer 用於短解說片。Remotion 已有 `python scripts/install_local.py --remotion`。
- **像素素材**。Sprite Stacking 用於從正交圖產生可旋轉的像素素材。pixelfx 用於像素動效，還需要依上游說明安裝 JavaScript 函式庫。
- **Graphify**。上游提供自己的安裝指令。在專案中依上游說明分別執行 `graphify claude install --project` 和 `graphify codex install --project`。[Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify)
- **Superpowers**。Claude Code 已有 T1 的市場設定。Codex 可使用 Superpowers 上游的 Codex 安裝說明。[obra/superpowers](https://github.com/obra/superpowers)
- **FreeLLMAPI** 是模型轉接服務。GitHub CLI、Python、FFmpeg、Gmail 和 Claude Code 裡的 Codex 外掛各有自己的設定方式。42 項貼文中其餘未具名的項目尚未逐一核對。

上游安裝工具文件見 [vercel-labs/skills](https://github.com/vercel-labs/skills)。技能的執行條件與授權以各上游為準。
