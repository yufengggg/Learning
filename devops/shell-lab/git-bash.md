---
type: Learning
belongs_to: "[[devops/devops-基礎訓練與-gitops-實作計畫]]"
---

# Git Bash

## 常用指令

| 指令 | 用途 |
| --- | --- |
| `pwd` | 顯示目前所在的目錄 |
| `cd 路徑` | 切換目錄，`cd ..` 回到上一層 |
| `ls -l` | 列出檔案及其詳細資訊 |
| `mkdir -p 目錄` | 建立目錄，必要時一併建立上層目錄 |
| `cat 檔案` | 顯示檔案內容 |
| `printf` | 按指定格式輸出文字 |
| `>`、`>>` | 將輸出寫入檔案，分別用於覆寫與附加 |

## 常見路徑寫法

| 寫法 | 意思 | 例子 |
| --- | --- | --- |
| `.` | 目前目錄 | `ls .` 列出目前目錄的內容，`./status.txt` 指向目前目錄的檔案。 |
| `..` | 上一層目錄 | 從 `shell-lab` 執行 `cd ..` 會進到 `devops`。 |
| `~` | 家目錄 | `cd ~` 回到家目錄，`~/notes` 指向家目錄底下的 `notes`。 |

從 `shell-lab` 執行 `ls .` 和 `ls ..`，比較列出的內容。接著用 `cd ..` 往上一層，再用 `cd ./shell-lab` 回到練習目錄。每次切換後用 `pwd` 確認位置。

用 `printf '%s\n' ~ \~` 比較兩種寫法。第一行顯示家目錄，第二行顯示字面上的 `~`，因為反斜線會阻止 Bash 展開它。

## 1. 進入練習資料夾

```bash
cd "/c/Users/amy12/Documents/Learning/devops/shell-lab"
pwd
```

Git Bash 用 `/c/` 表示 Windows 的 C 槽。確認 `pwd` 顯示的路徑以 `/devops/shell-lab` 結尾，再執行後面的寫入指令。

## 2. 設定變數並印出它

```bash
service="demo web"
printf 'service=%s\n' "$service"
```

`service="demo web"` 把文字存進變數，等號兩側不加空格。`"$service"` 取出變數的值，雙引號讓含空格的文字成為一個參數。`%s` 放入文字，`\n` 換行。

預期輸出

```text
service=demo web
```

## 3. 寫入檔案並附加一行

```bash
printf 'service=%s\n' "$service" > status.txt
printf 'status=ready\n' >> status.txt
ls -l status.txt
cat status.txt
```

`>` 建立或覆寫 `status.txt`，`>>` 把內容加到檔案末尾。`ls -l` 確認檔案存在，`cat` 顯示內容。

預期的 `cat` 輸出

```text
service=demo web
status=ready
```

## 4. 驗證覆寫

先預測檔案會剩下幾行，再執行下列指令。

```bash
printf 'status=stopped\n' > status.txt
cat status.txt
```

`>` 會覆寫上一步的兩行，預期只剩一行。

```text
status=stopped
```

## 驗收清單

- [ ] `pwd` 顯示目前在 `devops/shell-lab`。
- [ ] 第 2 步印出 `service=demo web`，中間的空格仍在。
- [ ] 第 3 步的 `cat` 顯示兩行，第二行是 `status=ready`。
- [ ] 第 4 步的 `cat` 只顯示 `status=stopped`。
- [ ] 能預測從第 3 步的兩行狀態出發，把第 4 步改用 `>>` 時會得到三行。
