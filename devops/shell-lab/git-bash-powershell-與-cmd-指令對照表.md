---
type: Learning
belongs_to: "[[devops/devops-基礎訓練與-gitops-實作計畫]]"
related_to:
  - "[[git-bash]]"
  - "[[devops/shell-lab/powershell-pwsh]]"
  - "[[devops/shell-lab/命令提示字元-cmd]]"
---

# Git Bash、PowerShell 與 CMD 指令對照表

在對應的 Shell 執行該欄指令。表中使用 `status.txt` 作為範例檔名。

| 用途 | Git Bash | PowerShell（pwsh） | CMD |
| --- | --- | --- | --- |
| 顯示目前目錄 | `pwd` | `Get-Location` | `cd` |
| 列出目前目錄 | `ls -l .` | `Get-ChildItem .` | `dir .` |
| 目前目錄 | `.` | `.` | `.` |
| 上一層目錄 | `cd ..` | `Set-Location ..` | `cd ..` |
| 回家目錄 | `cd ~` | `Set-Location ~` | `cd /d "%USERPROFILE%"` |
| 顯示家目錄路徑 | `printf '%s\n' "$HOME"` | `Write-Output $HOME` | `echo %USERPROFILE%` |
| 從 `devops` 進入 `shell-lab` | `cd ./shell-lab` | `Set-Location .\shell-lab` | `cd .\shell-lab` |
| 以相對路徑指向目前目錄的檔案 | `./status.txt` | `.\status.txt` | `.\status.txt` |
| 以絕對路徑進入練習目錄 | `cd "/c/Users/amy12/Documents/Learning/devops/shell-lab"` | `Set-Location 'C:\Users\amy12\Documents\Learning\devops\shell-lab'` | `cd /d "C:\Users\amy12\Documents\Learning\devops\shell-lab"` |
| 進入含空格的資料夾 | `cd "./my notes"` | `Set-Location '.\my notes'` | `cd ".\my notes"` |
| 建立資料夾 | `mkdir -p practice` | `New-Item -ItemType Directory -Path practice` | `mkdir practice` |
| 查看文字檔 | `cat status.txt` | `Get-Content status.txt` | `type status.txt` |
| 複製檔案 | `cp status.txt status-copy.txt` | `Copy-Item status.txt status-copy.txt` | `copy status.txt status-copy.txt` |
| 重新命名檔案 | `mv status-copy.txt status-backup.txt` | `Rename-Item status-copy.txt status-backup.txt` | `ren status-copy.txt status-backup.txt` |
| 設定變數 | `service='demo web'` | `$service = 'demo web'` | `set "service=demo web"` |
| 印出變數 | `printf '%s\n' "$service"` | `Write-Output $service` | `echo %service%` |
| 建立或覆寫文字檔 | `printf '%s\n' 'status=ready' > status.txt` | `'status=ready' > status.txt` | `>status.txt echo status=ready` |
| 在檔案末尾附加一行 | `printf '%s\n' 'status=stopped' >> status.txt` | `'status=stopped' >> status.txt` | `>>status.txt echo status=stopped` |

Git Bash 用 `/c/` 表示 Windows 的 `C:\`。CMD 的 `cd /d` 可以同時切換磁碟和目錄。含空格的路徑可以用雙引號包起來，PowerShell 也接受單引號。

在 Git Bash，`~` 會展開成家目錄，`\~` 會保留字面上的 `~`。在 CMD，用 `%USERPROFILE%` 取得家目錄。
