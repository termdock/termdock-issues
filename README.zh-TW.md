<div align="center">

# Termdock

**多台電腦，一個 AI 團隊。**

把 Claude Code、Codex 和你常用的 AI 工具連起來。讓 AI 互相派工，多台電腦各自執行，離開桌機也能用手機接著操作。

免費使用 · 支援 macOS、Windows · 沿用自己的 AI 帳號

**語言**: [English](README.md) | 繁體中文 | [日本語](README.ja.md)

[下載](https://github.com/termdock/termdock-issues/releases/latest) • [文件](https://termdock.com/docs) • [回報問題](https://github.com/termdock/termdock-issues/issues) • [討論區](https://github.com/termdock/termdock-issues/discussions)

</div>

---

> **這個儲存庫的用途**：下載發行版本、回報問題及參與討論。Termdock 應用程式的主要開發在私有儲存庫進行。

## 下一站：Termdock 2.0

**2.0 正在開發。** 桌面 App 會從 Electron 換成用 Rust 寫、直接用 GPU 繪製的原生程式，目標是更輕、開得更快。

- **終端照跑。** 終端現在就跑在 Rust 寫的背景服務裡。照目前的規劃，2.0 會跟平常更新一樣，直接蓋過去裝就好。
- **編輯器會變簡單。** 定位是看檔案和小改幾行。
- **2.0 會拿掉 Browser Panel。** 用手機和瀏覽器操作終端的功能會留著。
- **1.30 是最後一個有新功能的 1.x。** 2.0 推出之前，1.x 只做修正。

還沒有發佈日期。進度請看[路線圖](https://github.com/termdock/termdock-issues/issues/66)和 [Rust 遷移](https://github.com/termdock/termdock-issues/issues/67)。

---

## 展示

[**直接在瀏覽器試玩**](https://termdock.com/zh#product-demo)，不用安裝。

---

## 什麼是 Termdock？

Termdock 把終端機、AI 工作階段、遠端工作區和 Git 審查放進同一個桌面應用程式。你可以使用自己安裝的 AI 工具與帳號，模型服務的訂閱費用另計；工作區的背景、主題與字型也能自訂。

### 為什麼選擇 Termdock？

- **讓 AI 接手，不用你一直傳話**：Claude Code 寫完，交給 Codex 檢查。AI 能開終端、派工、讀取回覆，再把結果交回來。
- **電腦連起來，各自出力**：把筆電和其他電腦連上，讓 AI 在專案所在的機器執行。從同一個工作區安排任務、跟進結果。
- **出門後，手機接著做**：切換終端、輸入指令、回覆 AI。直接用手機瀏覽器操作，不用另外安裝 App。
- **工作不中斷**：本機和配對電腦的終端由背景服務持有，關掉或更新 Termdock 都會繼續跑，主機保持開機與登入就好。SSH 終端會隨 App 結束。
- **提交前先檢查**：查看 Git 差異，再用程式碼圖看 AI 改到的程式有誰在呼叫。
- **畫面由你決定**：主題、字型和背景圖片都能換。
- **資料留在你自己的電腦**：沒有遙測，也沒有 Termdock 的伺服器。程式碼、終端輸出和設定都只存在你自己的電腦上。

---

## 開始使用

1. [下載最新發行版本](https://github.com/termdock/termdock-issues/releases/latest)，安裝 macOS 或 Windows 版本。
2. 安裝並登入想使用的 AI CLI 工具。Termdock 不包含這些工具的帳號或訂閱。
3. 開啟專案資料夾作為工作區，建立終端機後啟動 AI。詳見[入門指南](https://termdock.com/docs/getting-started/zh)。

各版本的變更請查看[最新發行說明](https://github.com/termdock/termdock-issues/releases/latest)。

---

## 隱私

- **我們不會讀你的任何程式碼。** Termdock 只在你自己的電腦上讀檔案，用來做搜尋、程式碼圖這些功能。你的程式碼、終端輸出、prompt 和帳號資料，一樣都不會傳到我們這邊。
- **沒有遙測。** 不做使用分析、不追蹤操作，當掉也不會上傳。當機紀錄和診斷報告都留在你的電腦，除非你自己拿出來分享。
- **我們沒有伺服器。** 我們沒有任何收集或保存使用者資料的伺服器。Termdock 只會從 GitHub 下載公開檔案：app 更新、skill 更新和模型價格表。

---

## 1.30 更新重點

**原本的 AST 程式碼索引，這版更強了。** agent 問一次，原始碼、誰在呼叫、相關測試就一起回來。

- **問一句，答案就齊了。** agent 用一句話問，原始碼、呼叫的地方和相關測試會一起回來。
- **Code Graph 省下大把記憶體。** Code Graph MCP 伺服器改寫成輕巧的原生程式，在 Apple 晶片的 Mac 上從大約 500 MiB 降到 26.5 MiB。
- **點錯連結，不會再整個卡住。** 在很大的資料夾裡點到不存在的路徑，打字最久要等的時間從 44.2 秒降到 0.1 秒。
- **還沒存的修改更安全。** 打幾個字就馬上關檔案，現在一定會先問你要不要存。

**1.30.1** 大幅減少寫入硬碟的量：agent 對話的紀錄有新內容才存檔。請看 [1.30.1 發行說明](https://github.com/termdock/termdock-issues/releases/tag/v1.30.1)。

完整內容和更新前的注意事項，請看[發行說明](https://github.com/termdock/termdock-issues/releases/tag/v1.30.0)。

---

## 螢幕截圖

*截自 [termdock.com](https://termdock.com) 的互動展示，專案內容是範例。*

<div align="center">

### 多個 agent 並行
*Claude Code、Codex 和 Antigravity CLI 在同一個視窗裡同時開工*

![Termdock 的四個終端 pane，分別執行 Claude Code、Codex 與 Antigravity CLI](images/parallel-agents.jpg)

### Agent 交接
*Claude Code 修完 bug 交給 Codex 審查，審查意見回到同一個工作區*

![Claude Code 把審查工作交給另一個 Termdock pane 裡的 Codex](images/agent-handoff.jpg)

### 遠端電腦
*同一個工作區，終端跑在 Windows 電腦和另一台 Mac 上*

![Termdock 同時顯示兩台遠端電腦與本機的終端](images/remote-machines.jpg)

### Git 審查
*左右對照的 diff，旁邊就是 Git 線圖和改動的檔案*

![Termdock 的 Git 審查畫面，含左右對照 diff、Git 線圖與檔案清單](images/git-review.jpg)

### 外觀
*背景、模糊、遮罩和終端字型都能換*

![終端背後放了自訂背景圖的 Termdock](images/appearance.jpg)

</div>

---

## 功能特色

### 執行 Claude Code、Codex 等 AI 工具

在受管理的終端工作階段執行 **Claude Code、Codex、Antigravity CLI（agy）、OpenCode 與 GitLab Duo**。其他命令列工具也能在終端機執行；各 AI 的專屬整合功能可能不同。

- **Agent Workstream**：設定支援的 AI 工具 hooks 後，可在桌面面板處理權限請求、問題與計畫。設定方式見 [CLI 指南](https://termdock.com/docs/cli/zh)。
- **Terminal API** — 給 agent 與腳本的本地 HTTP API：建立、操控、讀取終端 session（含 headless）、SSE 即時串流輸出、service token 認證與速率限制。[API 文件](https://termdock.com/docs/terminal-api)
- **`termdock` CLI**：macOS 和 Windows 都能從設定安裝命令列工具，用 shell 腳本建立、接上及追蹤工作階段。
- **語音輸入**（Whisper）、**AI 生成 commit 訊息**（BYOK）、可安裝的 **Claude Code Skills** 教 Claude Code 操作 Termdock 的 AST 與 Terminal API

### 畫面由你作主

程式碼可以讓 agent 寫，但你一天盯八小時的畫面是你的。**把你想放的圖放到終端機背後** — Termdock 會從圖片本身的色調生成可讀性遮罩，文字清晰、圖也看得見。

- **動態主題系統** — 深色、淺色模式與各主題強調色貫穿整個應用程式
- **自訂終端字型** — 包含系統位置以外的自訂字型搜尋路徑
- **半透明玻璃外框** — 終端 pane 與 pane 內檔案檢視器視覺統一
- **Discord Rich Presence** — 在 Discord 狀態顯示 Termdock 活動

### 快到底、省到底的終端機

Agent 的輸出像水庫洩洪。Termdock 用 **WebGL（GPU）** 畫終端，不用 DOM 一格一格排版。預設就是 WebGL，想換回 DOM 可以在設定裡切換。

- **工作階段持續執行**：主機保持開機與登入時，本機及 peer 終端可在 App 退出、當機或更新後繼續執行；SSH 終端會隨 App 結束。
- **分割視窗與分頁** — 水平分割（Cmd+D）、垂直分割（Cmd+Shift+D）、拖放排序、快速切換（Cmd+1–9）、子母畫面模式
- **Dock 停放** — 暫時不看的終端機拖進碼頭：不佔 pane、不進分頁列、通知照常累積，隨時撿回來
- **背景與 headless 終端機** — 長時間執行的 shell 保留完整畫面狀態，不需要可見 pane

### 輸出裡的路徑，每一條都點得到

Shell 整合（OSC 133）記錄每條指令的輸出範圍與工作目錄，輸出裡的檔案路徑直接可用：git diff 前綴自動清理、折行的長路徑正確重組、相對路徑依指令實際執行的目錄解析。

- **監聽 port 標籤** — workspace 內服務開了哪些 port，側邊欄即時顯示，不用再跑 `lsof`
- **環境偵測** — Termdock 知道每個 session 另一端是本機、SSH 還是容器

### 驗收 AI 寫的程式碼

Agent 說「做完了！」— Termdock 幫你查證。**Rust 原生索引管線**建出的 code graph 不只認得函式與 class，還認得你的 web framework，任何 diff 都能回推影響範圍。

- **Diff 影響分析** — git diff 映射到 code graph 回推受影響的呼叫端，agent 的改動實際碰到什麼，收下之前就知道
- **Framework 路由節點** — Express、Fastify、Koa、FastAPI、Flask 的路由成為 code graph 一等節點，route → handler → middleware 一路可追
- **Tree-sitter + LSP** 支援 **13+ 種語言** — JavaScript、TypeScript、Python、Rust、Go、C、C++、Java、Ruby、PHP、Swift 等
- **Code Graph MCP server** — 輕巧的原生程式，讓 Claude Code、Codex、Cursor 等相容 MCP 的工具問一次就拿到原始碼、呼叫端和測試

### 在工作的地方 Review Git

出貨 agent 的成果前的最後一關 — 不用跳去瀏覽器。Termdock 內建**視覺化 Git review 介面**：三欄式版面含 blame、跨檔跳轉、大檔案流暢處理。

- **Twin Focus** — 左右兩側對應 token 同步反白，改名改了哪些一眼對上
- **唯讀 merge / conflict review**、視覺化分支管理、配色跟著你的主題走

### 工作區，拖進來就開工

資料夾拖進 Termdock 就是一個 workspace。加上 tag，側邊欄與快速切換（Cmd+P）自動分組。

- **檔案在 pane 內預覽** — Markdown、程式碼、JSON/YAML/XML、PDF、圖片跟終端機共用同一個 grid、同一套分頁與拖放規則
- 功能完整的檔案總管、支援 `*`/`?` 萬用字元的模糊搜尋、Markdown 匯出 standalone HTML

### 跨機器工作

專案不會都在同一台電腦上。Termdock 把遠端工作區掛在本機工作區旁邊 — 同一個格線、同樣的分頁、同樣的快捷鍵。

- **區網配對遠端** — 同網段裝置自動互相發現；配對一次成為信任裝置，掛載共享工作區走端到端加密通道
- **SSH 遠端工作區（Beta）**：連線到可透過 SSH 存取的伺服器，在 Termdock 開啟遠端終端。SSH 終端會在 App 關閉時結束。
- **重新連線**：短暫斷線後可重新接上。背景終端要持續執行，主機須保持開機與登入。
- **Host 完全掌控** — 分享預設關閉，不安全的根目錄直接擋下，連入的 session 看得到、可個別終止

### 用手機或瀏覽器操作

在可信任的網路上配對手機或桌面瀏覽器後，可以查看本機終端輸出並送出輸入。瀏覽器連線使用 HTTP，請使用可信任網路；從外部連線時，需自行設定 Tailscale 等 VPN。瀏覽器不包含桌面的 Workstream 權限審核面板。[瀏覽器連線指南](https://termdock.com/docs/browser-access/zh)

也可以透過 **Telegram 或 Discord** 傳送終端輸入、讀取輸出、接收通知及取得截圖。[遠端控制指南](https://termdock.com/docs/remote-control/zh)

---

## 路線圖與發行版本

[公開路線圖](https://github.com/termdock/termdock-issues/issues/66)列出已完成的版本和接下來的計畫，包括 2.0。已推出的功能請以[發行說明](https://github.com/termdock/termdock-issues/releases)為準；想法與建議可到[討論區](https://github.com/termdock/termdock-issues/discussions)提出。

---

## 下載與安裝

### macOS — Homebrew（推薦）

```bash
brew tap termdock/termdock-issues https://github.com/termdock/termdock-issues
brew install --cask termdock
```

### 手動下載

**最新版本**: [點此下載](https://github.com/termdock/termdock-issues/releases/latest)

| 平台 | 檔案 |
|---|---|
| macOS（Apple Silicon，推薦） | `Termdock-x.x.x-arm64.dmg` |
| macOS（Intel） | `Termdock-x.x.x.dmg` |
| Windows | 最新發行版本中的 `.exe` 安裝檔 |
| Linux | 目前沒有公開安裝檔 |

**macOS 最低版本**：macOS 12.0 以上，支援 Intel 與 Apple Silicon。

**macOS 安裝步驟**
1. 下載對應你 Mac 的 DMG 檔案
2. 開啟 DMG 並將 Termdock 拖曳至應用程式資料夾
3. 如果 macOS 阻擋首次啟動，請先查看安全性訊息，確認下載來源後再決定是否允許。

**Windows 安裝步驟**：下載最新發行版本中的 `.exe` 安裝檔，執行並依照畫面提示完成安裝。

如果應用程式或終端機無法啟動，請在[回報問題](https://github.com/termdock/termdock-issues/issues)時提供 Termdock 版本、作業系統與錯誤資訊。

---

## 問題回報與功能建議

發現 bug 或有想法？我們很樂意聽到你的意見！

[**建立 Issue**](https://github.com/termdock/termdock-issues/issues) | [**開始討論**](https://github.com/termdock/termdock-issues/discussions)

### 回報前請確認

- 檢查問題是否已存在
- 嘗試最新版本
- 包含以下資訊：
  - 作業系統與版本（macOS / Windows）
  - Termdock 版本
  - 重現步驟
  - 錯誤日誌（若適用）

---

## 社群與支援

- **問題回報**: [GitHub Issues](https://github.com/termdock/termdock-issues/issues)
- **討論區**: [GitHub Discussions](https://github.com/termdock/termdock-issues/discussions)
- **文件**: [termdock.com/docs](https://termdock.com/docs)
- **官網**: [termdock.com](https://termdock.com)

---

## 接收更新通知

關注此 repository 以接收新版本通知：
1. 點擊上方 **Watch**
2. 選擇 **Custom** → **Releases**

---

<div align="center">

**Termdock — 程式碼讓 AI 寫，畫面永遠是你的**

給把工作交出去、品味留下來的開發者

[官網](https://termdock.com) • [下載](https://github.com/termdock/termdock-issues/releases/latest) • [文件](https://termdock.com/docs)

</div>
