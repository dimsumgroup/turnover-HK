# TurnOver（繁體中文版）

[English README](README.en.md) · [繁體中文使用指南](Guides/zh-Hant/index.md)

TurnOver 是一款免費、開源的 macOS 螢幕閱讀器，專為與 VoiceOver（旁白）並肩運作而設計。本倉庫為繁體中文版（`zh-Hant`），完整翻譯了程式介面、語音播報、權限說明以及全部使用者指南，並提供一鍵 macOS 編譯打包腳本與 GitHub Actions 自動編譯流程。

與 VoiceOver 同時使用時，TurnOver 會負責朗讀您交給它的應用程式，其餘 Mac 介面則繼續交由 VoiceOver 處理。您可以隨時為前景應用程式切換閱讀器，TurnOver 會記住您的選擇。TurnOver 也可以獨自朗讀整個 Mac，並在結束時自動重新開啟 VoiceOver。

TurnOver 最初是為了在 Microsoft Word 中順暢寫作而誕生，並內建 **VoiceOver**、**NVDA** 與 **JAWS** 三種鍵盤風格，您可直接在程式內自由切換。

## 關於此專案

TurnOver 是由一位視障開發者（Oliver Kennett）在業餘時間打造、並以 GNU GPL 授權免費釋出的開源專案。本分支（`dimsumgroup/turnover-HK`）在此基礎上加入完整的繁體中文（`zh-Hant`）本地化與 macOS 自動化編譯打包支援。

- **按現狀提供（as-is）**：不附帶保固或支援承諾。
- **歡迎回報與貢獻**：詳見 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 贊助原作者

如果 TurnOver 對您有所幫助，並希望支持原作者的維護成本，可透過 [Ko-fi](https://ko-fi.com/oliverkennett) 單次或每月小額贊助（不需帳號）；您亦可從 TurnOver 選單中的「支持 TurnOver」開啟。

## 下載與安裝（macOS）

支援 **macOS 14 或以上版本**（相容 **Apple Silicon M 系列**與 **Intel** Mac）。

### 方法一：從 GitHub Actions 或 Releases 下載編譯好的 Mac 執行檔
1. 前往本倉庫的 [GitHub Actions](../../actions)（最新一次成功的 `Build and Package macOS App` 執行紀錄中的 `TurnOver-macOS-zh-Hant` Artifact）或 [Releases 頁面](../../releases)。
2. 下載 `.dmg`（或 `.zip`）安裝檔。
3. 開啟 `.dmg`，將 `TurnOver.app` 拖曳至「應用程式（Applications）」資料夾。
4. 由於 GitHub Actions 產出的檔案使用臨時簽署（ad-hoc signing），首次開啟前請在終端機執行一次解除隔離屬性：
   ```bash
   xattr -cr /Applications/TurnOver.app
   ```
5. 開啟 `TurnOver.app`，歡迎視窗會引導您授予 macOS 的兩項權限：**輔助使用（Accessibility）** 與 **輸入監控（Input Monitoring）**。

> **語系切換說明**：當您的 Mac 系統語言設定為繁體中文（香港／台灣／澳門，即 `zh-Hant`）時，TurnOver 會自動顯示並朗讀繁體中文，且內建說明書也會自動開啟繁體中文版。

### 必記的兩個快捷鍵

- **Command + Control + 逗號（,）**（TurnOver 指令層）：進入所有功能的入口。接著按 `M` 開啟選單、`S` 開啟設定、`T` 切換目前前景應用程式改由 TurnOver 或 VoiceOver 朗讀、`H` 開啟繁體中文使用指南。按其他任意鍵可聽取完整指令列表。
- **Command + Control + 句號（.）**：在任何畫面隨時開啟或關閉 TurnOver。

## 繁體中文使用指南

完整的使用者說明文件已全部翻譯並收錄於 [`Guides/zh-Hant/`](Guides/zh-Hant/index.md)：

- [快速入門：如何使用 TurnOver](Guides/zh-Hant/00-how-to-use-turnover.md)
- [開始使用](Guides/zh-Hant/01-getting-started.md)
- [TurnOver 指令層](Guides/zh-Hant/02-the-turnover-layer.md)
- [閱讀與全部朗讀](Guides/zh-Hant/03-reading-and-say-all.md)
- [支援的應用程式](Guides/zh-Hant/04-the-apps.md)
- [鍵盤風格（VoiceOver、NVDA、JAWS）](Guides/zh-Hant/05-keyboard-styles.md)
- [與 VoiceOver 共存模式（CoExist）](Guides/zh-Hant/06-coexist.md)
- [疑難排解與意見回饋](Guides/zh-Hant/07-troubleshooting-and-feedback.md)
- [隱私權與安全性](Guides/zh-Hant/08-privacy-and-security.md)
- [VoiceOver 風格完整按鍵參考](Guides/zh-Hant/09-keys-voiceover.md)
- [NVDA 風格完整按鍵參考](Guides/zh-Hant/10-keys-nvda.md)
- [JAWS 風格完整按鍵參考](Guides/zh-Hant/11-keys-jaws.md)
- [外掛程式（Plugins）](Guides/zh-Hant/12-plugins.md)
- [協助改善 TurnOver](Guides/zh-Hant/13-helping-turnover.md)

App 內建的純文字使用指南（`Resources/TurnOver Guide zh-Hant.txt`）亦由上述 Markdown 指南自動產生，按 `Command + Control + 逗號` 再按 `H` 即可隨時開啟。

## 自行編譯（macOS）

在自己的 Mac 上編譯需要安裝 **Xcode 27（macOS 27 SDK）**（僅安裝 Command Line Tools 不足），編譯完成的應用程式可於 macOS 14 或以上版本執行。

### 使用一鍵編譯與打包腳本（`build-mac.sh`）

```bash
git clone https://github.com/dimsumgroup/turnover-HK.git
cd turnover-HK

# 編譯目前架構（例如 Apple Silicon）並輸出 .dmg 與 .zip 至 ./dist/
./build-mac.sh --strip

# 編譯通用二進位檔（Apple Silicon + Intel）並輸出至 ./dist/
./build-mac.sh --universal --strip
```

腳本會自動執行單元測試、編譯繁體中文語系資源（`zh-Hant.lproj`）、組裝 `TurnOver.app`（並停用上游更新來源以免誤覆蓋繁體中文版），最後於 `dist/` 目錄產生 `.dmg`、`.zip` 及 `SHA256SUMS.txt`。

### 直接編譯並安裝到本機（`build.sh`）

```bash
# 僅編譯與執行測試（結果位於 ~/Library/Developer/TurnOver/build/）
./build.sh --no-install

# 編譯、測試並安裝至 /Applications 後重新啟動
./build.sh
```

> **提示**：請勿使用 `swift run turnover` 直接執行。TurnOver 需要完整的 `.app` 套件結構（`Info.plist`、語系資源、內嵌輔助工具與程式碼簽署），裸執行檔無法正確取得系統權限。

## GitHub Actions 自動編譯

本倉庫已設定 [`.github/workflows/build.yml`](.github/workflows/build.yml)：

- 每次推送到 `main` 分支時，會自動在 `xcode-27` macOS 環境中編譯通用二進位檔（Apple Silicon + Intel）、執行完整單元測試、驗證繁體中文語系與文件，並將 `.dmg`、`.zip` 與 `SHA256SUMS.txt` 上傳為 **Artifacts**。
- 推送 `v*` 版本標籤，或在 GitHub Actions 頁面手動觸發 `workflow_dispatch` 並勾選建立 Release 時，會自動發佈 **GitHub Release** 並附上 Mac 安裝檔。

## 回報問題

請透過 [Issues 頁面](../../issues/new/choose) 回報問題，並說明操作步驟、實際結果與預期行為。TurnOver 選單內的「傳送意見回饋」亦可協助匯出診斷報告（日誌永不記錄您的輸入內容）。

## 開發者文件

技術架構與開發文件請參閱（英文原版）：

- [Sources/README.md](Sources/README.md)：程式碼結構總覽
- [Sources/Apps/README.md](Sources/Apps/README.md)：應用程式模組索引
- [docs/HOW-A-KEY-BECOMES-SPEECH.md](docs/HOW-A-KEY-BECOMES-SPEECH.md)：按鍵到語音的完整流程
- [ARCHITECTURE.md](ARCHITECTURE.md)、[TESTING.md](TESTING.md)、[PATTERNS.md](PATTERNS.md)、[MODULE-GUIDE.md](MODULE-GUIDE.md)、[PLUGIN-GUIDE.md](PLUGIN-GUIDE.md)

## 授權條款

TurnOver 為自由軟體，採用 [GNU General Public License v3.0 或更新版本](LICENSE) 授權。版權所有 © 2026 Oliver Kennett 及貢獻者。詳見 [NOTICE.md](NOTICE.md)。
