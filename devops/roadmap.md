---
type: Learning
belongs_to: "[[devops/devops-學習索引]]"
---
# Roadmap

```
Step 1
Docker 基礎
↓
image / container / port / volume

Step 2
Docker Desktop Kubernetes
↓
kubectl / Pod / Deployment / Service

Step 3
部署自己的 Python Web
↓
建立 Docker image
↓
丟進 K8s

Step 4
故意殺 Pod
↓
觀察 K8s 自動重建

Step 5
Replica
↓
1 Pod → 3 Pods

Step 6
Service
↓
瀏覽器 → Service → 多個 Pods

Step 7
kind
↓
建立 3 Node Cluster

Step 8
kubeadm
↓
真正建立 Multi-node Cluster
```

App Repo
│
│  git push main
▼
GitHub Actions CI
│
├─ ① Build Web App
├─ ② docker build
├─ ③ docker push
│
▼
GHCR Container Registry
ghcr.io/你的帳號/hello-app:v1.0.15
│
│
├─ ④ 修改 GitOps Repo
│      image: hello-app:v1.0.14
│                ↓
│      image: hello-app:v1.0.15
│
▼
GitOps Repo
│
│ Argo CD 發現 Git 有變化
▼
Kubernetes
│
├─ 舊 Pod v1.0.14
│
└─ 新 Pod v1.0.15
↓
Hello World

## 問題紀錄

- docker desktop 無法順利啟動
  - wsl是舊版，重新安裝
- 本地-環境變數傳入
  - supabase
  - .dockerignore

```
docker: --env-file: open .env: The system cannot find the file specified.
```

- 待釐清
  - 環境變數注入時間
