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

## 驗收清單

- [ ] 傳入 `bash-status.txt` 時看得到檔案內容，立刻執行 `echo $?` 得到 `0`。
- [ ] 傳入不存在的檔名時看得到錯誤訊息，立刻執行 `echo $?` 得到非 `0`。
- [ ] 能解釋 `$1` 代表哪個參數，以及為什麼要在腳本執行後立刻查 `$?`。
