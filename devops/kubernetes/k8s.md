---
title: K8S
type: Learning
belongs_to: "[[devops/devops-學習索引]]"
tags: [devops/K8S]
status: active
date: 2026-08-14
---
[https://ithelp.ithome.com.tw/m/articles/10395745](https://ithelp.ithome.com.tw/m/articles/10395745)

[https://ithelp.ithome.com.tw/articles/10264406](https://ithelp.ithome.com.tw/articles/10264406)

# K8S

## 什麼是K8S?

Kubernetes 是在幫你**管理大量 Container**

```
         Kubernetes Cluster
                │
    ┌───────────┼───────────┐
    ↓           ↓           ↓
 Server A    Server B    Server C
   Node        Node        Node
    │           │           │
 Web ×2      API ×3       DB ×1
```


```

Kubernetes Cluster
│
├── Node 1
│   ├── Pod
│   │   └── Container：Web
│   └── Pod
│       └── Container：API
│
├── Node 2
│   └── Pod
│       └── Container：Web
│
└── Node 3
    └── Pod
        └── Container：API
```


> ==**自動擴縮容、負載平衡、自動重啟、服務發現、滾動更新、故障轉移**==

**Pod ≠ Container**

**Cluster → Node → Pod → Container**

> **Docker：把程式裝進 Container。
> Kubernetes：管理大量 Container。
> Kubernetes Cluster：實際被 Kubernetes 統一管理的整組機器**

![](../../attachments/1786793218620-iOxJNAH.png)
