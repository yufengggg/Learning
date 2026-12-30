---
type: Learning
belongs_to: "[[devops/devops-基礎訓練與-gitops-實作計畫]]"
related_to: "[[git-bash]]"
---

# 命令提示字元（CMD）

在 Windows 開啟命令提示字元（CMD），逐行執行以下指令。

## 常用指令與路徑

| 用途 | 寫法 |
| --- | --- |
| 顯示目前目錄 | `cd` |
| 列出目前目錄內容 | `dir .` |
| 移到上一層 | `cd ..` |
| 移到家目錄 | `cd /d "%USERPROFILE%"` |
| 建立目錄 | `mkdir practice` |
| 查看檔案 | `type 檔名` |

`.` 代表目前目錄，`..` 代表上一層。`%USERPROFILE%` 指向使用者家目錄。CMD 使用環境變數 `%USERPROFILE%`，`~` 不會展開成家目錄。

## 1. 進入練習目錄

```cmd
cd /d "C:\Users\amy12\Documents\Learning\devops\shell-lab"
cd
```

`cd /d` 同時切換磁碟與目錄，單獨輸入 `cd` 會顯示所在位置。

## 2. 設定變數並寫入兩行

```cmd
set "service=demo web"
>cmd-status.txt echo service=%service%
>>cmd-status.txt echo status=ready
type cmd-status.txt
```

`set` 設定變數，`%service%` 取出其值。

把重新導向放在 `echo` 前面，可以避免把運算子前的空格寫進檔案。 


`>` 建立或覆寫檔案，`>>` 在檔案末尾附加。

```text
service=demo web
status=ready
```

## 3. 驗證覆寫

```cmd
>cmd-status.txt echo status=stopped
type cmd-status.txt
```

預期只剩一行 `status=stopped`。

## 驗收清單

- [x] 目前路徑以 `devops\shell-lab` 結尾。
- [x] 第 2 步顯示兩行，且 `demo web` 的空格保留。
- [x] 第 3 步覆寫後只剩 `status=stopped`。
- [x] 能用上一層與相對路徑在 `devops` 和 `shell-lab` 之間切換。
