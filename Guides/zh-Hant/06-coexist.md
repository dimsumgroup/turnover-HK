# TurnOver 與 VoiceOver

TurnOver 是 Mac 上除了 VoiceOver（旁白）之外的第二款螢幕閱讀器。就像在其他電腦上一樣，同一時間只有一個螢幕閱讀器發聲：TurnOver 開啟時，它會朗讀所有內容，而 VoiceOver 保持關閉；關閉 TurnOver 後，VoiceOver 會重新開啟。你可以自行決定要使用哪一款，以及何時切換。

## 使用體驗

- **Command Control 句號**可在任何地方關閉與開啟 TurnOver。TurnOver 啟動時會關閉 VoiceOver，結束時會重新開啟 VoiceOver，讓你絕不會陷入沒有語音的狀況。
- TurnOver 會自行朗讀密碼欄位與 macOS 的系統提示（密碼輸入、Touch ID、「允許」確認對話框）。你在密碼欄位輸入的內容絕不會被朗讀或記錄：每輸入一個字元只會聽到點擊聲或「星號」，絕不唸出字元本身。詳情請參閱[隱私權與安全性](privacy-and-security.html)。
- 如果 TurnOver 停止運作或卡住超過幾秒鐘，VoiceOver 會自動開啟，同時 TurnOver 會重新啟動。
- 不會更動 VoiceOver 的任何資料：其設定、語音與活動都會保持原樣。

## 將部分應用程式留給 VoiceOver

如果你覺得某個應用程式由 VoiceOver 朗讀比較順手，可以將它留給 VoiceOver，其餘仍由 TurnOver 朗讀。在該應用程式中按下 **Command Control Shift T**：VoiceOver 會接手該應用程式，且 TurnOver 下次也會記住你的選擇。再按一次相同的按鍵即可交還給 TurnOver。第一次按下時會自動開啟**各應用程式專屬閱讀器**（位於設定 > 螢幕閱讀器行為，日後也可在此關閉）。

交由 VoiceOver 朗讀的應用程式清單位於 TurnOver 選單的「工具」底下，你也可以從中移除項目。開啟「各應用程式專屬閱讀器」後，你還可以選擇運作模式：除指定的 VoiceOver 應用程式外皆由 TurnOver 朗讀（預設模式）、TurnOver 僅朗讀支援的應用程式，或全部由 VoiceOver 朗讀。

## 兩者自動切換

設定 > 螢幕閱讀器行為底下的**TurnOver 與 VoiceOver 切換**預設為開啟。開啟時，當其中一個閱讀器啟動，另一個就會關閉。關閉時，兩者各自獨立開關，互不影響，適合在 Parallels 等虛擬機器中使用 VoiceOver 朗讀的情況。無論設定為何，只要 VoiceOver 處於開啟狀態，TurnOver 都會保持安靜。

## CoExist 共存模式（實驗性功能）

CoExist 共存模式是較早期的運作方式，目前保留作為實驗性功能，預設關閉，除非你手動開啟（設定 > 螢幕閱讀器行為 > 實驗性功能）。變更此選項會重新啟動 TurnOver。此模式需要 macOS 14.2 或以上版本；在較舊版本上，TurnOver 會以一般方式運作。

### 由誰朗讀哪些應用程式

開啟共存模式後，VoiceOver 會持續保持開啟。TurnOver 朗讀指派給它的應用程式，VoiceOver 則朗讀其餘應用程式。在 TurnOver 朗讀的應用程式中，系統會在音訊層級將 VoiceOver 靜音，因此你只會聽到一個語音；在其他應用程式中，VoiceOver 則照常發聲。TurnOver 負責哪些應用程式取決於你選擇的模式（請參閱「將部分應用程式留給 VoiceOver」）。按 Command Control Shift T 可切換目前前景應用程式的閱讀器。

### 點字

只要共存模式處於開啟狀態，VoiceOver 會在所有應用程式中佔用你的點字顯示器。這段期間 TurnOver 完全不會驅動點字顯示器，因此即使在 TurnOver 朗讀的應用程式中，也不會有 TurnOver 的點字輸出。如果你需要使用 TurnOver 的點字功能，請關閉共存模式並改用上述的切換模式。

### 提示、密碼與系統對話框

在 TurnOver 朗讀的應用程式中，TurnOver 會朗讀該應用程式本身的提示與密碼欄位，且你在密碼欄位輸入的字元絕不會被朗讀或記錄。在 VoiceOver 朗讀的應用程式中，則由 VoiceOver 朗讀。當 TurnOver 退讓給 VoiceOver 時，它對 macOS 系統提示（密碼、Touch ID、「允許」確認對話框）的監看仍會持續運作，因此遇到這類提示時你可能會同時聽到 TurnOver 與 VoiceOver 發聲，而需要實體按鍵確認的提示也可能需要實際按鍵。如果 macOS 在 VoiceOver 靜音時要求音訊權限，你可能暫時聽不到語音。

### TurnOver 選單

在 VoiceOver 朗讀的應用程式中，按下 **Command Control 逗號**，再按 **M**，即可開啟 TurnOver 選單。同一個指令層也支援按 S 開啟設定、按 T 切換閱讀器、按 D 切換直通模式，以及按 A 切換朗讀模式；按任何其他按鍵則會朗讀清單。其中部分指令（例如開啟選單）會暫時切換回 TurnOver，完成後再交還給 VoiceOver。在 VoiceOver 朗讀的應用程式中，該應用程式專屬的外掛指令不會出現在清單裡。

### 在 VoiceOver 朗讀時使用 NVDA 與 JAWS 按鍵

前往設定 > 鍵盤，開啟**在 VoiceOver 朗讀時也使用 NVDA 與 JAWS 按鍵**。在 NVDA 風格下按閱讀器修飾鍵加 N，或在 JAWS 風格下按閱讀器修飾鍵加 Control Shift J，即可開啟 TurnOver 選單。此時 VoiceOver 仍會繼續在該應用程式中發聲。

- **切換應用程式。**Option Tab 可開啟應用程式選擇器。當由 VoiceOver 主導時，可在 VoiceOver 的應用程式選擇器中挑選應用程式。若要使用 Mac 原生的應用程式切換器，按住 Command 並反覆按 Tab 至目標應用程式，再放開 Command。按住 Command 時加按 Shift 可反向切換。
- **編輯文字。**在一般文字編輯器中，Control C 複製、Control X 剪下、Control V 貼上、Control Z 復原，Control A 全選。Control 加左或右方向鍵可逐字詞移動。你慣用的 Command 快捷鍵同樣有效。終端機會保留原有的 Control 按鍵功能。瀏覽器與 Excel 則維持各自的 Home 與 End 鍵行為。
- **使用 Windows 快捷鍵。**左 Option 鍵可當作 Windows 鍵使用。Option 加字母的快捷鍵僅在 TurnOver 確認焦點位於非可編輯項目上時才會生效：Option E 開啟 Finder，Option R 開啟 Spotlight，Option B 移至狀態選單，Option T 移至 Dock。Control Shift Escape 開啟強制結束。Shift F10 與 Application 鍵可開啟快捷選單。
- **瀏覽網頁。**按 H 移至下一個標題，按 K 移至下一個連結，加按 Shift 則反向移動。在文字輸入欄位中，一般字母鍵照常輸入文字。按閱讀器修飾鍵加空白鍵可在瀏覽模式與焦點模式之間切換。當焦點位於文件本身時，按 Escape 可返回瀏覽模式。在 JAWS 風格下，按閱讀器修飾鍵加 Z 也有相同作用。按閱讀器修飾鍵加 Shift 空白鍵可獨立切換單鍵導覽開關。
- **使用瀏覽器快捷鍵。**按 Control L 移至網址列。原本 Windows 移至網址列的 Alt D 快捷鍵已移除。在瀏覽模式中，或當 TurnOver 確認焦點位於瀏覽器的非可編輯控制項時，F6 也可移至網址列，F5 重新載入，Control D 將頁面加入書籤，Control H 開啟瀏覽紀錄。Command D 則維持為瀏覽器原本的書籤快捷鍵。
- **使用 VoiceOver 選單。**當 VoiceOver 選單、轉輪或應用程式選擇器開啟時，請在該選單中使用方向鍵、Return、Escape 與字母鍵操作。VoiceOver 本身的快捷鍵（包括 VO M、VO D 與 VO Shift M）仍然有效。
- **辨識無法使用的指令。**低沉提示音表示該指令目前無法在此處使用。部分搜尋功能會用到 VoiceOver 的 AppleScript 控制設定。舉例來說，當 AppleScript 控制關閉時，指定層級的數字標題搜尋會改為尋找任意層級的標題。需要 TurnOver 自身檢視位置或文件緩衝區的指令，會在 TurnOver 朗讀該應用程式時運作。

在 NVDA 桌上型配置下，NVDA 鍵加上方向鍵可朗讀目前行，NVDA 鍵加下方向鍵可從 VoiceOver 游標處往下朗讀。加上方向鍵同時按 Shift 可聽取已選取的文字。按住 Control 與 NVDA 鍵並搭配方向鍵，可調整 VoiceOver 目前的語音設定或切換其他設定。NVDA 鍵加 End 可報讀應用程式的狀態列。

在 NVDA 桌上型配置下，按數字鍵盤 Clear 可在指令模式與數字輸入之間切換。於指令模式中，7、8、9 用於行瀏覽，4、5、6 用於字詞瀏覽，1、2、3 用於字元瀏覽。若尚未設定 Insert 鍵，可按住數字鍵盤 0 作為閱讀器修飾鍵。JAWS 桌上型數字鍵盤則使用自身的配置。JAWS 鍵加數字鍵盤 7 或 9 可朗讀行首至插入點，或插入點至行尾。在支援的編輯器中，JAWS 鍵加 Shift J 或 Shift L 具有相同功能。快速連按兩次相同指令可逐字拼讀最多 500 個字元，同時編輯器內容與插入點位置保持不變。

在兩種筆電版配置下，數字鍵盤預設皆用於輸入數字。若已將 Insert 設為閱讀器修飾鍵，請按數字鍵盤 Clear，直到聽到「數字鍵盤指令」，即可在本次共存模式工作階段中啟用 NVDA 數字鍵盤配置。再按 Clear 可切回數字輸入。實體鍵盤上同時按下 Control 與 Option 仍會觸發 VoiceOver 本身的指令。

上一個與下一個字元、筆電版語速調整、頁面檢視、滑鼠追蹤、語音靜音與音訊閃避等功能，皆需開啟 VoiceOver 的 AppleScript 控制。
