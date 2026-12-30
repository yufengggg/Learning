---
type: Learning
related_to:
  - "[[devops/devops-基礎訓練與-gitops-實作計畫]]"
  - "[[linux-files-and-permissions]]"
---

# 12/25 Linux 程序練習

在 WSL 的 Ubuntu 開兩個終端機。終端機 A 用來啟動與停止服務，終端機 B 用來查看服務的 PID（程序編號）。

## 1. 在終端機 A 啟動服務

```bash
mkdir -p ~/devops-lab/processes
cd ~/devops-lab/processes
python3 -m http.server 8000 --bind 127.0.0.1
```

這條指令會啟動一個臨時 HTTP 服務，讓你有一個程序可練習查 PID 和停止。

- `python3 -m http.server` 執行 Python 內建的 `http.server` 模組，透過 HTTP 提供目前目錄的檔案。
- `8000` 指定服務的監聽埠。
- `--bind 127.0.0.1` 讓服務只監聽本機的 IPv4 回環位址。

看到 `Serving HTTP on 127.0.0.1 port 8000` 後保持終端機 A 開著。服務在前景執行，Bash 提示字元會等服務停止才回來。

## 2. 在終端機 B 找出 PID

`ps` 用來查看程序資訊，例如 PID、擁有者和啟動指令。它顯示的是**執行當下的快照**。想知道程序狀態是否改變，就再執行一次。

這次練習先用 `python3 -m http.server` 啟動服務，再用 `ps` 列出程序，交給 `grep` 找出服務與 PID。按 `Ctrl+C` 停止服務後，重跑同一條查詢，就能確認原本的 PID 是否已消失。

```bash
ps -ef | grep '[h]ttp.server'
```

- `ps -ef` 以完整格式列出程序。
- `|` 把 `ps` 的輸出傳給 `grep`。
- `grep '[h]ttp.server'` 的 `[h]` 在正規表示式裡只匹配一個 `h`。Python 的指令列有 `http.server`，所以會被找到。`grep` 自己的指令列含有字面上的 `[h]ttp.server`，其中 `h` 後面是 `]`，因此不符合搜尋條件。這樣可以避免搜尋結果多出 `grep` 自己那一行。

找到含有 `python3 -m http.server 8000 --bind 127.0.0.1` 的一行，記下第二欄的 PID。下面的 PID 是 `1234`，請以你實際看到的數字為準。

```text
amy121232   1234   900  0  10:00  pts/0  00:00:00  python3 -m http.server 8000 --bind 127.0.0.1
```

### `ps aux` 和 `ps -ef` 怎麼選

在 Ubuntu，兩者都能列出系統中的程序，PID 都在第二欄。主要差別是顯示的欄位。

| 指令 | 選項寫法 | 適合查看 |
| --- | --- | --- |
| `ps -ef` | UNIX 風格。`-e` 選取所有程序，`-f` 顯示完整格式。 | `PID`、`PPID`（父程序編號）和 `CMD`（指令列）。 |
| `ps aux` | BSD 風格。這組選項涵蓋其他使用者的程序和沒有終端機的程序，並顯示使用者導向的格式。 | `PID`、`%CPU`、`%MEM` 和 `STAT`（程序狀態）。 |

服務還在跑時，在終端機 B 依序試這兩個指令。第一行列出程序的完整清單，第二行只保留符合搜尋條件的列。

```bash
ps aux
ps aux | grep '[h]ttp.server'
```

與原本的 `ps -ef` 查詢比較，同一個服務的 PID 應相同。想查它的父程序，就看 `ps -ef` 的 `PPID`。想看 CPU 和記憶體用量，則看 `ps aux`。

## 3. 停止服務並確認程序已退出

回到終端機 A，按 **Ctrl+C** 停止前景服務。看到 Bash 提示字元回來後，在終端機 B 再查一次。

```bash
ps -ef | grep '[h]ttp.server'
```

剛才記下的 PID 應該已經消失。如果沒有其他符合條件的程序，查詢就不會顯示任何一行。

## 驗收清單

- [ ] 在終端機 A 啟動服務，看到它監聽 `127.0.0.1:8000`。
- [ ] 在終端機 B 用 `ps` 和 `grep` 找到服務，並記下第二欄的 PID。
- [ ] 在終端機 A 按 **Ctrl+C**，確認 Bash 提示字元回來。
- [ ] 在終端機 B 重跑查詢，確認原本的 PID 已消失。
