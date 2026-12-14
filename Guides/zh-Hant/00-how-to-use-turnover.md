# 如何使用 TurnOver

TurnOver 是一款為 Mac 打造的螢幕閱讀器：它是 VoiceOver（旁白）之外的另一項選擇，而非 VoiceOver 的附加元件。TurnOver 開啟時，會以自己的語音和你熟悉的按鍵朗讀所有內容，包括密碼欄位與 macOS 的系統提示，此時 VoiceOver 會保持關閉。關閉 TurnOver 後，VoiceOver 就會重新開啟。如果你希望某些應用程式繼續交由 VoiceOver 朗讀，也可以做到：請參閱下方的「將部分應用程式留給 VoiceOver」。
本頁為快速導覽，每個小節都附有詳細指南的連結。

## 需要記住的三件事

1. **Command Control 逗號**是進入 TurnOver 所有功能的入口：按下後，聽到「TurnOver」，再按一個字母。按 M 開啟 TurnOver 選單，S 開啟設定視窗，K 切換鍵盤風格，H 開啟這些指南。按任何其他按鍵則會朗讀完整清單。**Command Control M** 可一次直接開啟選單。選單內容簡潔：此應用程式、設定、按鍵、工具、說明、支持 TurnOver、結束。所有設定都集中在設定視窗中，各個分區排列在側邊。
2. **Command Control 句號**可在任何地方關閉與開啟 TurnOver。關閉時，VoiceOver 會照常朗讀。
3. 如果 TurnOver 沒有回應，VoiceOver 會在幾秒內自動開啟，而 TurnOver 也會重新啟動。

其餘操作都沿用你原本熟悉的螢幕閱讀器按鍵。請參閱[TurnOver 指令層](the-turnover-layer.html)。

## 將部分應用程式留給 VoiceOver

如果你覺得某些應用程式用 VoiceOver 朗讀效果更好，可以將該應用程式留給 VoiceOver，其餘仍交由 TurnOver 朗讀。在該應用程式中按下 **Command Control Shift T**：VoiceOver 會接手朗讀，而 TurnOver 會記住你的選擇。再按一次相同的按鍵即可交還給 TurnOver。

第一次按下時會開啟**各應用程式專屬閱讀器**（設定 > 螢幕閱讀器行為）。交由 VoiceOver 朗讀的應用程式清單位於 TurnOver 選單的「工具」底下。詳情請參閱[TurnOver 與 VoiceOver](coexist.html)。

## 選擇你的按鍵

TurnOver 支援三種螢幕閱讀器的按鍵配置。按下 Command Control 逗號，再按 K，重複操作直到聽到你要的風格：

- **VoiceOver 按鍵**（Mac 風格）。[所有按鍵](keys-voiceover.html)。VO 鍵為同時按下 Control 與 Option（或使用 Caps Lock）；VO 加方向鍵移動，VO 空白鍵點擊，VO Shift 下方向鍵進入項目，VO U 開啟轉輪。
- **NVDA 按鍵**（Windows 風格）。[所有按鍵](keys-nvda.html)。Caps Lock 為 NVDA 鍵；Caps Lock L 朗讀目前行，Caps Lock A 朗讀至結尾，Caps Lock F7 列出連結與標題，在網頁上按 H 與 K 可依標題與連結跳轉。
- **JAWS 按鍵**。[所有按鍵](keys-jaws.html)。採用 JAWS 筆電版配置：Caps Lock U、I 與 O 朗讀行，J、K 與 L 朗讀字詞，Caps Lock Z 切換虛擬游標，Caps Lock F6 與 F7 列出標題與連結清單。

鍵盤風格只會改變你按下的按鍵，不會改變 TurnOver 的功能。[鍵盤風格](keyboard-styles.html)說明三種風格的差異，以及它們如何對應到 Mac 鍵盤。

## 閱讀

使用方向鍵瀏覽文字、文件、網頁與訊息；全部朗讀會一路朗讀到結尾，並停在你中斷的位置。在網頁或訊息中，單一字母鍵可依標題、連結、按鈕或表單欄位跳轉，按 Return 或空白鍵即可啟用。請參閱[閱讀與全部朗讀](reading-and-say-all.html)。

## 應用程式

TurnOver 可以朗讀每一個應用程式。針對大家最常用的應用程式，它還加入專屬按鍵與閱讀方式：郵件、訊息與 WhatsApp、Word 與 Excel、Safari、音樂、Podcast、行事曆、Pages、Numbers、Keynote、終端機、Steam 等等。各應用程式的專屬按鍵列於按鍵參考頁的末尾，並於[應用程式](the-apps.html)中說明。如果某個應用程式由 VoiceOver 處理得更好，隨時可以按 Command Control Shift T 留給 VoiceOver。

## 當某個畫面朗讀效果不佳時

- **螢幕辨識**（Command Control 逗號，再按 R）會直接從畫面影像讀取視窗內容，適用於未向 Mac 提供任何視窗資訊的應用程式。
- **外掛程式**可以教 TurnOver 認識應用程式：物件名稱、專屬按鍵、該朗讀什麼內容。任何人都能以資料格式撰寫並分享外掛，不需要寫程式。請參閱[外掛程式](plugins.html)。
- **將應用程式交給 VoiceOver**，按下 Command Control Shift T 即可。

## 說明與問題回報

- **鍵盤說明：**開啟 TurnOver 選單 > 按鍵 > 鍵盤說明：按下任何按鍵都會唸出其功能，而不實際執行。
- **目前位置的所有快捷鍵：**按下 Command Control 逗號，再按斜線，即可在清單中查看目前位置可用的按鍵。
- **遇到問題：**請參閱[疑難排解與意見回饋](troubleshooting-and-feedback.html)。問題回報會透過 GitHub 進行，讓所有人都能檢視並協助處理。
- **TurnOver 如何處理你的資料：**請參閱[隱私權與安全性](privacy-and-security.html)。

TurnOver 是免費且開源的軟體，由開發者在業餘時間製作。原始碼、外掛程式與參與協助的方式都位於 github.com/TurnOver-For-Mac/turnover。
