---
type: Learning
belongs_to: "[[devops/devops-基礎訓練與-gitops-實作計畫]]"
related_to:
  - "[[devops/shell-lab/bash-腳本練習]]"
---

#  Linux 檔案與權限練習

WSL 是 Windows 提供的 Linux 執行環境，Ubuntu 是安裝在 WSL 裡的 Linux 發行版。

## 確認與安裝 WSL 和 Ubuntu

1. 在 **Windows PowerShell** 執行 `wsl --list --verbose`。如果清單有 Ubuntu，就可以直接開啟它。
2. 如果 Windows 提示尚未安裝 WSL，從開始功能表以**系統管理員身分**開啟 PowerShell，執行下列指令。安裝後依提示重新啟動 Windows。

```powershell
wsl --install -d Ubuntu
```

`-d` 是 `--distribution` 的簡寫，用來指定要安裝的 **Linux 發行版**。這裡指定的是 `Ubuntu`。

3. 從開始功能表開啟 **Ubuntu**。第一次啟動時，依提示建立 Linux 使用者名稱和密碼。輸入密碼時，畫面不會顯示字元。
4. 回到 PowerShell 執行 `wsl --list --verbose`，確認清單有 Ubuntu，`VERSION` 是 `2`。再切回 Ubuntu 終端機執行 `pwd`，通常會顯示 `/home/你的Linux帳號`。

[Microsoft Learn：安裝 WSL](https://learn.microsoft.com/zh-tw/windows/wsl/install)

## 從 PowerShell 啟動 Ubuntu

在 **Windows PowerShell** 執行：

```powershell
wsl -d Ubuntu
```

`-d Ubuntu` 指定要啟動的 Linux 發行版。若 `wsl --list --verbose` 顯示 `* Ubuntu`，Ubuntu 就是預設發行版，也可以直接執行 `wsl`。`Stopped` 表示目前沒有執行，輸入啟動指令即可進入 Ubuntu。

### 為什麼兩種啟動方式的 pwd 不同

`pwd` 顯示目前所在的目錄。兩種方式都進入同一個 Ubuntu，起始目錄取決於啟動方式。

| 啟動方式 | 起始目錄 |
| --- | --- |
| 從 Windows 開始功能表直接開啟 Ubuntu | 通常從 Linux 家目錄開始。這台電腦的 `pwd` 顯示 `/home/amy121232`。 |
| 從 PowerShell 執行 `wsl -d Ubuntu` | WSL 通常會沿用 PowerShell 的目前目錄。從 `C:\Windows\System32` 啟動時，Ubuntu 裡的 `pwd` 會顯示 `/mnt/c/Windows/System32`。 |

進入 Ubuntu 後，執行以下指令切回 Linux 家目錄，再確認所在位置。

```bash
cd ~
pwd
```

`~` 代表目前 Linux 使用者的家目錄。兩種啟動方式執行後，這台電腦的 `pwd` 都應顯示 `/home/amy121232`。

## 在 Ubuntu 練習檔案操作

以下指令在 **Ubuntu 終端機**執行。先把昨天的腳本複製到 Linux 家目錄，接下來都操作這份副本。

```bash
mkdir -p ~/devops-lab/permissions
cd ~/devops-lab/permissions
pwd
cp "/mnt/c/Users/amy12/Documents/Learning/devops/shell-lab/read-file.sh" .

printf 'status=ready\n' > status.txt
cp status.txt status-copy.txt
mv status-copy.txt status-backup.txt
ls -l
cat status-backup.txt
```

`/mnt/c/` 對應 Windows 的 C 槽，`cp` 最後的 `.` 代表目前目錄。`cp` 保留原檔並建立副本，`mv` 將副本改名。預期能看到原檔和改名後的副本，且 `cat` 印出 `status=ready`。

## 觀察執行權限

### 拆解 `-rwxr-xr-x`

把 `ls -l` 左側的十個字元拆成 `- rwx r-x r-x`。第一格是檔案類型，其餘九格是三組權限，每組順序都是讀取、寫入、執行。

| 位置 | 對象 | 此例的意思 |
| --- | --- | --- |
| 第 1 格 `-` | 檔案類型 | 一般檔案。目錄會顯示 `d`。 |
| 第 2–4 格 `rwx` | 擁有者 | 可以讀、寫、執行。 |
| 第 5–7 格 `r-x` | 群組 | 可以讀和執行，寫入權限那格是 `-`。 |
| 第 8–10 格 `r-x` | 其他人 | 可以讀和執行，寫入權限那格是 `-`。 |

每組的 `r` 代表讀取、`w` 代表寫入、`x` 代表執行。權限格中的 `-` 表示沒有那一項權限。

```bash
chmod u-x read-file.sh
ls -l read-file.sh
./read-file.sh status-backup.txt
```

`u-x` 移除檔案擁有者的執行權限。從 `-rwxr-xr-x` 開始，執行後會變成 `-rw-r-xr-x`。此時以擁有者身分直接執行腳本，預期出現 `Permission denied`。

![image.png](attachments/1798611274077-image.png)

```bash
chmod u+x read-file.sh
ls -l read-file.sh
./read-file.sh status-backup.txt
echo $?
```

`u+x` 加回擁有者的執行權限，`-rw-r-xr-x` 會變回 `-rwxr-xr-x`。兩個指令都只改擁有者那組的執行格。預期先印出 `status=ready`，再印出結束碼 `0`。若錯誤訊息提到 `bash\r`，依 [[devops/shell-lab/bash-腳本練習]] 的步驟將腳本副本存成 LF 後再試。

## 驗收清單

- [ ] PowerShell 的 `wsl --list --verbose` 列出 Ubuntu，版本是 `2`。
- [ ] 在 Ubuntu 執行 `pwd`，路徑以 `/devops-lab/permissions` 結尾。
- [ ] `status.txt` 和 `status-backup.txt` 都存在，內容都是 `status=ready`。
- [ ] 能從 `ls -l` 指出擁有者的執行權限在哪一格。
- [ ] 移除 `x` 會出現 `Permission denied`。加回 `x` 後可直接執行腳本，讀到內容且結束碼為 `0`。

完成後可接著做 [[Linux 程序練習]]，在同一個 Ubuntu 環境練習啟動服務、查找 PID 和確認程序退出。
