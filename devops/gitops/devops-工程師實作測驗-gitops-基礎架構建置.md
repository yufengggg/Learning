---
type: Learning
belongs_to: "[[devops/devops-基礎訓練與-gitops-實作計畫]]"
---

# 【DevOps 工程師實作測驗：GitOps 基礎架構建置】

## 測驗目的
本測驗旨在評估候選人對於 Kubernetes 生態系、CI/CD 自動化流水線、以及 GitOps 核心概念的理解程度。我們重視您**獨立尋找資源、解決問題、架構設計思維與技術文件的撰寫能力**。此測驗無單一標準答案，您可以自由選擇最適合的工具組合來展現您的實作風格。

---

## 開發環境與工具規範
為了給予您最大的發揮空間，以下工具與環境皆**不限制具體版本與產品**，請依據您的習慣自行選擇：
- **Kubernetes 叢集：** 可使用任意輕量級或本地叢集（如 `k3s`、`kind`、`minikube`、`MicroK8s` 等）。
- **CI 工具：** 可使用任意自動化工具（如 `GitHub Actions`、`GitLab CI`、`Jenkins`、`Drone` 等）。
- **Container Registry：** 可使用任意公開或個人免費倉庫（如 `Docker Hub`、`GitHub Container Registry (GHCR)` 等）。
- **組態管理工具：** 請擇一使用 `Helm` 或 `Kustomize`。

---

## 核心任務

### 1. 叢集基礎建設
- 在您的本地 Kubernetes 叢集中，成功安裝並設定 `ArgoCD` 作為 GitOps 持續部署的核心引擎。

### 2. 架構解耦與應用程式 CI (Continuous Integration)
- **程式碼儲存庫分離（重要）：** 請將「應用程式原始碼」與「Kubernetes 部署配置 (Manifests)」分別存放在**兩個獨立的 Git Repository** 中（以下簡稱 App Repo 與 GitOps Repo）。
- **應用程式開發：** 準備一個簡單的 Web 應用程式（語言不限，Golang, .NET Core, Node.js, Python 等皆可），當存取特定端點時能回傳簡單的 Hello World 或 JSON 訊息。
- **CI 流水線建置：** 在 App Repo 中建立 CI 流程。當程式碼推送到特定分支（如 `main`）時，自動觸發：
  1. 進行程式碼建置與 Docker 映像檔打包。
  2. 將映像檔推送到 Container Registry。
  3. **自動化版號更新：** CI 流程結束前，需自動更新 GitOps Repo 中的映像檔標籤（Image Tag），以觸發 CD。

### 3. GitOps 持續部署 (Continuous Deployment)
- **組態管理：** 在 GitOps Repo 中，使用 `Helm` 或 `Kustomize` 管理您的 Kubernetes 資源定義。
- **K8s 元件要求：** 部署結構中必須明確包含並配置以下元件：
  - `Deployment`
  - `Service`
  - `Ingress`

- **ArgoCD 同步：** 建立 ArgoCD Application，監聽 GitOps Repo。當 Manifest 有變更時，自動將應用程式同步部署/更新至 K8s 叢集中。

### 4. 應用程式規格
- **維運健康檢查：** 應用程式的 Deployment 必須正確配置 `Liveness Probe` 、 `Readiness Probe` 、`start probe`，以確保 Pod 具備基本的健康檢查機制。
- **資源保留、限制 :** 必須合理配置 `request`、`limit`、`replica`


---

## 交付項目與驗證方式
請於約定時間內，提交以下內容：

1. **Git 儲存庫連結：**
   - **App Repo**（包含應用程式、Dockerfile、CI 工作流配置）。
   - **GitOps Repo**（包含 Helm Chart 或 Kustomize 配置、ArgoCD Application 宣告文件）。
   *（請確保儲存庫權限已開啟為 Public，或提供面試官存取權限）*

2. **撰寫一份完整的 `README.md`（存於 GitOps Repo 中），內容需包含：**
   - **系統架構圖：** 簡述您的 CI/CD 流程、雙 Repo 互動邏輯以及 ArgoCD 的同步機制。
   - **實作心得與挑戰：** 簡述您在本次實作中遇到的最大坑洞（Pitfalls）或挑戰，以及您是如何尋找資源並解決它的。

---
祝您順利完成挑戰，期待在面試中與您深入探討您的設計思維！

