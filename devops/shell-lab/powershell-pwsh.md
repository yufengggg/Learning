---
type: Learning
belongs_to: "[[devops/devops-基礎訓練與-gitops-實作計畫]]"
related_to: "[[git-bash]]"
---

# PowerShell（pwsh）

在 Windows 開啟PowerShell（pwsh），逐行執行以下指令。

## 常用指令與路徑

| 用途 | 寫法 |
| --- | --- |
| 顯示目前目錄 | `Get-Location` |
| 列出目前目錄內容 | `Get-ChildItem .` |
| 移到上一層 | `Set-Location ..` |
| 移到家目錄 | `Set-Location ~` |
| 建立目錄 | `New-Item -ItemType Directory -Path practice` |
| 查看檔案 | `Get-Content 檔名` |

`.` 代表目前目錄，`..` 代表上一層。`~` 指向使用者家目錄。PowerShell 也可用 `$HOME` 取得家目錄路徑。

## 1. 進入練習目錄

```powershell
Set-Location 'C:\Users\amy12\Documents\Learning\devops\shell-lab'
Get-Location
```

`Set-Location` 切換目錄，`Get-Location` 顯示所在位置。

## 2. 設定變數並寫入兩行

```powershell
$service = 'demo web'
"service=$service" > pwsh-status.txt
'status=ready' >> pwsh-status.txt
Get-Content pwsh-status.txt
```

雙引號讓 PowerShell 展開 `$service`。單引號保留原字串。 `>` 建立或覆寫檔案，`>>` 在檔案末尾附加。

```text
service=demo web
status=ready
```

## 3. 驗證覆寫

```powershell
'status=stopped' > pwsh-status.txt
Get-Content pwsh-status.txt
```

預期只剩一行 `status=stopped`。

## 驗收清單

- [ ] 目前路徑以 `devops\shell-lab` 結尾。
- [ ] 第 2 步顯示兩行，且 `demo web` 的空格保留。
- [ ] 第 3 步覆寫後只剩 `status=stopped`。
- [ ] 能用上一層與相對路徑在 `devops` 和 `shell-lab` 之間切換。
