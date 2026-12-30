---
type: Learning
belongs_to: "[[devops/devops-學習索引]]"
related_to:
  - "[[devops/roadmap]]"
  - "[[Docker]]"
  - "[[K8S]]"
---

# DevOps 基礎訓練與 GitOps 實作計畫

**2027/03/31 前的目標**是完成 DevOps 基礎訓練，並交付 [[devops-工程師實作測驗-gitops-基礎架構建置]]。沿用每週 8–10 小時的估算，把同一個 Python Web 服務從本機開發一路做到 GitOps 自動部署。CKA 和 CKS 從 4 月起另行備考。

## 每週時程

| 日期 | 讀書與實作 | 當週完成條件 |
| --- | --- | --- |
| 12/22–12/27 | Shell、Linux 與網路基礎 | 在 WSL2 或 Linux VM 寫出 HTTP 健康檢查腳本，並用 curl、dig、ss 分辨 HTTP、DNS 和埠問題。每日進度見下節。 |
| 12/28–01/03 | Python Web 與測試 | 建 App Repo，提供回傳 Hello World 或 JSON 的端點，另加健康檢查端點與基本測試。 |
| 01/04–01/10 | Docker 與 Registry | 寫 Dockerfile，用 commit SHA 標記映像。推送映像後，在另一個環境拉取並執行。 |
| 01/11–01/17 | GitLab CI | 推送 main 後自動測試、建置和發佈映像。驗證測試失敗時會停止發佈。 |
| 01/18–01/24 | 本地 Kubernetes 與 kubectl | 用 kind 建叢集，練 Deployment、Service、日誌、事件和 rollout。 |
| 01/25–01/31 | GitOps Repo 與 Kustomize | 建立獨立 Repo，管理 Deployment、Service 和 Ingress。安裝相容的 Ingress controller，從叢集外用 curl 驗證路由。 |
| 02/01–02/07 | Kubernetes 健康檢查與資源設定 | 設定 startupProbe、readinessProbe、livenessProbe、requests、limits 和 replicas。用 Pod 狀態與事件驗證行為，記錄資源配置依據。 |
| 02/08–02/14 | Argo CD | 在本地叢集安裝 Argo CD，建立指向 GitOps Repo 的 Application 並啟用自動同步。提交配置變更後確認應用程式顯示 Synced 與 Healthy。 |
| 02/15–02/21 | CI 自動更新部署版本 | App Repo 的流水線在成功推送映像後，自動將新 tag commit 到 GitOps Repo。用 CI 保護變數保存憑證，並驗證失敗的建置不會更新部署版本。 |
| 02/22–02/28 | 端到端整合與排錯 | 改變 API 回應並推送 main，同時核對 CI 紀錄、Registry tag、GitOps commit、Argo CD 同步和 Ingress 回應。 |
| 03/01–03/07 | 維運與回滾 | 從 CI 日誌、Argo CD 狀態、Pod 日誌與事件定位部署問題。還原 GitOps commit，確認舊版回應恢復。可用剩餘時間補 Prometheus 和 Grafana 入門。 |
| 03/08–03/14 | 交付文件與乾淨環境重跑 | 在 GitOps Repo 完成 README、架構圖和實作心得，依文件從乾淨叢集重建並修正遺漏步驟。 |
| 03/15–03/21 | 模擬交付 | 核對兩個 Repo 的內容和評閱權限，完整演示一次推送到自動部署，再演示回滾。 |
| 03/22–03/28 | 預留修正與交付 | 修正重跑或演示發現的問題，備妥兩個 Repo 連結與 README，目標在 03/28 前交付。 |
| 03/29–03/31 | 緩衝 | 處理最後的權限、文件或部署問題，並重跑受影響的驗收項目。 |

工具先採用 **kind、GitLab CI、Kustomize、Argo CD**，Registry 可用 GitLab Container Registry。每週安排 2 小時讀文件、4–6 小時實作、2 小時重跑與寫筆記。進度落後時，優先完成雙 Repo 自動部署與交付文件，監控工具可順延。

## 第一週每日進度（12/22–12/27）

每天約 75–90 分鐘。12/22 在 Windows 的 `devops/shell-lab` 用 CMD 和 Git Bash 操作。後續 Linux 與 Networking 練習使用 WSL2 Ubuntu 或 Linux VM 的 `~/devops-lab`。你已有 Git 基礎，第一週集中在 Shell、Linux 和 Networking。

| 日期 | 實作 | 驗收 | 參考網站 |
| --- | --- | --- | --- |
| 12/22 | **CMD＋Bash**。用兩種 Shell 練變數、引號與重新導向。CMD 用 `%service%` 與 `echo`，Git Bash 用 `"$service"` 與 `printf`。 | 先用 `>` 寫入服務名稱，再用 `>>` 追加狀態。用 `type` 或 `cat` 確認兩行，再驗證 `>` 覆寫後只剩一行。 | [[命令提示字元-cmd]]、[[git-bash]]、[GNU Bash 手冊](https://www.gnu.org/software/bash/manual/bash.pdf) 的 Quoting 和 Redirections |
| 12/23 | 將指令寫成 `.sh`，用 `$1` 接收檔名，以 `cat` 讀取它。分別傳入存在與不存在的檔案。 | 用 `bash` 執行腳本，並立即用 `echo $?` 查結束碼。成功為 `0`，失敗為非 `0`。 | [[devops/shell-lab/bash-腳本練習]]、[GNU Bash 手冊](https://www.gnu.org/software/bash/manual/bash.pdf) 的 Shell Scripts、Positional Parameters 和 Exit Status |
| 12/24 | Linux 路徑、檔案與權限。用 `pwd`、`ls -l`、`cp`、`mv` 操作檔案，加上 Bash shebang 並用 `chmod u+x` 設定執行權限。 | 能從 `ls -l` 指出擁有者的執行權限，並用 `./腳本名稱` 直接執行昨天的腳本。 | [[Linux 檔案與權限練習]]、[Ubuntu Linux 命令列入門](https://ubuntu.com/tutorials/command-line-for-beginners) |
| 12/25 | Linux 程序。在一個終端機執行 `python3 -m http.server 8000 --bind 127.0.0.1`，在另一個終端機用 `ps -ef` 找程序。 | 能找出 PID。在服務終端機按 `Ctrl+C` 後，用 `ps` 確認程序已退出。 | [[Linux 程序練習]]、[Ubuntu Linux 命令列入門](https://ubuntu.com/tutorials/command-line-for-beginners) 與本機 `man ps` |
| 12/26 | Networking。用 `dig example.com` 看 DNS，用 `ss -ltn 'sport = :8000'` 看監聽埠，再用 `curl -i` 檢查本機服務。另試不存在的路徑與停止服務後的連線。 | 能分辨 DNS 查詢結果、正常 HTTP `200`、路徑錯誤 `404` 和 TCP 連線失敗，並說明各自要看哪個指令。 | [BIND dig 手冊](https://bind9.readthedocs.io/en/latest/manpages.html#dig-dns-lookup-utility)、[ss 手冊](https://man7.org/linux/man-pages/man8/ss.8.html)、[everything curl 的 HTTP 回應](https://everything.curl.dev/http/response.html) |
| 12/27 | 整合練習。寫 `check-health.sh`，以 URL 為參數，用 `curl --fail --silent --show-error --max-time 5` 檢查 HTTP，保留 curl 結束碼。 | 驗證正常回應為 `0`、HTTP `404` 為 `22`。服務停止且無程序監聽時，預期連線失敗為 `7`。記下觀察到的輸出。 | [curl 指令手冊](https://curl.se/docs/manpage.html) 的 `--fail` 和 Exit Codes |

### 12/22–12/26 練習進度

- [x] CMD。已練習 `set`、`%service%`、`>`、`>>` 和 `type`。
- [x] Git Bash。依 [[git-bash]] 完成同一組練習，用 `bash-status.txt` 作為輸出檔名。驗收時先看到 `service=demo web` 與 `status=ready` 兩行，再用 `>` 覆寫並確認只剩 `status=stopped`。
- [x] 12/23 Bash 腳本。完成 [[devops/shell-lab/bash-腳本練習]]，用 `$1` 接收檔名並用 `echo $?` 驗證成功與失敗。
- [x] 12/24 Linux 檔案與權限。練習複製、改名、讀取權限及直接執行 Bash 腳本。
- [x] 12/25 Linux 程序。啟動 HTTP 服務、查找 PID，並確認程序已停止。
- [ ] 12/26 Networking。用 `dig`、`ss` 和 `curl` 驗證 DNS、監聽埠及 HTTP 回應。

## GitOps 任務交付清單

- [ ] **App Repo 連結**含 Web 程式、Dockerfile 與 CI 設定。推送指定分支會自動建置、推送映像，再更新 GitOps Repo 的 tag。
- [ ] **GitOps Repo 連結**含 Kustomize 資源與 Argo CD Application 宣告。Deployment、Service、Ingress 皆已配置，Deployment 具備三種 probes、requests、limits 與 replicas。
- [ ] **GitOps Repo 的 README.md**含架構圖，呈現 CI、Registry、雙 Repo 互動與 Argo CD 自動同步。記錄實作挑戰、查找的資料、解法和驗證結果，並附上重建與演示步驟。
- [ ] 評閱者可存取兩個 Repo。從乾淨環境演示推送程式碼後，Argo CD 自動部署新版本，並能透過 Ingress 驗證回應與回滾結果。

## 4 月後備考

- **4 月起準備 CKA**。依官方大綱練叢集安裝與維護、工作負載與排程、服務與網路、儲存及故障排除。完成兩次限時模考並穩定達到自訂門檻後再安排考試。 [CNCF CKA](https://www.cncf.io/training/certification/cka/)
- **CKA 之後準備 CKS 應試**。沿用 GitOps 專案練 RBAC、NetworkPolicy、工作負載加固、映像掃描及稽核，依官方大綱補足其他領域。正式應試須先通過 CKA。 [CNCF CKS](https://www.cncf.io/training/certification/cks/)

基礎課程順序參考 [roadmap.sh DevOps Beginner](https://roadmap.sh/devops-beginner)，實作範圍與交付要求以指定的 GitOps 任務筆記為準。

