---
type: Learning
related_to:
  - "[[devops-index]]"
  - "[[Roadmap]]"
  - "[[Docker]]"
  - "[[K8S]]"
---

# DevOps 入門與 CKA／CKS 備考計畫

**期間：2026/12/22–2027/03/31。** 以每週 8–10 小時規劃。3 月底前能獨立交付與維運一個小服務，並完成 CKA 模考與 CKS 基礎實作。你寫的「CFS」暫按附圖所列的 **CKS（Certified Kubernetes Security Specialist）** 排程，待確認。CNCF 規定須先通過 CKA 才能應試 CKS。 [CNCF CKS](https://www.cncf.io/training/certification/cks/)

## 每週時程

| 日期 | 讀書主題 | 動手做與驗收 |
| --- | --- | --- |
| 12/22–12/27 | Linux、Shell、Git 與網路基礎 | 準備 Windows 上的 WSL2 或 Linux VM。用 Git 建小專案，寫健康檢查腳本，用 `curl`、`dig`、`ss` 判斷服務、DNS 和埠是否正常。 |
| 12/28–01/03 | Docker image、container、registry | 沿用 [[Roadmap]] 的 Python Web 練習。寫 Dockerfile，從乾淨環境建置映像，以 commit SHA 標記並推到 registry。 |
| 01/04–01/10 | GitLab CI、Runner、artifact | 建 pipeline 執行測試、保存測試報告及發佈映像。驗證測試失敗時不發佈，修正後再跑通。 |
| 01/11–01/17 | Kubernetes API、Deployment、Service | 用 kind 練部署，加入 ConfigMap、readiness probe 與資源設定。讓 pipeline 產出的映像能部署、更新和回滾。 |
| 01/18–01/24 | CKA 安裝與管理 | 用 Linux VM 練 kubeadm 建置和加入節點，操作 kubeconfig、RBAC、節點 drain 與叢集升級。 |
| 01/25–01/31 | CKA 工作負載與排程 | 練 requests／limits、HPA、affinity、taints／tolerations、Helm 與 Kustomize。驗證 Pod 排到預期節點與版本更新成功。 |
| 02/01–02/07 | CKA 服務與網路 | 練 Service、CoreDNS、Ingress、Gateway API 和 NetworkPolicy。用支援 NetworkPolicy 的 CNI 驗證允許與拒絕規則。 |
| 02/08–02/14 | CKA 儲存 | 練 PV、PVC、StorageClass 與資料保留。重建 Pod 後確認資料仍在，修復一個 PVC Pending 案例。 |
| 02/15–02/21 | CKA 故障排除 | 在練習環境處理錯誤的 image tag、Service selector 和 kubelet 設定。用事件、日誌及服務探測確認修復。 |
| 02/22–02/28 | 可觀測性與維運 | 用 Prometheus 收集指標，Grafana 顯示服務狀態，測試一條告警。整理 log、告警、回滾及驗證步驟。 |
| 03/01–03/07 | CKA 第一次模考 | 計時 120 分鐘，依大綱標記錯題。隔天從乾淨環境重做錯題並記下驗證指令。 |
| 03/08–03/14 | CKA 第二次模考與補弱 | 換一組題計時演練。重做最弱領域，符合下方門檻後安排正式考試。 |
| 03/15–03/21 | CKA 應試窗口、CKS 基礎 | 符合門檻時安排 CKA。用 RBAC、Pod Security Admission、securityContext 與 NetworkPolicy 加固同一服務並驗證規則。 |
| 03/22–03/28 | CKS 供應鏈與執行期安全 | 用 Trivy 掃描映像並在 CI 設定檢查門檻，練習閱讀 Kubernetes 稽核記錄及 Falco 告警。若 CKA 尚未就緒，優先補 CKA 弱項。 |
| 03/29–03/31 | 專案驗收與補課 | 依 README 從乾淨環境重跑全流程，演練一次部署失敗後的診斷與回滾，盤點 CKA 應試狀態與 CKS 待補項目。 |

## 讀書節奏與備考門檻

- 每週安排 2 小時讀官方文件、4 小時操作、2 小時計時重做。多出的 1–2 小時用於補弱。每次練習記下題目、耗時、卡點和驗證結果。
- CKA 每週保留一次排錯練習。官方大綱中故障排除占 30%，叢集架構與安裝占 25%，網路占 20%，工作負載占 15%，儲存占 10%。考前重查官方版本與允許使用的文件。 [CNCF CKA](https://www.cncf.io/training/certification/cka/)
- CKA 自訂門檻為連續兩套不同的 120 分鐘模考皆達 80%，並能確認每題的 context、namespace 與結果。未達門檻就用一週補弱並重測。
- 4 月起以 4–6 週備考 CKS，依序補齊叢集與主機加固、工作負載隔離、供應鏈安全、監控與執行期安全，再做兩次限時模考。正式應試排在通過 CKA 之後。 [CNCF 考試大綱](https://github.com/cncf/curriculum)

## 3 月底驗收清單

- [ ] 從乾淨環境依 README 建置服務。GitLab CI 能測試、發佈可追溯的映像，並用該映像部署到 Kubernetes。
- [ ] 能示範查日誌、看指標與告警、定位問題、回滾及驗證恢復。
- [ ] 完成兩套 CKA 限時模考，記錄分數、補強項目及應試日期。
- [ ] 完成 CKS 基礎練習，留下 RBAC、NetworkPolicy、映像掃描及稽核記錄的驗證結果。

## 參考資料與後續主題

- [roadmap.sh DevOps Beginner](https://roadmap.sh/devops-beginner) 作為初學主題索引。搭配附圖，優先串起基礎、容器、CI/CD、Kubernetes 和維運。
- 4 月後再安排 Terraform、Ansible、單一雲平台與 Argo CD。OpenShift 和 Backstage 視工作需求加入。
