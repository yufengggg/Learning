---
type: Learning
related_to: "[[devops_roadmap]]"
belongs_to: "[[devops/shell-lab/git-bash]]"
---

# 12/23 Bash 腳本練習

今天用 **Git Bash** 寫一支 `read-file.sh`。把檔名傳給腳本，讀取檔案後再用結束碼確認結果。

## 1. 進入練習目錄

```bash
cd "/c/Users/amy12/Documents/Learning/devops/shell-lab"
pwd
ls -l bash-status.txt
```

`pwd` 確認目前在 `shell-lab`，`ls -l` 確認昨天的測試檔還在。如果找不到，可以用 `printf 'status=stopped\n' > bash-status.txt` 建一份。

## 2. 建立 read-file.sh

用編輯器在 `shell-lab` 新增 `read-file.sh`，貼上以下內容並儲存。若編輯器可選擇行尾格式，選 **LF**。

```bash
#!/usr/bin/env bash
cat -- "$1"
```

- `#!/usr/bin/env bash` 指定直接執行腳本時使用 Bash。本練習會用 `bash read-file.sh` 明確啟動 Bash。
- **`$1` 是傳給腳本的第一個參數。** 執行 `bash read-file.sh bash-status.txt` 時，`$1` 的值就是 `bash-status.txt`。
- `"$1"` 的雙引號讓含空格的檔名保持為一個參數。`--` 表示後面是檔名，即使檔名以 `-` 開頭也能正確處理。

### 行尾格式與 VS Code 設定

行尾格式決定編輯器用哪些看不見的字元表示換行。

- **LF** 使用一個換行字元 `\n`，是 Linux 和 Bash 腳本常用的格式。
- **CRLF** 使用兩個字元 `\r\n`，是 Windows 文字檔常見的格式。Bash 可能把多出的 `\r` 當成指令或檔名的一部分，造成執行錯誤。

在 VS Code 將 `read-file.sh` 存成 LF：

1. 開啟 `read-file.sh`，查看右下角狀態列上的 `CRLF` 或 `LF`。
2. 如果顯示 `CRLF`，點它並選擇 `LF`。如果已顯示 `LF`，直接進到下一步。
3. 按 `Ctrl+S` 儲存，確認右下角顯示 `LF`。

## 3. 測試成功與失敗

先傳入存在的檔案，再查結束碼。

```bash
bash read-file.sh bash-status.txt
echo $?
```

預期先看到檔案內容，例如 `status=stopped`，再看到 `0`。

再傳入一個確定不存在的檔名。

```bash
bash read-file.sh day23-missing.txt
echo $?
```

預期先看到找不到檔案的錯誤，再看到非 `0` 的數字，通常是 `1`。

**`$?` 是上一個指令的結束碼，`echo $?` 會把它印出來。** 這支腳本的最後一個指令是 `cat`，因此腳本會回傳 `cat` 的結束碼。執行腳本後要立刻查詢。如果中間先跑了 `pwd`，讀到的就是 `pwd` 的結束碼。

### 用 echo 和 printf 查看結束碼

| 指令 | 用途 | 換行方式 |
| --- | --- | --- |
| `echo $?` | 快速顯示結束碼 | 預設在輸出後換行 |
| `printf 'exit=%d\n' "$?"` | 按指定格式輸出，`%d` 放入整數結束碼 | `\n` 指定換行 |

以存在的 `bash-status.txt` 為例，第一種寫法會在檔案內容後印出 `0`，第二種會印出 `exit=0`。

```bash
bash read-file.sh bash-status.txt
echo $?

bash read-file.sh bash-status.txt
printf 'exit=%d\n' "$?"
```

每次查看前都重跑腳本。如果直接在 `echo $?` 後執行 `printf`，`printf` 取得的是 `echo` 的結束碼。

## 驗收清單

- [ ] 傳入 `bash-status.txt` 時看得到檔案內容，立刻執行 `echo $?` 得到 `0`。
- [ ] 傳入不存在的檔名時看得到錯誤訊息，立刻執行 `echo $?` 得到非 `0`。
- [ ] 能解釋 `$1` 代表哪個參數，以及為什麼要在腳本執行後立刻查 `$?`。

## 沒傳檔名時顯示用法

在 `read-file.sh` 的 `cat -- "$1"` 前加上參數檢查。完整腳本如下。

```bash
#!/usr/bin/env bash

if [ "$#" -eq 0 ]; then
    printf 'Usage: bash read-file.sh FILE\n' >&2
    exit 2
fi

cat -- "$1"
```

- `if [ "$#" -eq 0 ]; then` 檢查是否沒有傳入參數。`$#` 是腳本收到的參數個數，`-eq` 比較兩個整數是否相等。條件成立才執行 `then` 裡的指令。
- `printf 'Usage: bash read-file.sh FILE\n' >&2` 印出用法。`>&2` 把這行的輸出導向標準錯誤（檔案描述符 `2`）。在終端機通常仍會看到這行提示。
- `exit 2` 立即結束腳本並回傳 `2`。這支腳本用 `2` 表示缺少參數，後面的 `cat` 不會執行。
- `fi` 結束 `if` 區塊。有傳入檔名時，腳本會繼續執行 `cat -- "$1"`，由 `cat` 讀取檔案並回報結果。

### 分辨標準錯誤與結束碼

| 寫法 | 作用 |
| --- | --- |
| `>&2` | 把這條指令原本送到標準輸出（stdout，編號 `1`）的文字改送到標準錯誤（stderr，編號 `2`）。 |
| `exit 2` | 結束腳本，將結束碼 `2` 回傳給呼叫它的 Shell。 |

兩個 `2` 的用途不同。`>&2` 的 `2` 是輸出通道的編號，`exit 2` 的 `2` 是腳本選擇回報的執行結果。

完成上面的加練腳本後，在 Git Bash 執行以下指令。`>` 會建立或覆寫 `result.txt`，請在練習目錄操作。

```bash
bash read-file.sh > result.txt
echo $?
wc -c < result.txt
```

1. 第一行只將標準輸出寫入 `result.txt`。因為沒有傳入檔名，用法提示會透過標準錯誤顯示在終端機。
2. `echo $?` 顯示 `2`，對應腳本中的 `exit 2`。請在執行腳本後立刻查詢。
3. `wc -c < result.txt` 顯示 `0`，表示檔案有零個位元組。這次腳本只送出了標準錯誤訊息。

### 分開儲存標準輸出與標準錯誤

兩個通道在這個練習中預設都顯示在終端機。透過重新導向，可以分開查看各自收到的內容。

| 通道 | 這支腳本的例子 | 寫入檔案 |
| --- | --- | --- |
| 標準輸出（stdout，編號 `1`） | `cat` 成功讀取的檔案內容 | `> result.txt` |
| 標準錯誤（stderr，編號 `2`） | 缺少檔名時的用法提示 | `2> error.txt` |

在 Git Bash 的練習目錄執行。兩個重新導向都會建立或覆寫指定的檔案。

```bash
bash read-file.sh > result.txt 2> error.txt
echo $?
wc -c < result.txt
cat error.txt
```

- `echo $?` 應顯示 `2`，表示腳本遇到缺少檔名的情況。
- `wc -c < result.txt` 應顯示 `0`，表示標準輸出檔是空的。
- `cat error.txt` 應顯示 `Usage: bash read-file.sh FILE`，表示用法提示已寫入標準錯誤檔。

#### 四個寫法各自的作用

| 寫法 | 在哪裡使用 | 作用 |
| --- | --- | --- |
| `exit 2` | `read-file.sh` 內 | 結束腳本，將結束碼 `2` 回傳給呼叫它的 Shell。 |
| `echo $?` | 終端機，緊接在腳本執行後 | `$?` 取出腳本的結束碼，`echo` 將它印到終端機。 |
| `>&2` | `read-file.sh` 內的 `printf` 後 | 將用法提示送到標準錯誤（stderr，編號 `2`）。 |
| `2> error.txt` | 終端機，附在執行腳本的指令上 | 將腳本的標準錯誤寫入 `error.txt`，所以檔案裡會出現用法提示。 |

這個範例中，`exit 2` 讓 `echo $?` 顯示 `2`。`>&2` 和 `2> error.txt` 接力把用法提示寫進 `error.txt`。

### 加練驗收

在 Git Bash 逐行執行。請確認 `bash-status.txt` 存在，且 `day23-missing.txt` 不存在。每次跑完腳本後立刻查 `$?`。

```bash
bash read-file.sh
echo $?

bash read-file.sh bash-status.txt
echo $?

bash read-file.sh day23-missing.txt
echo $?
```

- [ ] **沒傳檔名**。顯示 `Usage: bash read-file.sh FILE`，結束碼為 `2`。
- [ ] **傳入存在的檔名**。顯示檔案內容，結束碼為 `0`。
- [ ] **傳入不存在的檔名**。顯示 `cat` 的找不到檔案訊息，結束碼為非 `0`，通常是 `1`。
